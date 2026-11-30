.class public abstract Lvendor/mediatek/hardware/omadm/IOmadm$Stub;
.super Landroid/os/Binder;
.source "IOmadm.java"

# interfaces
.implements Lvendor/mediatek/hardware/omadm/IOmadm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/omadm/IOmadm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/omadm/IOmadm$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_SmsCancelSysUpdate:I = 0x1

.field static final TRANSACTION_WapPushSysUpdate:I = 0x2

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_omadmControllerDispachAdminNetStatus:I = 0x3

.field static final TRANSACTION_omadmNetManagerReply:I = 0x4

.field static final TRANSACTION_setResponseFunctions:I = 0x5

.field static final TRANSACTION_writeBytes:I = 0x6

.field static final TRANSACTION_writeEvent:I = 0x7

.field static final TRANSACTION_writeInt:I = 0x8


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 62
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 63
    invoke-virtual {p0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->markVintfStability()V

    .line 64
    sget-object v0, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/omadm/IOmadm;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 72
    if-nez p0, :cond_4

    .line 73
    const/4 v0, 0x0

    return-object v0

    .line 75
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 76
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/omadm/IOmadm;

    if-eqz v1, :cond_14

    .line 77
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/omadm/IOmadm;

    return-object v1

    .line 79
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/omadm/IOmadm$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 83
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

    .line 87
    sget-object v0, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 88
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 89
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 92
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 93
    return v2

    .line 95
    :cond_16
    if-ne p1, v1, :cond_23

    .line 96
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 97
    invoke-virtual {p0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    return v2

    .line 100
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 101
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    invoke-virtual {p0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 103
    return v2

    .line 105
    :cond_33
    packed-switch p1, :pswitch_data_b0

    .line 184
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 177
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 178
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 179
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->writeInt(I)V

    .line 180
    goto :goto_ae

    .line 165
    .end local v1    # "_arg0":I
    :pswitch_46
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 167
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 169
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 170
    .local v4, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 171
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->writeEvent(II[B)V

    .line 172
    goto :goto_ae

    .line 157
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":[B
    :pswitch_59
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 158
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 159
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->writeBytes([B)V

    .line 160
    goto :goto_ae

    .line 148
    .end local v1    # "_arg0":[B
    :pswitch_64
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/omadm/IOmadmIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/omadm/IOmadmIndication;

    move-result-object v1

    .line 149
    .local v1, "_arg0":Lvendor/mediatek/hardware/omadm/IOmadmIndication;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 150
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->setResponseFunctions(Lvendor/mediatek/hardware/omadm/IOmadmIndication;)V

    .line 151
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 152
    goto :goto_ae

    .line 138
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/omadm/IOmadmIndication;
    :pswitch_76
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 140
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 141
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 142
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->omadmNetManagerReply(II)V

    .line 143
    goto :goto_ae

    .line 128
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_85
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 130
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 131
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 132
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->omadmControllerDispachAdminNetStatus(II)V

    .line 133
    goto :goto_ae

    .line 118
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_94
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 120
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 121
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 122
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->WapPushSysUpdate(ILjava/lang/String;)V

    .line 123
    goto :goto_ae

    .line 110
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_a3
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 111
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 112
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->SmsCancelSysUpdate(Ljava/lang/String;)V

    .line 113
    nop

    .line 187
    .end local v1    # "_arg0":Ljava/lang/String;
    :goto_ae
    return v2

    nop

    :pswitch_data_b0
    .packed-switch 0x1
        :pswitch_a3
        :pswitch_94
        :pswitch_85
        :pswitch_76
        :pswitch_64
        :pswitch_59
        :pswitch_46
        :pswitch_3b
    .end packed-switch
.end method
