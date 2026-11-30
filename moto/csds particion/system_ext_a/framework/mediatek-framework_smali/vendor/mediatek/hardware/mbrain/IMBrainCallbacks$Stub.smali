.class public abstract Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;
.super Landroid/os/Binder;
.source "IMBrainCallbacks.java"

# interfaces
.implements Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getDataFromClient:I = 0x3

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getMessgeFromClient:I = 0x2

.field static final blacklist TRANSACTION_notifyToClient:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 51
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->markVintfStability()V

    .line 52
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 53
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 60
    if-nez p0, :cond_4

    .line 61
    const/4 v0, 0x0

    return-object v0

    .line 63
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 64
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    if-eqz v1, :cond_14

    .line 65
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    return-object v1

    .line 67
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 71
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

    .line 75
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 76
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 77
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 80
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 81
    return v2

    .line 83
    :cond_16
    if-ne p1, v1, :cond_23

    .line 84
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 85
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    return v2

    .line 88
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 90
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 91
    return v2

    .line 93
    :cond_33
    packed-switch p1, :pswitch_data_80

    .line 129
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 119
    :pswitch_3b
    sget-object v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;

    .line 120
    .local v1, "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 121
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->getDataFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;)Z

    move-result v3

    .line 122
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 124
    invoke-virtual {p3, v1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 125
    goto :goto_7f

    .line 108
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;
    .end local v3    # "_result":Z
    :pswitch_54
    sget-object v1, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 109
    .local v1, "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 110
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z

    move-result v3

    .line 111
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 112
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 113
    invoke-virtual {p3, v1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 114
    goto :goto_7f

    .line 98
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .end local v3    # "_result":Z
    :pswitch_6d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 99
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 100
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->notifyToClient(Ljava/lang/String;)Z

    move-result v3

    .line 101
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 103
    nop

    .line 132
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Z
    :goto_7f
    return v2

    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_6d
        :pswitch_54
        :pswitch_3b
    .end packed-switch
.end method
