.class public abstract Landroid/hardware/boot/IBootControl$Stub;
.super Landroid/os/Binder;
.source "IBootControl.java"

# interfaces
.implements Landroid/hardware/boot/IBootControl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/boot/IBootControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/boot/IBootControl$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_getActiveBootSlot:I = 0x1

.field static final TRANSACTION_getCurrentSlot:I = 0x2

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_getNumberSlots:I = 0x3

.field static final TRANSACTION_getSnapshotMergeStatus:I = 0x4

.field static final TRANSACTION_getSuffix:I = 0x5

.field static final TRANSACTION_isSlotBootable:I = 0x6

.field static final TRANSACTION_isSlotMarkedSuccessful:I = 0x7

.field static final TRANSACTION_markBootSuccessful:I = 0x8

.field static final TRANSACTION_setActiveBootSlot:I = 0x9

.field static final TRANSACTION_setSlotAsUnbootable:I = 0xa

.field static final TRANSACTION_setSnapshotMergeStatus:I = 0xb


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 79
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 80
    sget-object v0, Landroid/hardware/boot/IBootControl;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/hardware/boot/IBootControl;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 88
    if-nez p0, :cond_4

    .line 89
    const/4 v0, 0x0

    return-object v0

    .line 91
    :cond_4
    sget-object v0, Landroid/hardware/boot/IBootControl;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 92
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/boot/IBootControl;

    if-eqz v1, :cond_14

    .line 93
    move-object v1, v0

    check-cast v1, Landroid/hardware/boot/IBootControl;

    return-object v1

    .line 95
    :cond_14
    new-instance v1, Landroid/hardware/boot/IBootControl$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/boot/IBootControl$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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
    sget-object v0, Landroid/hardware/boot/IBootControl;->DESCRIPTOR:Ljava/lang/String;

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
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getInterfaceVersion()I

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
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 119
    return v2

    .line 121
    :cond_33
    packed-switch p1, :pswitch_data_d2

    .line 216
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 208
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 209
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 210
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->setSnapshotMergeStatus(I)V

    .line 211
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 212
    goto/16 :goto_d0

    .line 199
    .end local v1    # "_arg0":I
    :pswitch_4a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 200
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 201
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->setSlotAsUnbootable(I)V

    .line 202
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 203
    goto/16 :goto_d0

    .line 190
    .end local v1    # "_arg0":I
    :pswitch_59
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 191
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->setActiveBootSlot(I)V

    .line 193
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 194
    goto :goto_d0

    .line 183
    .end local v1    # "_arg0":I
    :pswitch_67
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->markBootSuccessful()V

    .line 184
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 185
    goto :goto_d0

    .line 174
    :pswitch_6e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 175
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 176
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->isSlotMarkedSuccessful(I)Z

    move-result v3

    .line 177
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 178
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 179
    goto :goto_d0

    .line 164
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 165
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 166
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->isSlotBootable(I)Z

    move-result v3

    .line 167
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 168
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 169
    goto :goto_d0

    .line 154
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_92
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 155
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 156
    invoke-interface {p0, v1}, Landroid/hardware/boot/IBootControl;->getSuffix(I)Ljava/lang/String;

    move-result-object v3

    .line 157
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 158
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 159
    goto :goto_d0

    .line 146
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_a4
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getSnapshotMergeStatus()I

    move-result v1

    .line 147
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 148
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 149
    goto :goto_d0

    .line 139
    .end local v1    # "_result":I
    :pswitch_af
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getNumberSlots()I

    move-result v1

    .line 140
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    goto :goto_d0

    .line 132
    .end local v1    # "_result":I
    :pswitch_ba
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getCurrentSlot()I

    move-result v1

    .line 133
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    goto :goto_d0

    .line 125
    .end local v1    # "_result":I
    :pswitch_c5
    invoke-interface {p0}, Landroid/hardware/boot/IBootControl;->getActiveBootSlot()I

    move-result v1

    .line 126
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    nop

    .line 219
    .end local v1    # "_result":I
    :goto_d0
    return v2

    nop

    :pswitch_data_d2
    .packed-switch 0x1
        :pswitch_c5
        :pswitch_ba
        :pswitch_af
        :pswitch_a4
        :pswitch_92
        :pswitch_80
        :pswitch_6e
        :pswitch_67
        :pswitch_59
        :pswitch_4a
        :pswitch_3b
    .end packed-switch
.end method
