.class public abstract Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;
.super Landroid/os/Binder;
.source "IImsDataChannelCallback.java"

# interfaces
.implements Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onApplicationDataChannelResponse:I = 0x2

.field static final TRANSACTION_onBootstrapDataChannelResponse:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 31
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannelCallback"

    invoke-virtual {p0, p0, v0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 39
    if-nez p0, :cond_4

    .line 40
    const/4 v0, 0x0

    return-object v0

    .line 42
    :cond_4
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannelCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 43
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;

    if-eqz v1, :cond_14

    .line 44
    move-object v1, v0

    check-cast v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;

    return-object v1

    .line 46
    :cond_14
    new-instance v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 50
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

    .line 54
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannelCallback"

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
    packed-switch p1, :pswitch_data_44

    .line 84
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 76
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;

    move-result-object v2

    .line 77
    .local v2, "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 78
    invoke-virtual {p0, v2}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;->onApplicationDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V

    .line 79
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 80
    goto :goto_42

    .line 67
    .end local v2    # "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    :pswitch_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;

    move-result-object v2

    .line 68
    .restart local v2    # "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 69
    invoke-virtual {p0, v2}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;->onBootstrapDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V

    .line 70
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 71
    nop

    .line 87
    .end local v2    # "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    :goto_42
    return v1

    nop

    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_30
        :pswitch_1e
    .end packed-switch
.end method
