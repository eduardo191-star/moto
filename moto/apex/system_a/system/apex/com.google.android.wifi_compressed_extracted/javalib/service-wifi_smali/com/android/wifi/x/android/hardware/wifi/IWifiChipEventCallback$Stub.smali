.class public abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 137
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 138
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 139
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->DESCRIPTOR:Ljava/lang/String;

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

    .line 162
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 164
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 167
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 171
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 172
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 176
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 177
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    packed-switch p1, :pswitch_data_8c

    .line 241
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 235
    :pswitch_3b
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;

    .line 236
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onRadioModeChange([Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;)V

    goto :goto_8a

    .line 226
    :pswitch_47
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 228
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 229
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onIfaceRemoved(ILjava/lang/String;)V

    goto :goto_8a

    .line 217
    :pswitch_53
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 219
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 220
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onIfaceAdded(ILjava/lang/String;)V

    goto :goto_8a

    .line 208
    :pswitch_5f
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;

    .line 210
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 211
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;[B)V

    goto :goto_8a

    .line 199
    :pswitch_6f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 201
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 202
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onDebugErrorAlert(I[B)V

    goto :goto_8a

    .line 192
    :pswitch_7b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 193
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onChipReconfigured(I)V

    goto :goto_8a

    .line 185
    :pswitch_83
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 186
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;->onChipReconfigureFailure(I)V

    :goto_8a
    return v2

    nop

    :pswitch_data_8c
    .packed-switch 0x1
        :pswitch_83
        :pswitch_7b
        :pswitch_6f
        :pswitch_5f
        :pswitch_53
        :pswitch_47
        :pswitch_3b
    .end packed-switch
.end method
