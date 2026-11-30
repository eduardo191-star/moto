.class public abstract Landroid/uwb/timesync/IEventCallback$Stub;
.super Landroid/os/Binder;
.source "IEventCallback.java"

# interfaces
.implements Landroid/uwb/timesync/IEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/IEventCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/timesync/IEventCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onRegisterFailure:I = 0x3

.field static final blacklist TRANSACTION_onRegisterSuccess:I = 0x2

.field static final blacklist TRANSACTION_onTimestamp:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 37
    const-string v0, "android.uwb.timesync.IEventCallback"

    invoke-virtual {p0, p0, v0}, Landroid/uwb/timesync/IEventCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 38
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/uwb/timesync/IEventCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 45
    if-nez p0, :cond_4

    .line 46
    const/4 v0, 0x0

    return-object v0

    .line 48
    :cond_4
    const-string v0, "android.uwb.timesync.IEventCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 49
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/uwb/timesync/IEventCallback;

    if-eqz v1, :cond_14

    .line 50
    move-object v1, v0

    check-cast v1, Landroid/uwb/timesync/IEventCallback;

    return-object v1

    .line 52
    :cond_14
    new-instance v1, Landroid/uwb/timesync/IEventCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/uwb/timesync/IEventCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 61
    packed-switch p0, :pswitch_data_e

    .line 77
    const/4 v0, 0x0

    return-object v0

    .line 73
    :pswitch_5
    const-string v0, "onTimestamp"

    return-object v0

    .line 69
    :pswitch_8
    const-string v0, "onRegisterFailure"

    return-object v0

    .line 65
    :pswitch_b
    const-string v0, "onRegisterSuccess"

    return-object v0

    :pswitch_data_e
    .packed-switch 0x2
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 56
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 191
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 84
    invoke-static {p1}, Landroid/uwb/timesync/IEventCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 14
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 88
    const-string v0, "android.uwb.timesync.IEventCallback"

    .line 89
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 90
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 92
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 93
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    return v1

    .line 96
    :cond_16
    packed-switch p1, :pswitch_data_48

    .line 126
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 111
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 113
    .local v4, "_arg0":[B
    sget-object v2, Landroid/uwb/timesync/BleTimestamp;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/uwb/timesync/BleTimestamp;

    .line 115
    .local v5, "_arg1":Landroid/uwb/timesync/BleTimestamp;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 117
    .local v6, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 119
    .local v7, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 120
    .local v8, "_arg4":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 121
    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/uwb/timesync/IEventCallback$Stub;->onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V

    .line 122
    goto :goto_47

    .line 105
    .end local v4    # "_arg0":[B
    .end local v5    # "_arg1":Landroid/uwb/timesync/BleTimestamp;
    .end local v6    # "_arg2":I
    .end local v7    # "_arg3":I
    .end local v8    # "_arg4":I
    :pswitch_3f
    invoke-virtual {p0}, Landroid/uwb/timesync/IEventCallback$Stub;->onRegisterFailure()V

    .line 106
    goto :goto_47

    .line 100
    :pswitch_43
    invoke-virtual {p0}, Landroid/uwb/timesync/IEventCallback$Stub;->onRegisterSuccess()V

    .line 101
    nop

    .line 129
    :goto_47
    return v1

    :pswitch_data_48
    .packed-switch 0x2
        :pswitch_43
        :pswitch_3f
        :pswitch_1e
    .end packed-switch
.end method
