.class public abstract Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;
.super Landroid/os/Binder;
.source "ISmartRatSwitchRadioIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_codecActiveInd:I = 0x1

.field static final blacklist TRANSACTION_codecEmptyInd:I = 0x2

.field static final blacklist TRANSACTION_codecFpsInd:I = 0x3

.field static final blacklist TRANSACTION_codecResolutionInd:I = 0x4

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_smartRatSwitchInd:I = 0x5


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 53
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 54
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->markVintfStability()V

    .line 55
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 56
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 63
    if-nez p0, :cond_4

    .line 64
    const/4 v0, 0x0

    return-object v0

    .line 66
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 67
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;

    if-eqz v1, :cond_14

    .line 68
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;

    return-object v1

    .line 70
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 74
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 78
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 79
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 80
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 83
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    return v2

    .line 86
    :cond_16
    if-ne p1, v1, :cond_23

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    return v2

    .line 91
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 92
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 93
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    return v2

    .line 96
    :cond_33
    packed-switch p1, :pswitch_data_9c

    .line 160
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 151
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 153
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 154
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 155
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->smartRatSwitchInd(II)V

    .line 156
    goto :goto_9a

    .line 137
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_4a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 139
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 141
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 143
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 144
    .local v5, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 145
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->codecResolutionInd(IIII)V

    .line 146
    goto :goto_9a

    .line 125
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":I
    :pswitch_61
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 127
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 129
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 130
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 131
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->codecFpsInd(III)V

    .line 132
    goto :goto_9a

    .line 113
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 115
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 117
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 118
    .local v4, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 119
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->codecEmptyInd(IIZ)V

    .line 120
    goto :goto_9a

    .line 101
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Z
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 103
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 105
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 106
    .restart local v4    # "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 107
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->codecActiveInd(IIZ)V

    .line 108
    nop

    .line 163
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Z
    :goto_9a
    return v2

    nop

    :pswitch_data_9c
    .packed-switch 0x1
        :pswitch_87
        :pswitch_74
        :pswitch_61
        :pswitch_4a
        :pswitch_3b
    .end packed-switch
.end method
