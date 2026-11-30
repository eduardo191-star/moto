.class public abstract Landroid/app/sdksandbox/ISdkSandboxManager$Stub;
.super Landroid/os/Binder;
.source "ISdkSandboxManager.java"

# interfaces
.implements Landroid/app/sdksandbox/ISdkSandboxManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/sdksandbox/ISdkSandboxManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 82
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 83
    const-string v0, "android.app.sdksandbox.ISdkSandboxManager"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_32

    const/4 p0, 0x0

    return-object p0

    .line 167
    :pswitch_5
    const-string p0, "getAdServicesManager"

    return-object p0

    .line 163
    :pswitch_8
    const-string p0, "logSandboxActivityApiLatency"

    return-object p0

    .line 159
    :pswitch_b
    const-string p0, "logSandboxApiLatency"

    return-object p0

    .line 155
    :pswitch_e
    const-string p0, "stopSdkSandbox"

    return-object p0

    .line 151
    :pswitch_11
    const-string p0, "isSdkSandboxServiceRunning"

    return-object p0

    .line 147
    :pswitch_14
    const-string p0, "syncDataFromClient"

    return-object p0

    .line 143
    :pswitch_17
    const-string p0, "getSandboxedSdks"

    return-object p0

    .line 139
    :pswitch_1a
    const-string p0, "getAppOwnedSdkSandboxInterfaces"

    return-object p0

    .line 135
    :pswitch_1d
    const-string p0, "requestSurfacePackage"

    return-object p0

    .line 131
    :pswitch_20
    const-string p0, "unloadSdk"

    return-object p0

    .line 127
    :pswitch_23
    const-string p0, "loadSdk"

    return-object p0

    .line 123
    :pswitch_26
    const-string p0, "unregisterAppOwnedSdkSandboxInterface"

    return-object p0

    .line 119
    :pswitch_29
    const-string p0, "registerAppOwnedSdkSandboxInterface"

    return-object p0

    .line 115
    :pswitch_2c
    const-string p0, "removeSdkSandboxProcessDeathCallback"

    return-object p0

    .line 111
    :pswitch_2f
    const-string p0, "addSdkSandboxProcessDeathCallback"

    return-object p0

    :pswitch_data_32
    .packed-switch 0x1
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
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 1

    .line 0
    const/16 p0, 0xe

    return p0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 178
    invoke-static {p1}, Landroid/app/sdksandbox/ISdkSandboxManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 17

    .line 183
    const-string v4, "android.app.sdksandbox.ISdkSandboxManager"

    const/4 v10, 0x1

    if-lt p1, v10, :cond_d

    const v5, 0xffffff

    if-gt p1, v5, :cond_d

    .line 184
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v5, 0x5f4e5446

    if-ne p1, v5, :cond_16

    .line 187
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v10

    :cond_16
    packed-switch p1, :pswitch_data_1d2

    .line 387
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 380
    :pswitch_1e
    invoke-interface {p0}, Landroid/app/sdksandbox/ISdkSandboxManager;->getAdServicesManager()Landroid/os/IBinder;

    move-result-object v0

    .line 381
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 382
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    goto/16 :goto_1d0

    .line 368
    :pswitch_2a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 370
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 372
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 373
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 374
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->logSandboxActivityApiLatency(III)V

    .line 375
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1d0

    .line 359
    :pswitch_41
    sget-object v1, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 360
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 361
    invoke-interface {p0, v1}, Landroid/app/sdksandbox/ISdkSandboxManager;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 362
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1d0

    .line 350
    :pswitch_54
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 351
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 352
    invoke-interface {p0, v1}, Landroid/app/sdksandbox/ISdkSandboxManager;->stopSdkSandbox(Ljava/lang/String;)V

    .line 353
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1d0

    .line 340
    :pswitch_63
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 341
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 342
    invoke-interface {p0, v1}, Landroid/app/sdksandbox/ISdkSandboxManager;->isSdkSandboxServiceRunning(Ljava/lang/String;)Z

    move-result v0

    .line 343
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 344
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_1d0

    .line 326
    :pswitch_76
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 328
    sget-object v3, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 330
    sget-object v4, Landroid/app/sdksandbox/SharedPreferencesUpdate;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/SharedPreferencesUpdate;

    .line 332
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;

    move-result-object v5

    .line 333
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 334
    invoke-interface {p0, v1, v3, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->syncDataFromClient(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/SharedPreferencesUpdate;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;)V

    goto/16 :goto_1d0

    .line 314
    :pswitch_9a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 316
    sget-object v4, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 317
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 318
    invoke-interface {p0, v1, v4}, Landroid/app/sdksandbox/ISdkSandboxManager;->getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;

    move-result-object v0

    .line 319
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 320
    invoke-static {p3, v0, v10}, Landroid/app/sdksandbox/ISdkSandboxManager$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    goto/16 :goto_1d0

    .line 302
    :pswitch_b5
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 304
    sget-object v4, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 305
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 306
    invoke-interface {p0, v1, v4}, Landroid/app/sdksandbox/ISdkSandboxManager;->getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;

    move-result-object v0

    .line 307
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 308
    invoke-static {p3, v0, v10}, Landroid/app/sdksandbox/ISdkSandboxManager$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    goto/16 :goto_1d0

    .line 278
    :pswitch_d0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .line 282
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    move-object v5, v4

    .line 284
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    move-object v6, v5

    .line 286
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    move-object v7, v6

    .line 288
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 290
    sget-object v8, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v8}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 292
    sget-object v9, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v9}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Bundle;

    .line 294
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v11

    invoke-static {v11}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    move-result-object v11

    .line 295
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v0, p0

    move-object v2, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v11

    .line 296
    invoke-interface/range {v0 .. v9}, Landroid/app/sdksandbox/ISdkSandboxManager;->requestSurfacePackage(Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    goto/16 :goto_1d0

    .line 265
    :pswitch_111
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 267
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 269
    sget-object v5, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 270
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 271
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->unloadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 272
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1d0

    .line 247
    :pswitch_12c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    move-object v4, v3

    .line 251
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 253
    sget-object v5, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 255
    sget-object v6, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v6}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    .line 257
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v7

    invoke-static {v7}, Landroid/app/sdksandbox/ILoadSdkCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ILoadSdkCallback;

    move-result-object v7

    .line 258
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v0, p0

    move-object v2, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    .line 259
    invoke-interface/range {v0 .. v6}, Landroid/app/sdksandbox/ISdkSandboxManager;->loadSdk(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V

    goto :goto_1d0

    .line 234
    :pswitch_15d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 236
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 238
    sget-object v5, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 239
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 240
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->unregisterAppOwnedSdkSandboxInterface(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 241
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1d0

    .line 221
    :pswitch_177
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 223
    sget-object v4, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;

    .line 225
    sget-object v5, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 226
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->registerAppOwnedSdkSandboxInterface(Ljava/lang/String;Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 228
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1d0

    .line 208
    :pswitch_195
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 210
    sget-object v4, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 212
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;

    move-result-object v5

    .line 213
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 214
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->removeSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V

    .line 215
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1d0

    .line 195
    :pswitch_1b3
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 197
    sget-object v4, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 199
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;

    move-result-object v5

    .line 200
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 201
    invoke-interface {p0, v1, v4, v5}, Landroid/app/sdksandbox/ISdkSandboxManager;->addSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V

    .line 202
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_1d0
    return v10

    nop

    :pswitch_data_1d2
    .packed-switch 0x1
        :pswitch_1b3
        :pswitch_195
        :pswitch_177
        :pswitch_15d
        :pswitch_12c
        :pswitch_111
        :pswitch_d0
        :pswitch_b5
        :pswitch_9a
        :pswitch_76
        :pswitch_63
        :pswitch_54
        :pswitch_41
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
