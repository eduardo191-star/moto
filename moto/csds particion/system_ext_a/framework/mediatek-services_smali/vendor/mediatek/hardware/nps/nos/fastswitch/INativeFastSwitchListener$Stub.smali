.class public abstract Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;
.super Landroid/os/Binder;
.source "INativeFastSwitchListener.java"

# interfaces
.implements Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_onFastSwitchInfoNotify:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 43
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->markVintfStability()V

    .line 44
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 52
    if-nez p0, :cond_4

    .line 53
    const/4 v0, 0x0

    return-object v0

    .line 55
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 56
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;

    if-eqz v1, :cond_14

    .line 57
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;

    return-object v1

    .line 59
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 63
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

    .line 67
    sget-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 68
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 69
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 71
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 72
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 73
    return v2

    .line 75
    :cond_16
    if-ne p1, v1, :cond_23

    .line 76
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 77
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    return v2

    .line 80
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 81
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 82
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 83
    return v2

    .line 85
    :cond_33
    packed-switch p1, :pswitch_data_4c

    .line 97
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 90
    :pswitch_3b
    sget-object v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 91
    .local v1, "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 92
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener$Stub;->onFastSwitchInfoNotify(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V

    .line 93
    nop

    .line 100
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    return v2

    nop

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_3b
    .end packed-switch
.end method
