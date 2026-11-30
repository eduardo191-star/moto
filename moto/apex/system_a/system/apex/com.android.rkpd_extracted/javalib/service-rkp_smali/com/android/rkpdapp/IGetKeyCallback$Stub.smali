.class public abstract Lcom/android/rkpdapp/IGetKeyCallback$Stub;
.super Landroid/os/Binder;
.source "IGetKeyCallback.java"

# interfaces
.implements Lcom/android/rkpdapp/IGetKeyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IGetKeyCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IGetKeyCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onCancel:I = 0x3

.field static final TRANSACTION_onError:I = 0x4

.field static final TRANSACTION_onProvisioningNeeded:I = 0x2

.field static final TRANSACTION_onSuccess:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 58
    const-string v0, "com.android.rkpdapp.IGetKeyCallback"

    invoke-virtual {p0, p0, v0}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetKeyCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 66
    if-nez p0, :cond_4

    .line 67
    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_4
    const-string v0, "com.android.rkpdapp.IGetKeyCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 70
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/rkpdapp/IGetKeyCallback;

    if-eqz v1, :cond_14

    .line 71
    move-object v1, v0

    check-cast v1, Lcom/android/rkpdapp/IGetKeyCallback;

    return-object v1

    .line 73
    :cond_14
    new-instance v1, Lcom/android/rkpdapp/IGetKeyCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/rkpdapp/IGetKeyCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 77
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

    .line 81
    const-string v0, "com.android.rkpdapp.IGetKeyCallback"

    .line 82
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 83
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 85
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 86
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 87
    return v1

    .line 89
    :cond_16
    packed-switch p1, :pswitch_data_46

    .line 121
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 112
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v2

    .line 114
    .local v2, "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 115
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 116
    invoke-virtual {p0, v2, v3}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->onError(BLjava/lang/String;)V

    .line 117
    goto :goto_44

    .line 106
    .end local v2    # "_arg0":B
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_2d
    invoke-virtual {p0}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->onCancel()V

    .line 107
    goto :goto_44

    .line 101
    :pswitch_31
    invoke-virtual {p0}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->onProvisioningNeeded()V

    .line 102
    goto :goto_44

    .line 94
    :pswitch_35
    sget-object v2, Lcom/android/rkpdapp/RemotelyProvisionedKey;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/rkpdapp/RemotelyProvisionedKey;

    .line 95
    .local v2, "_arg0":Lcom/android/rkpdapp/RemotelyProvisionedKey;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 96
    invoke-virtual {p0, v2}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->onSuccess(Lcom/android/rkpdapp/RemotelyProvisionedKey;)V

    .line 97
    nop

    .line 124
    .end local v2    # "_arg0":Lcom/android/rkpdapp/RemotelyProvisionedKey;
    :goto_44
    return v1

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_35
        :pswitch_31
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
