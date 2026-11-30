.class public abstract Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;
.super Landroid/os/Binder;
.source "IMtkCapCtrl.java"

# interfaces
.implements Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_abortCertificate:I = 0x4

.field static final TRANSACTION_enableCapabaility:I = 0x3

.field static final TRANSACTION_routeAuthMessage:I = 0x2

.field static final TRANSACTION_routeCertificate:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 40
    const-string v0, "com.mediatek.capctrl.aidl.IMtkCapCtrl"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 41
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 48
    if-nez p0, :cond_4

    .line 49
    const/4 v0, 0x0

    return-object v0

    .line 51
    :cond_4
    const-string v0, "com.mediatek.capctrl.aidl.IMtkCapCtrl"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 52
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;

    if-eqz v1, :cond_14

    .line 53
    move-object v1, v0

    check-cast v1, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;

    return-object v1

    .line 55
    :cond_14
    new-instance v1, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 59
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

    .line 63
    const-string v0, "com.mediatek.capctrl.aidl.IMtkCapCtrl"

    .line 64
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 65
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 68
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 69
    return v1

    .line 71
    :cond_16
    packed-switch p1, :pswitch_data_68

    .line 116
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 109
    :pswitch_1e
    invoke-virtual {p0}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;->abortCertificate()I

    move-result v2

    .line 110
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 111
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    goto :goto_67

    .line 98
    .end local v2    # "_result":I
    :pswitch_29
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 100
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 101
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {p0, v2, v3}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;->enableCapabaility(Ljava/lang/String;I)I

    move-result v4

    .line 103
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    goto :goto_67

    .line 88
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :pswitch_3f
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 89
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 90
    invoke-virtual {p0, v2}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;->routeAuthMessage([B)Lcom/mediatek/capctrl/aidl/AuthResponse;

    move-result-object v3

    .line 91
    .local v3, "_result":Lcom/mediatek/capctrl/aidl/AuthResponse;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 92
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 93
    goto :goto_67

    .line 76
    .end local v2    # "_arg0":[B
    .end local v3    # "_result":Lcom/mediatek/capctrl/aidl/AuthResponse;
    :pswitch_51
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 78
    .restart local v2    # "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 79
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 80
    invoke-virtual {p0, v2, v3}, Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;->routeCertificate([B[B)Lcom/mediatek/capctrl/aidl/CertResponse;

    move-result-object v4

    .line 81
    .local v4, "_result":Lcom/mediatek/capctrl/aidl/CertResponse;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 82
    invoke-virtual {p3, v4, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 83
    nop

    .line 119
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":[B
    .end local v4    # "_result":Lcom/mediatek/capctrl/aidl/CertResponse;
    :goto_67
    return v1

    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_51
        :pswitch_3f
        :pswitch_29
        :pswitch_1e
    .end packed-switch
.end method
