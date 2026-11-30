.class public abstract Landroid/companion/virtual/IVirtualDeviceManager$Stub;
.super Landroid/os/Binder;
.source "IVirtualDeviceManager.java"

# interfaces
.implements Landroid/companion/virtual/IVirtualDeviceManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/companion/virtual/IVirtualDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/companion/virtual/IVirtualDeviceManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_createVirtualDevice:I = 0x1

.field static final blacklist TRANSACTION_createVirtualDisplay:I = 0xa

.field static final blacklist TRANSACTION_getAllPersistentDeviceIds:I = 0xf

.field static final blacklist TRANSACTION_getAudioPlaybackSessionId:I = 0xb

.field static final blacklist TRANSACTION_getAudioRecordingSessionId:I = 0xc

.field static final blacklist TRANSACTION_getDeviceIdForDisplayId:I = 0x6

.field static final blacklist TRANSACTION_getDevicePolicy:I = 0x9

.field static final blacklist TRANSACTION_getDisplayNameForPersistentDeviceId:I = 0x7

.field static final blacklist TRANSACTION_getVirtualDevice:I = 0x3

.field static final blacklist TRANSACTION_getVirtualDevices:I = 0x2

.field static final blacklist TRANSACTION_isValidVirtualDeviceId:I = 0x8

.field static final blacklist TRANSACTION_isVirtualDeviceOwnedMirrorDisplay:I = 0xe

.field static final blacklist TRANSACTION_playSoundEffect:I = 0xd

.field static final blacklist TRANSACTION_registerVirtualDeviceListener:I = 0x4

.field static final blacklist TRANSACTION_unregisterVirtualDeviceListener:I = 0x5


