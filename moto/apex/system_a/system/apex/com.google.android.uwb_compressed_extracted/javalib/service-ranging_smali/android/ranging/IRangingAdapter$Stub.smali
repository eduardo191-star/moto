.class public abstract Landroid/ranging/IRangingAdapter$Stub;
.super Landroid/os/Binder;
.source "IRangingAdapter.java"

# interfaces
.implements Landroid/ranging/IRangingAdapter;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 66
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 67
    const-string v0, "android.ranging.IRangingAdapter"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_2c

    const/4 p0, 0x0

    return-object p0

    .line 143
    :pswitch_5
    const-string p0, "registerOobSendDataListener"

    return-object p0

    .line 139
    :pswitch_8
    const-string p0, "deviceOobClosed"

    return-object p0

    .line 135
    :pswitch_b
    const-string p0, "deviceOobReconnected"

    return-object p0

    .line 131
    :pswitch_e
    const-string p0, "deviceOobDisconnected"

    return-object p0

    .line 127
    :pswitch_11
    const-string p0, "oobDataReceived"

    return-object p0

    .line 123
    :pswitch_14
    const-string p0, "unregisterCapabilitiesCallback"

    return-object p0

    .line 119
    :pswitch_17
    const-string p0, "registerCapabilitiesCallback"

    return-object p0

    .line 115
    :pswitch_1a
    const-string p0, "stopRanging"

    return-object p0

    .line 111
    :pswitch_1d
    const-string p0, "removeDevice"

    return-object p0

    .line 107
    :pswitch_20
    const-string p0, "addOobDevice"

    return-object p0

    .line 103
    :pswitch_23
    const-string p0, "addRawDevice"

    return-object p0

    .line 99
    :pswitch_26
    const-string p0, "reconfigureRangingInterval"

    return-object p0

    .line 95
    :pswitch_29
    const-string p0, "startRanging"

    return-object p0

    :pswitch_data_2c
    .packed-switch 0x1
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
    const/16 p0, 0xc

    return p0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 154
    invoke-static {p1}, Landroid/ranging/IRangingAdapter$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    .line 159
    const-string v0, "android.ranging.IRangingAdapter"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 160
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 163
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_148

    .line 303
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 295
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/ranging/oob/IOobSendDataListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/ranging/oob/IOobSendDataListener;

    move-result-object p1

    .line 296
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 297
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->registerOobSendDataListener(Landroid/ranging/oob/IOobSendDataListener;)V

    .line 298
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 286
    :pswitch_31
    sget-object p1, Landroid/ranging/oob/OobHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/oob/OobHandle;

    .line 287
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 288
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->deviceOobClosed(Landroid/ranging/oob/OobHandle;)V

    .line 289
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 277
    :pswitch_44
    sget-object p1, Landroid/ranging/oob/OobHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/oob/OobHandle;

    .line 278
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 279
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->deviceOobReconnected(Landroid/ranging/oob/OobHandle;)V

    .line 280
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 268
    :pswitch_57
    sget-object p1, Landroid/ranging/oob/OobHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/oob/OobHandle;

    .line 269
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 270
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->deviceOobDisconnected(Landroid/ranging/oob/OobHandle;)V

    .line 271
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 257
    :pswitch_6a
    sget-object p1, Landroid/ranging/oob/OobHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/oob/OobHandle;

    .line 259
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p4

    .line 260
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 261
    invoke-interface {p0, p1, p4}, Landroid/ranging/IRangingAdapter;->oobDataReceived(Landroid/ranging/oob/OobHandle;[B)V

    .line 262
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 248
    :pswitch_81
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/ranging/IRangingCapabilitiesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/ranging/IRangingCapabilitiesCallback;

    move-result-object p1

    .line 249
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 250
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    .line 251
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 239
    :pswitch_94
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/ranging/IRangingCapabilitiesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/ranging/IRangingCapabilitiesCallback;

    move-result-object p1

    .line 240
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 241
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    .line 242
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 230
    :pswitch_a7
    sget-object p1, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionHandle;

    .line 231
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 232
    invoke-interface {p0, p1}, Landroid/ranging/IRangingAdapter;->stopRanging(Landroid/ranging/SessionHandle;)V

    .line 233
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_147

    .line 219
    :pswitch_ba
    sget-object p1, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionHandle;

    .line 221
    sget-object p4, Landroid/ranging/RangingDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/ranging/RangingDevice;

    .line 222
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 223
    invoke-interface {p0, p1, p4}, Landroid/ranging/IRangingAdapter;->removeDevice(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V

    .line 224
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_147

    .line 208
    :pswitch_d4
    sget-object p1, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionHandle;

    .line 210
    sget-object p4, Landroid/ranging/oob/OobResponderRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/ranging/oob/OobResponderRangingConfig;

    .line 211
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 212
    invoke-interface {p0, p1, p4}, Landroid/ranging/IRangingAdapter;->addOobDevice(Landroid/ranging/SessionHandle;Landroid/ranging/oob/OobResponderRangingConfig;)V

    .line 213
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_147

    .line 197
    :pswitch_ee
    sget-object p1, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionHandle;

    .line 199
    sget-object p4, Landroid/ranging/raw/RawResponderRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/ranging/raw/RawResponderRangingConfig;

    .line 200
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 201
    invoke-interface {p0, p1, p4}, Landroid/ranging/IRangingAdapter;->addRawDevice(Landroid/ranging/SessionHandle;Landroid/ranging/raw/RawResponderRangingConfig;)V

    .line 202
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_147

    .line 186
    :pswitch_108
    sget-object p1, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionHandle;

    .line 188
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 189
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 190
    invoke-interface {p0, p1, p4}, Landroid/ranging/IRangingAdapter;->reconfigureRangingInterval(Landroid/ranging/SessionHandle;I)V

    .line 191
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_147

    .line 171
    :pswitch_11e
    sget-object p1, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/AttributionSource;

    .line 173
    sget-object p4, Landroid/ranging/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/ranging/SessionHandle;

    .line 175
    sget-object v0, Landroid/ranging/RangingPreference;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingPreference;

    .line 177
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/ranging/IRangingCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Landroid/ranging/IRangingCallbacks;

    move-result-object v2

    .line 178
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 179
    invoke-interface {p0, p1, p4, v0, v2}, Landroid/ranging/IRangingAdapter;->startRanging(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V

    .line 180
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_147
    return v1

    :pswitch_data_148
    .packed-switch 0x1
        :pswitch_11e
        :pswitch_108
        :pswitch_ee
        :pswitch_d4
        :pswitch_ba
        :pswitch_a7
        :pswitch_94
        :pswitch_81
        :pswitch_6a
        :pswitch_57
        :pswitch_44
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method
