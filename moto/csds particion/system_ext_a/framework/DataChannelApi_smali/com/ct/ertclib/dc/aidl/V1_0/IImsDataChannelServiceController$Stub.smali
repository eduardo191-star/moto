.class public abstract Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub;
.super Landroid/os/Binder;
.source "IImsDataChannelServiceController.java"

# interfaces
.implements Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_createImsDataChannel:I = 0x1

.field static final TRANSACTION_deleteImsDataChannel:I = 0x2

.field static final TRANSACTION_setImsDataChannelCallback:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 32
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannelServiceController"

    invoke-virtual {p0, p0, v0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 40
    if-nez p0, :cond_4

    .line 41
    const/4 v0, 0x0

    return-object v0

    .line 43
    :cond_4
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannelServiceController"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 44
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;

    if-eqz v1, :cond_14

    .line 45
    move-object v1, v0

    check-cast v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;

    return-object v1

    .line 47
    :cond_14
    new-instance v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 51
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 55
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannelServiceController"

    .line 56
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 57
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 59
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 60
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    return v1

    .line 63
    :cond_16
    packed-switch p1, :pswitch_data_6a

    .line 108
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 96
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;

    move-result-object v2

    .line 98
    .local v2, "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 100
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 101
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {p0, v2, v3, v4}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub;->setImsDataChannelCallback(Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;ILjava/lang/String;)V

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    goto :goto_68

    .line 83
    .end local v2    # "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_38
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    .line 85
    .local v2, "_arg0":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 87
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 88
    .restart local v4    # "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 89
    invoke-virtual {p0, v2, v3, v4}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub;->deleteImsDataChannel([Ljava/lang/String;ILjava/lang/String;)V

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    goto :goto_68

    .line 68
    .end local v2    # "_arg0":[Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_4e
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    .line 70
    .restart local v2    # "_arg0":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 72
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 74
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 75
    .local v5, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 76
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Stub;->createImsDataChannel([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 78
    nop

    .line 111
    .end local v2    # "_arg0":[Ljava/lang/String;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":Ljava/lang/String;
    :goto_68
    return v1

    nop

    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_4e
        :pswitch_38
        :pswitch_1e
    .end packed-switch
.end method