# instance fields
.field private final blacklist mEnforcer:Landroid/os/PermissionEnforcer;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 151
    nop

    .line 152
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v0

    .line 151
    invoke-static {v0}, Landroid/os/PermissionEnforcer;->fromContext(Landroid/content/Context;)Landroid/os/PermissionEnforcer;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;-><init>(Landroid/os/PermissionEnforcer;)V

    .line 153
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/PermissionEnforcer;)V
    .registers 4
    .param p1, "enforcer"    # Landroid/os/PermissionEnforcer;

    .line 141
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 142
    const-string v0, "android.companion.virtual.IVirtualDeviceManager"

    invoke-virtual {p0, p0, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 143
    if-eqz p1, :cond_d

    .line 146
    iput-object p1, p0, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    .line 147
    return-void

    .line 144
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "enforcer cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDeviceManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 160
    if-nez p0, :cond_4

    .line 161
    const/4 v0, 0x0

    return-object v0

    .line 163
    :cond_4
    const-string v0, "android.companion.virtual.IVirtualDeviceManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 164
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/companion/virtual/IVirtualDeviceManager;

    if-eqz v1, :cond_14

    .line 165
    move-object v1, v0

    check-cast v1, Landroid/companion/virtual/IVirtualDeviceManager;

    return-object v1

    .line 167
    :cond_14
    new-instance v1, Landroid/companion/virtual/IVirtualDeviceManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 176
    packed-switch p0, :pswitch_data_38

    .line 240
    const/4 v0, 0x0

    return-object v0

    .line 236
    :pswitch_5
    const-string v0, "getAllPersistentDeviceIds"

    return-object v0

    .line 232
    :pswitch_8
    const-string/jumbo v0, "isVirtualDeviceOwnedMirrorDisplay"

    return-object v0

    .line 228
    :pswitch_c
    const-string/jumbo v0, "playSoundEffect"

    return-object v0

    .line 224
    :pswitch_10
    const-string v0, "getAudioRecordingSessionId"

    return-object v0

    .line 220
    :pswitch_13
    const-string v0, "getAudioPlaybackSessionId"

    return-object v0

    .line 216
    :pswitch_16
    const-string v0, "createVirtualDisplay"

    return-object v0

    .line 212
    :pswitch_19
    const-string v0, "getDevicePolicy"

    return-object v0

    .line 208
    :pswitch_1c
    const-string/jumbo v0, "isValidVirtualDeviceId"

    return-object v0

    .line 204
    :pswitch_20
    const-string v0, "getDisplayNameForPersistentDeviceId"

    return-object v0

    .line 200
    :pswitch_23
    const-string v0, "getDeviceIdForDisplayId"

    return-object v0

    .line 196
    :pswitch_26
    const-string/jumbo v0, "unregisterVirtualDeviceListener"

    return-object v0

    .line 192
    :pswitch_2a
    const-string/jumbo v0, "registerVirtualDeviceListener"

    return-object v0

    .line 188
    :pswitch_2e
    const-string v0, "getVirtualDevice"

    return-object v0

    .line 184
    :pswitch_31
    const-string v0, "getVirtualDevices"

    return-object v0

    .line 180
    :pswitch_34
    const-string v0, "createVirtualDevice"

    return-object v0

    nop

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2a
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_c
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 171
    return-object p0
.end method

.method protected blacklist createVirtualDevice_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 780
    iget-object v0, p0, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.CREATE_VIRTUAL_DEVICE"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 781
    return-void
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 799
    const/16 v0, 0xe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 247
    invoke-static {p1}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 24
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 251
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    const-string v11, "android.companion.virtual.IVirtualDeviceManager"

    .line 252
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt v8, v12, :cond_15

    const v0, 0xffffff

    if-gt v8, v0, :cond_15

    .line 253
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 255
    :cond_15
    const v0, 0x5f4e5446

    if-ne v8, v0, :cond_1e

    .line 256
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 257
    return v12

    .line 259
    :cond_1e
    packed-switch v8, :pswitch_data_18c

    .line 430
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 423
    :pswitch_26
    invoke-virtual/range {p0 .. p0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getAllPersistentDeviceIds()Ljava/util/List;

    move-result-object v0

    .line 424
    .local v0, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 425
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 426
    goto/16 :goto_18a

    .line 414
    .end local v0    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_32
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 415
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 416
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->isVirtualDeviceOwnedMirrorDisplay(I)Z

    move-result v1

    .line 417
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 418
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 419
    goto/16 :goto_18a

    .line 403
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_45
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 405
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 406
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 407
    invoke-virtual {v7, v0, v1}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->playSoundEffect(II)V

    .line 408
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 409
    goto/16 :goto_18a

    .line 393
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_58
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 394
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 395
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getAudioRecordingSessionId(I)I

    move-result v1

    .line 396
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 397
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 398
    goto/16 :goto_18a

    .line 383
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_6b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 384
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 385
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getAudioPlaybackSessionId(I)I

    move-result v1

    .line 386
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 387
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 388
    goto/16 :goto_18a

    .line 367
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_7e
    sget-object v0, Landroid/hardware/display/VirtualDisplayConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/VirtualDisplayConfig;

    .line 369
    .local v0, "_arg0":Landroid/hardware/display/VirtualDisplayConfig;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/hardware/display/IVirtualDisplayCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IVirtualDisplayCallback;

    move-result-object v1

    .line 371
    .local v1, "_arg1":Landroid/hardware/display/IVirtualDisplayCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/companion/virtual/IVirtualDevice$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDevice;

    move-result-object v2

    .line 373
    .local v2, "_arg2":Landroid/companion/virtual/IVirtualDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 374
    .local v3, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 375
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->createVirtualDisplay(Landroid/hardware/display/VirtualDisplayConfig;Landroid/hardware/display/IVirtualDisplayCallback;Landroid/companion/virtual/IVirtualDevice;Ljava/lang/String;)I

    move-result v4

    .line 376
    .local v4, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 377
    invoke-virtual {v10, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 378
    goto/16 :goto_18a

    .line 355
    .end local v0    # "_arg0":Landroid/hardware/display/VirtualDisplayConfig;
    .end local v1    # "_arg1":Landroid/hardware/display/IVirtualDisplayCallback;
    .end local v2    # "_arg2":Landroid/companion/virtual/IVirtualDevice;
    .end local v3    # "_arg3":Ljava/lang/String;
    .end local v4    # "_result":I
    :pswitch_a9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 357
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 358
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 359
    invoke-virtual {v7, v0, v1}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getDevicePolicy(II)I

    move-result v2

    .line 360
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 361
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 362
    goto/16 :goto_18a

    .line 345
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_c0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 346
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 347
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->isValidVirtualDeviceId(I)Z

    move-result v1

    .line 348
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 349
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 350
    goto/16 :goto_18a

    .line 329
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_d3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 330
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 331
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getDisplayNameForPersistentDeviceId(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 332
    .local v1, "_result":Ljava/lang/CharSequence;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 333
    if-eqz v1, :cond_eb

    .line 334
    invoke-virtual {v10, v12}, Landroid/os/Parcel;->writeInt(I)V

    .line 335
    invoke-static {v1, v10, v12}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    goto/16 :goto_18a

    .line 338
    :cond_eb
    const/4 v2, 0x0

    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 340
    goto/16 :goto_18a

    .line 319
    .end local v0    # "_arg0":Ljava/lang/String;
    .end local v1    # "_result":Ljava/lang/CharSequence;
    :pswitch_f1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 320
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 321
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getDeviceIdForDisplayId(I)I

    move-result v1

    .line 322
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 323
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 324
    goto/16 :goto_18a

    .line 310
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_104
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/companion/virtual/IVirtualDeviceListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDeviceListener;

    move-result-object v0

    .line 311
    .local v0, "_arg0":Landroid/companion/virtual/IVirtualDeviceListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 312
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->unregisterVirtualDeviceListener(Landroid/companion/virtual/IVirtualDeviceListener;)V

    .line 313
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 314
    goto/16 :goto_18a

    .line 301
    .end local v0    # "_arg0":Landroid/companion/virtual/IVirtualDeviceListener;
    :pswitch_117
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/companion/virtual/IVirtualDeviceListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDeviceListener;

    move-result-object v0

    .line 302
    .restart local v0    # "_arg0":Landroid/companion/virtual/IVirtualDeviceListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 303
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->registerVirtualDeviceListener(Landroid/companion/virtual/IVirtualDeviceListener;)V

    .line 304
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 305
    goto :goto_18a

    .line 291
    .end local v0    # "_arg0":Landroid/companion/virtual/IVirtualDeviceListener;
    :pswitch_129
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 292
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 293
    invoke-virtual {v7, v0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getVirtualDevice(I)Landroid/companion/virtual/VirtualDevice;

    move-result-object v1

    .line 294
    .local v1, "_result":Landroid/companion/virtual/VirtualDevice;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 295
    invoke-virtual {v10, v1, v12}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 296
    goto :goto_18a

    .line 283
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Landroid/companion/virtual/VirtualDevice;
    :pswitch_13b
    invoke-virtual/range {p0 .. p0}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->getVirtualDevices()Ljava/util/List;

    move-result-object v0

    .line 284
    .local v0, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/companion/virtual/VirtualDevice;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 285
    invoke-virtual {v10, v0, v12}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 286
    goto :goto_18a

    .line 264
    .end local v0    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/companion/virtual/VirtualDevice;>;"
    :pswitch_146
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v13

    .line 266
    .local v13, "_arg0":Landroid/os/IBinder;
    sget-object v0, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/content/AttributionSource;

    .line 268
    .local v14, "_arg1":Landroid/content/AttributionSource;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 270
    .local v15, "_arg2":I
    sget-object v0, Landroid/companion/virtual/VirtualDeviceParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/companion/virtual/VirtualDeviceParams;

    .line 272
    .local v16, "_arg3":Landroid/companion/virtual/VirtualDeviceParams;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/companion/virtual/IVirtualDeviceActivityListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDeviceActivityListener;

    move-result-object v17

    .line 274
    .local v17, "_arg4":Landroid/companion/virtual/IVirtualDeviceActivityListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/companion/virtual/IVirtualDeviceSoundEffectListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtual/IVirtualDeviceSoundEffectListener;

    move-result-object v18

    .line 275
    .local v18, "_arg5":Landroid/companion/virtual/IVirtualDeviceSoundEffectListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 276
    move-object/from16 v0, p0

    move-object v1, v13

    move-object v2, v14

    move v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Landroid/companion/virtual/IVirtualDeviceManager$Stub;->createVirtualDevice(Landroid/os/IBinder;Landroid/content/AttributionSource;ILandroid/companion/virtual/VirtualDeviceParams;Landroid/companion/virtual/IVirtualDeviceActivityListener;Landroid/companion/virtual/IVirtualDeviceSoundEffectListener;)Landroid/companion/virtual/IVirtualDevice;

    move-result-object v0

    .line 277
    .local v0, "_result":Landroid/companion/virtual/IVirtualDevice;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 278
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 279
    nop

    .line 433
    .end local v0    # "_result":Landroid/companion/virtual/IVirtualDevice;
    .end local v13    # "_arg0":Landroid/os/IBinder;
    .end local v14    # "_arg1":Landroid/content/AttributionSource;
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":Landroid/companion/virtual/VirtualDeviceParams;
    .end local v17    # "_arg4":Landroid/companion/virtual/IVirtualDeviceActivityListener;
    .end local v18    # "_arg5":Landroid/companion/virtual/IVirtualDeviceSoundEffectListener;
    :goto_18a
    return v12

    nop

    :pswitch_data_18c
    .packed-switch 0x1
        :pswitch_146
        :pswitch_13b
        :pswitch_129
        :pswitch_117
        :pswitch_104
        :pswitch_f1
        :pswitch_d3
        :pswitch_c0
        :pswitch_a9
        :pswitch_7e
        :pswitch_6b
        :pswitch_58
        :pswitch_45
        :pswitch_32
        :pswitch_26
    .end packed-switch
.end method
