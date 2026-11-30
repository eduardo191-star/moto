.class public abstract Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;
.super Landroid/os/Binder;
.source "INativeFastSwitch.java"

# interfaces
.implements Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_addFastSwitchListener:I = 0x1

.field static final TRANSACTION_configFastSwitchInfo:I = 0x2

.field static final TRANSACTION_configFastSwitchInfoWithIntResult:I = 0x3

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 50
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->markVintfStability()V

    .line 51
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 59
    if-nez p0, :cond_4

    .line 60
    const/4 v0, 0x0

    return-object v0

    .line 62
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 63
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    if-eqz v1, :cond_14

    .line 64
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    return-object v1

    .line 66
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 70
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 9
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 74
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 75
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 76
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 79
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    return v2

    .line 82
    :cond_16
    if-ne p1, v1, :cond_23

    .line 83
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 84
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    return v2

    .line 87
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 88
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 89
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    return v2

    .line 92
    :cond_33
    packed-switch p1, :pswitch_data_70

    .line 122
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 113
    :pswitch_3b
    sget-object v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 114
    .local v1, "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 115
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I

    move-result v3

    .line 116
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 118
    goto :goto_6f

    .line 105
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .end local v3    # "_result":I
    :pswitch_51
    sget-object v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 106
    .restart local v1    # "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 107
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V

    .line 108
    goto :goto_6f

    .line 97
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    :pswitch_60
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;

    move-result-object v1

    .line 98
    .local v1, "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 99
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->addFastSwitchListener(Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;)V

    .line 100
    nop

    .line 125
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;
    :goto_6f
    return v2

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_60
        :pswitch_51
        :pswitch_3b
    .end packed-switch
.end method
