.class public abstract Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExMessagingIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_enterSCBMInd:I = 0x6

.field static final blacklist TRANSACTION_esnMeidChangeInd:I = 0x1

.field static final blacklist TRANSACTION_exitSCBMInd:I = 0x5

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_meSmsStorageFullInd:I = 0x2

.field static final blacklist TRANSACTION_smsInfoExtInd:I = 0x3

.field static final blacklist TRANSACTION_smsReadyInd:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 56
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 57
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->markVintfStability()V

    .line 58
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 66
    if-nez p0, :cond_4

    .line 67
    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 70
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;

    if-eqz v1, :cond_14

    .line 71
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;

    return-object v1

    .line 73
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 77
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 82
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 83
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 85
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 86
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 87
    return v2

    .line 89
    :cond_16
    if-ne p1, v1, :cond_23

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    return v2

    .line 94
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 95
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 97
    return v2

    .line 99
    :cond_33
    packed-switch p1, :pswitch_data_86

    .line 155
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 148
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 149
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 150
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->enterSCBMInd(I)V

    .line 151
    goto :goto_85

    .line 140
    .end local v1    # "_arg0":I
    :pswitch_46
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 141
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 142
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->exitSCBMInd(I)V

    .line 143
    goto :goto_85

    .line 132
    .end local v1    # "_arg0":I
    :pswitch_51
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 133
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 134
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->smsReadyInd(I)V

    .line 135
    goto :goto_85

    .line 122
    .end local v1    # "_arg0":I
    :pswitch_5c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 124
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 125
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 126
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->smsInfoExtInd(ILjava/lang/String;)V

    .line 127
    goto :goto_85

    .line 114
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_6b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 115
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 116
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->meSmsStorageFullInd(I)V

    .line 117
    goto :goto_85

    .line 104
    .end local v1    # "_arg0":I
    :pswitch_76
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 106
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 107
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 108
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->esnMeidChangeInd(ILjava/lang/String;)V

    .line 109
    nop

    .line 158
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :goto_85
    return v2

    :pswitch_data_86
    .packed-switch 0x1
        :pswitch_76
        :pswitch_6b
        :pswitch_5c
        :pswitch_51
        :pswitch_46
        :pswitch_3b
    .end packed-switch
.end method
