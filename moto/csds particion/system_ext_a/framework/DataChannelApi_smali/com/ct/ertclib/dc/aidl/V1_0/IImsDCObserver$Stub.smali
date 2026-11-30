.class public abstract Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;
.super Landroid/os/Binder;
.source "IImsDCObserver.java"

# interfaces
.implements Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onDataChannelStateChange:I = 0x1

.field static final TRANSACTION_onMessage:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 31
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDCObserver"

    invoke-virtual {p0, p0, v0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 39
    if-nez p0, :cond_4

    .line 40
    const/4 v0, 0x0

    return-object v0

    .line 42
    :cond_4
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDCObserver"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 43
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;

    if-eqz v1, :cond_14

    .line 44
    move-object v1, v0

    check-cast v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;

    return-object v1

    .line 46
    :cond_14
    new-instance v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 50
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

    .line 54
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDCObserver"

    .line 55
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 56
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 58
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 59
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    return v1

    .line 62
    :cond_16
    packed-switch p1, :pswitch_data_4c

    .line 90
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 80
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 82
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 83
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 84
    invoke-virtual {p0, v2, v3}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;->onMessage([BI)V

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 86
    goto :goto_4a

    .line 67
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":I
    :pswitch_30
    sget-object v2, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 69
    .local v2, "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 71
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 72
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 73
    invoke-virtual {p0, v2, v3, v4}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;->onDataChannelStateChange(Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;ILjava/lang/String;)V

    .line 74
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 75
    nop

    .line 93
    .end local v2    # "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    :goto_4a
    return v1

    nop

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_30
        :pswitch_1e
    .end packed-switch
.end method
