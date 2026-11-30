.class public abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiStaIfaceEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 158
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 159
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 160
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 9

    .line 183
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 185
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 188
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 192
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 193
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 197
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 198
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    packed-switch p1, :pswitch_data_ec

    .line 310
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 302
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 304
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 305
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionResume(II)V

    goto/16 :goto_ea

    .line 293
    :pswitch_48
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 295
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 296
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionSuspend(II)V

    goto/16 :goto_ea

    .line 282
    :pswitch_55
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 284
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 286
    sget-object p4, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;

    .line 287
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionStats(IILcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;)V

    goto/16 :goto_ea

    .line 271
    :pswitch_6a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 273
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 275
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p2

    .line 276
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionTeardown(IIB)V

    goto :goto_ea

    .line 262
    :pswitch_7a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 264
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    .line 265
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionUpdate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V

    goto :goto_ea

    .line 253
    :pswitch_8a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 255
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    .line 256
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtSessionCreate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V

    goto :goto_ea

    .line 244
    :pswitch_9a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 246
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p2

    .line 247
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onTwtFailure(IB)V

    goto :goto_ea

    .line 233
    :pswitch_a6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    const/4 p3, 0x6

    .line 235
    filled-new-array {p3}, [I

    move-result-object p3

    const-class p4, [B

    invoke-virtual {p2, p4, p3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    .line 237
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 238
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onRssiThresholdBreached(I[BI)V

    goto :goto_ea

    .line 224
    :pswitch_bf
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 226
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/StaScanData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/wifi/x/android/hardware/wifi/StaScanData;

    .line 227
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onBackgroundScanResults(I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)V

    goto :goto_ea

    .line 217
    :pswitch_cf
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 218
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onBackgroundScanFailure(I)V

    goto :goto_ea

    .line 206
    :pswitch_d7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 208
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 210
    sget-object p4, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;

    .line 211
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;->onBackgroundFullScanResult(IILcom/android/wifi/x/android/hardware/wifi/StaScanResult;)V

    :goto_ea
    return v2

    nop

    :pswitch_data_ec
    .packed-switch 0x1
        :pswitch_d7
        :pswitch_cf
        :pswitch_bf
        :pswitch_a6
        :pswitch_9a
        :pswitch_8a
        :pswitch_7a
        :pswitch_6a
        :pswitch_55
        :pswitch_48
        :pswitch_3b
    .end packed-switch
.end method
