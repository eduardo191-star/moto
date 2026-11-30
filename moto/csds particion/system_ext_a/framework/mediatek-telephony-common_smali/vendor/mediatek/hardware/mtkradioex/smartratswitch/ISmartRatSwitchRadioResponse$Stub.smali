.class public abstract Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;
.super Landroid/os/Binder;
.source "ISmartRatSwitchRadioResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getSmartRatSwitchResponse:I = 0x1

.field static final blacklist TRANSACTION_setSmartSceneSwitchResponse:I = 0x2

.field static final blacklist TRANSACTION_smartRatSwitchResponse:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 48
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->markVintfStability()V

    .line 49
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 50
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 57
    if-nez p0, :cond_4

    .line 58
    const/4 v0, 0x0

    return-object v0

    .line 60
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 61
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;

    if-eqz v1, :cond_14

    .line 62
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;

    return-object v1

    .line 64
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 68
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

    .line 72
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 73
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 74
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 76
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 77
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 78
    return v2

    .line 80
    :cond_16
    if-ne p1, v1, :cond_23

    .line 81
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 82
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    return v2

    .line 85
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 88
    return v2

    .line 90
    :cond_33
    packed-switch p1, :pswitch_data_6e

    .line 120
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 113
    :pswitch_3b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 114
    .local v1, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 115
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->smartRatSwitchResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 116
    goto :goto_6c

    .line 105
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_4a
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 106
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 107
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->setSmartSceneSwitchResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 108
    goto :goto_6c

    .line 95
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_59
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 97
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 98
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 99
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->getSmartRatSwitchResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 100
    nop

    .line 123
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :goto_6c
    return v2

    nop

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_59
        :pswitch_4a
        :pswitch_3b
    .end packed-switch
.end method
