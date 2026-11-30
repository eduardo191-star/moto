.class public abstract Lcom/android/rkpdapp/IRemoteProvisioning$Stub;
.super Landroid/os/Binder;
.source "IRemoteProvisioning.java"

# interfaces
.implements Lcom/android/rkpdapp/IRemoteProvisioning;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IRemoteProvisioning;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IRemoteProvisioning$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_cancelGetRegistration:I = 0x2

.field static final TRANSACTION_getRegistration:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 73
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 74
    const-string v0, "com.android.rkpdapp.IRemoteProvisioning"

    invoke-virtual {p0, p0, v0}, Lcom/android/rkpdapp/IRemoteProvisioning$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IRemoteProvisioning;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 82
    if-nez p0, :cond_4

    .line 83
    const/4 v0, 0x0

    return-object v0

    .line 85
    :cond_4
    const-string v0, "com.android.rkpdapp.IRemoteProvisioning"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 86
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/rkpdapp/IRemoteProvisioning;

    if-eqz v1, :cond_14

    .line 87
    move-object v1, v0

    check-cast v1, Lcom/android/rkpdapp/IRemoteProvisioning;

    return-object v1

    .line 89
    :cond_14
    new-instance v1, Lcom/android/rkpdapp/IRemoteProvisioning$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/rkpdapp/IRemoteProvisioning$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 93
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 97
    const-string v0, "com.android.rkpdapp.IRemoteProvisioning"

    .line 98
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 99
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 101
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 102
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 103
    return v1

    .line 105
    :cond_16
    packed-switch p1, :pswitch_data_46

    .line 129
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 122
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetRegistrationCallback;

    move-result-object v2

    .line 123
    .local v2, "_arg0":Lcom/android/rkpdapp/IGetRegistrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 124
    invoke-virtual {p0, v2}, Lcom/android/rkpdapp/IRemoteProvisioning$Stub;->cancelGetRegistration(Lcom/android/rkpdapp/IGetRegistrationCallback;)V

    .line 125
    goto :goto_44

    .line 110
    .end local v2    # "_arg0":Lcom/android/rkpdapp/IGetRegistrationCallback;
    :pswitch_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 112
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 114
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetRegistrationCallback;

    move-result-object v4

    .line 115
    .local v4, "_arg2":Lcom/android/rkpdapp/IGetRegistrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 116
    invoke-virtual {p0, v2, v3, v4}, Lcom/android/rkpdapp/IRemoteProvisioning$Stub;->getRegistration(ILjava/lang/String;Lcom/android/rkpdapp/IGetRegistrationCallback;)V

    .line 117
    nop

    .line 132
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Lcom/android/rkpdapp/IGetRegistrationCallback;
    :goto_44
    return v1

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
