.class public abstract Landroid/net/INetworkStatsService$Stub;
.super Landroid/os/Binder;
.source "INetworkStatsService.java"

# interfaces
.implements Landroid/net/INetworkStatsService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/INetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/INetworkStatsService$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.INetworkStatsService"

.field static final blacklist TRANSACTION_advisePersistThreshold:I = 0x10

.field static final greylist-max-o TRANSACTION_forceUpdate:I = 0x8

.field static final greylist-max-o TRANSACTION_getDataLayerSnapshotForUid:I = 0x3

.field static final greylist-max-o TRANSACTION_getIfaceStats:I = 0xc

.field static final greylist-max-o TRANSACTION_getMobileIfaces:I = 0x5

.field static final blacklist TRANSACTION_getRateLimitCacheConfig:I = 0x12

.field static final greylist-max-o TRANSACTION_getTotalStats:I = 0xd

.field static final greylist-max-o TRANSACTION_getUidStats:I = 0xb

.field static final blacklist TRANSACTION_getUidStatsForTransport:I = 0x4

.field static final greylist-max-o TRANSACTION_incrementOperationCount:I = 0x6

.field static final blacklist TRANSACTION_noteUidForeground:I = 0xf

.field static final blacklist TRANSACTION_notifyNetworkStatus:I = 0x7

.field static final greylist-max-o TRANSACTION_openSession:I = 0x1

.field static final greylist-max-o TRANSACTION_openSessionForUsageStats:I = 0x2

.field static final blacklist TRANSACTION_registerNetworkStatsProvider:I = 0xe

.field static final greylist-max-o TRANSACTION_registerUsageCallback:I = 0x9

.field static final blacklist TRANSACTION_setStatsProviderWarningAndLimitAsync:I = 0x11

