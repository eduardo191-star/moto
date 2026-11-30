.class public abstract Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;
.super Landroid/os/Binder;
.source "IRsuRadioResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_sendRsuResponse:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->markVintfStability()V

    .line 43
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 44
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 51
    if-nez p0, :cond_4

    .line 52
    const/4 v0, 0x0

    return-object v0

    .line 54
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 55
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;

    if-eqz v1, :cond_14

    .line 56
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;

    return-object v1

    .line 58
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 62
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 66
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 67
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 68
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 71
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    return v2

    .line 74
    :cond_16
    if-ne p1, v1, :cond_23

    .line 75
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 76
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    return v2

    .line 79
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 80
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 81
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 82
    return v2

    .line 84
    :cond_33
    packed-switch p1, :pswitch_data_54

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 89
    :pswitch_3b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 91
    .local v1, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;

    .line 92
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 93
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->sendRsuResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;)V

    .line 94
    nop

    .line 101
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    return v2

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_3b
    .end packed-switch
.end method
