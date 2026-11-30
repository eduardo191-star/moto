.class public abstract Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;
.super Landroid/os/Binder;
.source "IFacSvcCb.java"

# interfaces
.implements Lvendor/cnce/hardware/facsvc2/IFacSvcCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_fp_notify:I = 0x1

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_get_value:I = 0x2

.field static final TRANSACTION_get_value_string:I = 0x3

.field static final TRANSACTION_send_event:I = 0x4

.field static final TRANSACTION_set_value:I = 0x5

.field static final TRANSACTION_set_value_string:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->markVintfStability()V

    .line 62
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 63
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 70
    if-nez p0, :cond_4

    .line 71
    const/4 v0, 0x0

    return-object v0

    .line 73
    :cond_4
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 74
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/cnce/hardware/facsvc2/IFacSvcCb;

    if-eqz v1, :cond_14

    .line 75
    move-object v1, v0

    check-cast v1, Lvendor/cnce/hardware/facsvc2/IFacSvcCb;

    return-object v1

    .line 77
    :cond_14
    new-instance v1, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 81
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

    .line 85
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 86
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 87
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 89
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 90
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 91
    return v2

    .line 93
    :cond_16
    if-ne p1, v1, :cond_23

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    return v2

    .line 98
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 99
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 101
    return v2

    .line 103
    :cond_33
    packed-switch p1, :pswitch_data_9e

    .line 166
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 156
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 158
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 159
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 160
    invoke-virtual {p0, v1, v3}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->set_value_string(ILjava/lang/String;)V

    .line 161
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 162
    goto :goto_9c

    .line 145
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_4d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 147
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 148
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 149
    invoke-virtual {p0, v1, v3}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->set_value(I[B)V

    .line 150
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 151
    goto :goto_9c

    .line 136
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[B
    :pswitch_5f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 137
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 138
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->send_event(I)V

    .line 139
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 140
    goto :goto_9c

    .line 126
    .end local v1    # "_arg0":I
    :pswitch_6d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 127
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 128
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->get_value_string(I)Ljava/lang/String;

    move-result-object v3

    .line 129
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    goto :goto_9c

    .line 116
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_7f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 117
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 118
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->get_value(I)[B

    move-result-object v3

    .line 119
    .local v3, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 121
    goto :goto_9c

    .line 108
    .end local v1    # "_arg0":I
    .end local v3    # "_result":[B
    :pswitch_91
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 109
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 110
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->fp_notify(I)V

    .line 111
    nop

    .line 169
    .end local v1    # "_arg0":I
    :goto_9c
    return v2

    nop

    :pswitch_data_9e
    .packed-switch 0x1
        :pswitch_91
        :pswitch_7f
        :pswitch_6d
        :pswitch_5f
        :pswitch_4d
        :pswitch_3b
    .end packed-switch
.end method
