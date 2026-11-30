.class public abstract Lcom/android/rkpdapp/IRegistration$Stub;
.super Landroid/os/Binder;
.source "IRegistration.java"

# interfaces
.implements Lcom/android/rkpdapp/IRegistration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IRegistration$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_cancelGetKey:I = 0x2

.field static final TRANSACTION_getKey:I = 0x1

.field static final TRANSACTION_storeUpgradedKeyAsync:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 93
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 94
    const-string v0, "com.android.rkpdapp.IRegistration"

    invoke-virtual {p0, p0, v0}, Lcom/android/rkpdapp/IRegistration$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 95
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IRegistration;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 102
    if-nez p0, :cond_4

    .line 103
    const/4 v0, 0x0

    return-object v0

    .line 105
    :cond_4
    const-string v0, "com.android.rkpdapp.IRegistration"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 106
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/rkpdapp/IRegistration;

    if-eqz v1, :cond_14

    .line 107
    move-object v1, v0

    check-cast v1, Lcom/android/rkpdapp/IRegistration;

    return-object v1

    .line 109
    :cond_14
    new-instance v1, Lcom/android/rkpdapp/IRegistration$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/rkpdapp/IRegistration$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 113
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

    .line 117
    const-string v0, "com.android.rkpdapp.IRegistration"

    .line 118
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 119
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 121
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 122
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 123
    return v1

    .line 125
    :cond_16
    packed-switch p1, :pswitch_data_58

    .line 159
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 148
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 150
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 152
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/android/rkpdapp/IStoreUpgradedKeyCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IStoreUpgradedKeyCallback;

    move-result-object v4

    .line 153
    .local v4, "_arg2":Lcom/android/rkpdapp/IStoreUpgradedKeyCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 154
    invoke-virtual {p0, v2, v3, v4}, Lcom/android/rkpdapp/IRegistration$Stub;->storeUpgradedKeyAsync([B[BLcom/android/rkpdapp/IStoreUpgradedKeyCallback;)V

    .line 155
    goto :goto_57

    .line 140
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":[B
    .end local v4    # "_arg2":Lcom/android/rkpdapp/IStoreUpgradedKeyCallback;
    :pswitch_35
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetKeyCallback;

    move-result-object v2

    .line 141
    .local v2, "_arg0":Lcom/android/rkpdapp/IGetKeyCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 142
    invoke-virtual {p0, v2}, Lcom/android/rkpdapp/IRegistration$Stub;->cancelGetKey(Lcom/android/rkpdapp/IGetKeyCallback;)V

    .line 143
    goto :goto_57

    .line 130
    .end local v2    # "_arg0":Lcom/android/rkpdapp/IGetKeyCallback;
    :pswitch_44
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 132
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/android/rkpdapp/IGetKeyCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IGetKeyCallback;

    move-result-object v3

    .line 133
    .local v3, "_arg1":Lcom/android/rkpdapp/IGetKeyCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 134
    invoke-virtual {p0, v2, v3}, Lcom/android/rkpdapp/IRegistration$Stub;->getKey(ILcom/android/rkpdapp/IGetKeyCallback;)V

    .line 135
    nop

    .line 162
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Lcom/android/rkpdapp/IGetKeyCallback;
    :goto_57
    return v1

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_44
        :pswitch_35
        :pswitch_1e
    .end packed-switch
.end method
