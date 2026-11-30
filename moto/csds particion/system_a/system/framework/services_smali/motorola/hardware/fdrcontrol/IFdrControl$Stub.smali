.class public abstract Lmotorola/hardware/fdrcontrol/IFdrControl$Stub;
.super Landroid/os/Binder;
.source "IFdrControl.java"

# interfaces
.implements Lmotorola/hardware/fdrcontrol/IFdrControl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/hardware/fdrcontrol/IFdrControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmotorola/hardware/fdrcontrol/IFdrControl$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_getShipDirtyFlag:I = 0x1

.field static final TRANSACTION_isFdrProtectionEnabled:I = 0x2

.field static final TRANSACTION_isFotaProtectionEnabled:I = 0x3

.field static final TRANSACTION_isPowerOffEnabled:I = 0x4

.field static final TRANSACTION_isZeroTouchEnabled:I = 0x5

.field static final TRANSACTION_setFdrProtection:I = 0x6

.field static final TRANSACTION_setFotaProtection:I = 0x7

.field static final TRANSACTION_setPowerOff:I = 0x8

.field static final TRANSACTION_setShipDirtyFlag:I = 0x9

.field static final TRANSACTION_setZeroTouch:I = 0xa


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 79
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 80
    sget-object v0, Lmotorola/hardware/fdrcontrol/IFdrControl;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lmotorola/hardware/fdrcontrol/IFdrControl;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 88
    if-nez p0, :cond_4

    .line 89
    const/4 v0, 0x0

    return-object v0

    .line 91
    :cond_4
    sget-object v0, Lmotorola/hardware/fdrcontrol/IFdrControl;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 92
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lmotorola/hardware/fdrcontrol/IFdrControl;

    if-eqz v1, :cond_14

    .line 93
    move-object v1, v0

    check-cast v1, Lmotorola/hardware/fdrcontrol/IFdrControl;

    return-object v1

    .line 95
    :cond_14
    new-instance v1, Lmotorola/hardware/fdrcontrol/IFdrControl$Stub$Proxy;

    invoke-direct {v1, p0}, Lmotorola/hardware/fdrcontrol/IFdrControl$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 99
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

    .line 103
    sget-object v0, Lmotorola/hardware/fdrcontrol/IFdrControl;->DESCRIPTOR:Ljava/lang/String;

    .line 104
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 105
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 107
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 108
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 109
    return v2

    .line 111
    :cond_16
    if-ne p1, v1, :cond_23

    .line 112
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 113
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 114
    return v2

    .line 116
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 119
    return v2

    .line 121
    :cond_33
    packed-switch p1, :pswitch_data_ce

    .line 210
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 201
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 202
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 203
    invoke-interface {p0, v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setZeroTouch(Z)I

    move-result v3

    .line 204
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 205
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 206
    goto/16 :goto_cd

    .line 191
    .end local v1    # "_arg0":Z
    .end local v3    # "_result":I
    :pswitch_4e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 192
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 193
    invoke-interface {p0, v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setShipDirtyFlag(Z)I

    move-result v3

    .line 194
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 195
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    goto :goto_cd

    .line 181
    .end local v1    # "_arg0":Z
    .end local v3    # "_result":I
    :pswitch_60
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 182
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 183
    invoke-interface {p0, v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setPowerOff(Z)I

    move-result v3

    .line 184
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 185
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 186
    goto :goto_cd

    .line 171
    .end local v1    # "_arg0":Z
    .end local v3    # "_result":I
    :pswitch_72
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 172
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 173
    invoke-interface {p0, v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setFotaProtection(Z)I

    move-result v3

    .line 174
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 175
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 176
    goto :goto_cd

    .line 161
    .end local v1    # "_arg0":Z
    .end local v3    # "_result":I
    :pswitch_84
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 162
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 163
    invoke-interface {p0, v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setFdrProtection(Z)I

    move-result v3

    .line 164
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 165
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 166
    goto :goto_cd

    .line 153
    .end local v1    # "_arg0":Z
    .end local v3    # "_result":I
    :pswitch_96
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isZeroTouchEnabled()I

    move-result v1

    .line 154
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 155
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    goto :goto_cd

    .line 146
    .end local v1    # "_result":I
    :pswitch_a1
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isPowerOffEnabled()I

    move-result v1

    .line 147
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 148
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 149
    goto :goto_cd

    .line 139
    .end local v1    # "_result":I
    :pswitch_ac
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isFotaProtectionEnabled()I

    move-result v1

    .line 140
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    goto :goto_cd

    .line 132
    .end local v1    # "_result":I
    :pswitch_b7
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isFdrProtectionEnabled()I

    move-result v1

    .line 133
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    goto :goto_cd

    .line 125
    .end local v1    # "_result":I
    :pswitch_c2
    invoke-interface {p0}, Lmotorola/hardware/fdrcontrol/IFdrControl;->getShipDirtyFlag()I

    move-result v1

    .line 126
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    nop

    .line 213
    .end local v1    # "_result":I
    :goto_cd
    return v2

    :pswitch_data_ce
    .packed-switch 0x1
        :pswitch_c2
        :pswitch_b7
        :pswitch_ac
        :pswitch_a1
        :pswitch_96
        :pswitch_84
        :pswitch_72
        :pswitch_60
        :pswitch_4e
        :pswitch_3b
    .end packed-switch
.end method