.field static final greylist-max-o TRANSACTION_unregisterUsageRequest:I = 0xa


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 119
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 120
    const-string v0, "android.net.INetworkStatsService"

    invoke-virtual {p0, p0, v0}, Landroid/net/INetworkStatsService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method public static greylist asInterface(Landroid/os/IBinder;)Landroid/net/INetworkStatsService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 128
    if-nez p0, :cond_4

    .line 129
    const/4 v0, 0x0

    return-object v0

    .line 131
    :cond_4
    const-string v0, "android.net.INetworkStatsService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 132
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/INetworkStatsService;

    if-eqz v1, :cond_14

    .line 133
    move-object v1, v0

    check-cast v1, Landroid/net/INetworkStatsService;

    return-object v1

    .line 135
    :cond_14
    new-instance v1, Landroid/net/INetworkStatsService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/INetworkStatsService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 144
    packed-switch p0, :pswitch_data_3c

    .line 220
    const/4 v0, 0x0

    return-object v0

    .line 216
    :pswitch_5
    const-string v0, "getRateLimitCacheConfig"

    return-object v0

    .line 212
    :pswitch_8
    const-string v0, "setStatsProviderWarningAndLimitAsync"

    return-object v0

    .line 208
    :pswitch_b
    const-string v0, "advisePersistThreshold"

    return-object v0

    .line 204
    :pswitch_e
    const-string v0, "noteUidForeground"

    return-object v0

    .line 200
    :pswitch_11
    const-string v0, "registerNetworkStatsProvider"

    return-object v0

    .line 196
    :pswitch_14
    const-string v0, "getTotalStats"

    return-object v0

    .line 192
    :pswitch_17
    const-string v0, "getIfaceStats"

    return-object v0

    .line 188
    :pswitch_1a
    const-string v0, "getUidStats"

    return-object v0

    .line 184
    :pswitch_1d
    const-string v0, "unregisterUsageRequest"

    return-object v0

    .line 180
    :pswitch_20
    const-string v0, "registerUsageCallback"

    return-object v0

    .line 176
    :pswitch_23
    const-string v0, "forceUpdate"

    return-object v0

    .line 172
    :pswitch_26
    const-string v0, "notifyNetworkStatus"

    return-object v0

    .line 168
    :pswitch_29
    const-string v0, "incrementOperationCount"

    return-object v0

    .line 164
    :pswitch_2c
    const-string v0, "getMobileIfaces"

    return-object v0

    .line 160
    :pswitch_2f
    const-string v0, "getUidStatsForTransport"

    return-object v0

    .line 156
    :pswitch_32
    const-string v0, "getDataLayerSnapshotForUid"

    return-object v0

    .line 152
    :pswitch_35
    const-string v0, "openSessionForUsageStats"

    return-object v0

    .line 148
    :pswitch_38
    const-string v0, "openSession"

    return-object v0

    nop

    :pswitch_data_3c
    .packed-switch 0x1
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

    .line 139
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 806
    const/16 v0, 0x11

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 227
    invoke-static {p1}, Landroid/net/INetworkStatsService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 231
    const-string v0, "android.net.INetworkStatsService"

    .line 232
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 233
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 235
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 236
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 237
    return v1

    .line 239
    :cond_16
    packed-switch p1, :pswitch_data_17c

    .line 425
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 418
    :pswitch_1e
    invoke-virtual {p0}, Landroid/net/INetworkStatsService$Stub;->getRateLimitCacheConfig()Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    move-result-object v2

    .line 419
    .local v2, "_result":Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 420
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 421
    goto/16 :goto_17b

    .line 406
    .end local v2    # "_result":Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;
    :pswitch_2a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 408
    .local v4, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 410
    .local v5, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v7

    .line 411
    .local v7, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 412
    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/net/INetworkStatsService$Stub;->setStatsProviderWarningAndLimitAsync(Ljava/lang/String;JJ)V

    .line 413
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 414
    goto/16 :goto_17b

    .line 397
    .end local v4    # "_arg0":Ljava/lang/String;
    .end local v5    # "_arg1":J
    .end local v7    # "_arg2":J
    :pswitch_42
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 398
    .local v2, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 399
    invoke-virtual {p0, v2, v3}, Landroid/net/INetworkStatsService$Stub;->advisePersistThreshold(J)V

    .line 400
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 401
    goto/16 :goto_17b

    .line 386
    .end local v2    # "_arg0":J
    :pswitch_51
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 388
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 389
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 390
    invoke-virtual {p0, v2, v3}, Landroid/net/INetworkStatsService$Stub;->noteUidForeground(IZ)V

    .line 391
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    goto/16 :goto_17b

    .line 374
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Z
    :pswitch_64
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 376
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/netstats/provider/INetworkStatsProvider$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/netstats/provider/INetworkStatsProvider;

    move-result-object v3

    .line 377
    .local v3, "_arg1":Landroid/net/netstats/provider/INetworkStatsProvider;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 378
    invoke-virtual {p0, v2, v3}, Landroid/net/INetworkStatsService$Stub;->registerNetworkStatsProvider(Ljava/lang/String;Landroid/net/netstats/provider/INetworkStatsProvider;)Landroid/net/netstats/provider/INetworkStatsProviderCallback;

    move-result-object v4

    .line 379
    .local v4, "_result":Landroid/net/netstats/provider/INetworkStatsProviderCallback;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 380
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 381
    goto/16 :goto_17b

    .line 366
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/net/netstats/provider/INetworkStatsProvider;
    .end local v4    # "_result":Landroid/net/netstats/provider/INetworkStatsProviderCallback;
    :pswitch_7f
    invoke-virtual {p0}, Landroid/net/INetworkStatsService$Stub;->getTotalStats()Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object v2

    .line 367
    .local v2, "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 368
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 369
    goto/16 :goto_17b

    .line 357
    .end local v2    # "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    :pswitch_8b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 358
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 359
    invoke-virtual {p0, v2}, Landroid/net/INetworkStatsService$Stub;->getIfaceStats(Ljava/lang/String;)Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object v3

    .line 360
    .local v3, "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 361
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 362
    goto/16 :goto_17b

    .line 347
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    :pswitch_9e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 348
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 349
    invoke-virtual {p0, v2}, Landroid/net/INetworkStatsService$Stub;->getUidStats(I)Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object v3

    .line 350
    .restart local v3    # "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 351
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 352
    goto/16 :goto_17b

    .line 338
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Landroid/net/connectivity/android/net/netstats/StatsResult;
    :pswitch_b1
    sget-object v2, Landroid/net/DataUsageRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/DataUsageRequest;

    .line 339
    .local v2, "_arg0":Landroid/net/DataUsageRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 340
    invoke-virtual {p0, v2}, Landroid/net/INetworkStatsService$Stub;->unregisterUsageRequest(Landroid/net/DataUsageRequest;)V

    .line 341
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 342
    goto/16 :goto_17b

    .line 324
    .end local v2    # "_arg0":Landroid/net/DataUsageRequest;
    :pswitch_c4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 326
    .local v2, "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/net/DataUsageRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/DataUsageRequest;

    .line 328
    .local v3, "_arg1":Landroid/net/DataUsageRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/android/net/netstats/IUsageCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/netstats/IUsageCallback;

    move-result-object v4

    .line 329
    .local v4, "_arg2":Landroid/net/connectivity/android/net/netstats/IUsageCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 330
    invoke-virtual {p0, v2, v3, v4}, Landroid/net/INetworkStatsService$Stub;->registerUsageCallback(Ljava/lang/String;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;)Landroid/net/DataUsageRequest;

    move-result-object v5

    .line 331
    .local v5, "_result":Landroid/net/DataUsageRequest;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 332
    invoke-virtual {p3, v5, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 333
    goto/16 :goto_17b

    .line 317
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/net/DataUsageRequest;
    .end local v4    # "_arg2":Landroid/net/connectivity/android/net/netstats/IUsageCallback;
    .end local v5    # "_result":Landroid/net/DataUsageRequest;
    :pswitch_e7
    invoke-virtual {p0}, Landroid/net/INetworkStatsService$Stub;->forceUpdate()V

    .line 318
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 319
    goto/16 :goto_17b

    .line 303
    :pswitch_ef
    sget-object v2, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/Network;

    .line 305
    .local v2, "_arg0":[Landroid/net/Network;
    sget-object v3, Landroid/net/NetworkStateSnapshot;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/net/NetworkStateSnapshot;

    .line 307
    .local v3, "_arg1":[Landroid/net/NetworkStateSnapshot;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 309
    .local v4, "_arg2":Ljava/lang/String;
    sget-object v5, Landroid/net/UnderlyingNetworkInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/net/UnderlyingNetworkInfo;

    .line 310
    .local v5, "_arg3":[Landroid/net/UnderlyingNetworkInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 311
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/net/INetworkStatsService$Stub;->notifyNetworkStatus([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;[Landroid/net/UnderlyingNetworkInfo;)V

    .line 312
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 313
    goto :goto_17b

    .line 290
    .end local v2    # "_arg0":[Landroid/net/Network;
    .end local v3    # "_arg1":[Landroid/net/NetworkStateSnapshot;
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_arg3":[Landroid/net/UnderlyingNetworkInfo;
    :pswitch_115
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 292
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 294
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 295
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 296
    invoke-virtual {p0, v2, v3, v4}, Landroid/net/INetworkStatsService$Stub;->incrementOperationCount(III)V

    .line 297
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    goto :goto_17b

    .line 282
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_12b
    invoke-virtual {p0}, Landroid/net/INetworkStatsService$Stub;->getMobileIfaces()[Ljava/lang/String;

    move-result-object v2

    .line 283
    .local v2, "_result":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 284
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 285
    goto :goto_17b

    .line 273
    .end local v2    # "_result":[Ljava/lang/String;
    :pswitch_136
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 274
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 275
    invoke-virtual {p0, v2}, Landroid/net/INetworkStatsService$Stub;->getUidStatsForTransport(I)Landroid/net/NetworkStats;

    move-result-object v3

    .line 276
    .local v3, "_result":Landroid/net/NetworkStats;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 277
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 278
    goto :goto_17b

    .line 263
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Landroid/net/NetworkStats;
    :pswitch_148
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 264
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 265
    invoke-virtual {p0, v2}, Landroid/net/INetworkStatsService$Stub;->getDataLayerSnapshotForUid(I)Landroid/net/NetworkStats;

    move-result-object v3

    .line 266
    .restart local v3    # "_result":Landroid/net/NetworkStats;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 267
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 268
    goto :goto_17b

    .line 251
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Landroid/net/NetworkStats;
    :pswitch_15a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 253
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 254
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 255
    invoke-virtual {p0, v2, v3}, Landroid/net/INetworkStatsService$Stub;->openSessionForUsageStats(ILjava/lang/String;)Landroid/net/INetworkStatsSession;

    move-result-object v4

    .line 256
    .local v4, "_result":Landroid/net/INetworkStatsSession;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 257
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 258
    goto :goto_17b

    .line 243
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":Landroid/net/INetworkStatsSession;
    :pswitch_170
    invoke-virtual {p0}, Landroid/net/INetworkStatsService$Stub;->openSession()Landroid/net/INetworkStatsSession;

    move-result-object v2

    .line 244
    .local v2, "_result":Landroid/net/INetworkStatsSession;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 245
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 246
    nop

    .line 428
    .end local v2    # "_result":Landroid/net/INetworkStatsSession;
    :goto_17b
    return v1

    :pswitch_data_17c
    .packed-switch 0x1
        :pswitch_170
        :pswitch_15a
        :pswitch_148
        :pswitch_136
        :pswitch_12b
        :pswitch_115
        :pswitch_ef
        :pswitch_e7
        :pswitch_c4
        :pswitch_b1
        :pswitch_9e
        :pswitch_8b
        :pswitch_7f
        :pswitch_64
        :pswitch_51
        :pswitch_42
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
