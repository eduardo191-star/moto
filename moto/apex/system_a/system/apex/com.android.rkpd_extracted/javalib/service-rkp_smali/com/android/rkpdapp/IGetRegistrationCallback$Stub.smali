.class public abstract Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;
.super Landroid/os/Binder;
.source "IGetRegistrationCallback.java"

# interfaces
.implements Lcom/android/rkpdapp/IGetRegistrationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IGetRegistrationCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IGetRegistrationCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onCancel:I = 0x2

.field static final TRANSACTION_onError:I = 0x3

.field static final TRANSACTION_onSuccess:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 53
    const-string v0, "com.android.rkpdapp.IGetRegistrationCallback"

    invoke-virtual {p0, p0, v0}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 54
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetRegistrationCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 61
    if-nez p0, :cond_4

    .line 62
    const/4 v0, 0x0

    return-object v0

    .line 64
    :cond_4
    const-string v0, "com.android.rkpdapp.IGetRegistrationCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 65
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/rkpdapp/IGetRegistrationCallback;

    if-eqz v1, :cond_14

    .line 66
    move-object v1, v0

    check-cast v1, Lcom/android/rkpdapp/IGetRegistrationCallback;

    return-object v1

    .line 68
    :cond_14
    new-instance v1, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 72
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 76
    const-string v0, "com.android.rkpdapp.IGetRegistrationCallback"

    .line 77
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 78
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 80
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 81
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 82
    return v1

    .line 84
    :cond_16
    packed-switch p1, :pswitch_data_3e

    .line 109
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 102
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 103
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 104
    invoke-virtual {p0, v2}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->onError(Ljava/lang/String;)V

    .line 105
    goto :goto_3c

    .line 96
    .end local v2    # "_arg0":Ljava/lang/String;
    :pswitch_29
    invoke-virtual {p0}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->onCancel()V

    .line 97
    goto :goto_3c

    .line 89
    :pswitch_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/rkpdapp/IRegistration$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IRegistration;

    move-result-object v2

    .line 90
    .local v2, "_arg0":Lcom/android/rkpdapp/IRegistration;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 91
    invoke-virtual {p0, v2}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->onSuccess(Lcom/android/rkpdapp/IRegistration;)V

    .line 92
    nop

    .line 112
    .end local v2    # "_arg0":Lcom/android/rkpdapp/IRegistration;
    :goto_3c
    return v1

    nop

    :pswitch_data_3e
    .packed-switch 0x1
        :pswitch_2d
        :pswitch_29
        :pswitch_1e
    .end packed-switch
.end method
