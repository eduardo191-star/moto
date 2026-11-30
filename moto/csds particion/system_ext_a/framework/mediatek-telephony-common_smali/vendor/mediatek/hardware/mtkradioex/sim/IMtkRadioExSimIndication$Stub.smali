.class public abstract Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExSimIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_bipProactiveCommand:I = 0x1

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_iccidChanged:I = 0x2

.field static final blacklist TRANSACTION_onCardDetectedInd:I = 0x3

.field static final blacklist TRANSACTION_onImeiLock:I = 0x4

.field static final blacklist TRANSACTION_onImsiRefreshDone:I = 0x5

.field static final blacklist TRANSACTION_onRsuEvent:I = 0x6

.field static final blacklist TRANSACTION_onRsuSimLockEvent:I = 0x7

.field static final blacklist TRANSACTION_onSimHotSwapInd:I = 0x8

.field static final blacklist TRANSACTION_onSimPowerChangedInd:I = 0x9

.field static final blacklist TRANSACTION_onStkMenuReset:I = 0xa

.field static final blacklist TRANSACTION_onVirtualSimStatusChanged:I = 0xb

.field static final blacklist TRANSACTION_onVsimEventIndication:I = 0xc

.field static final blacklist TRANSACTION_phbReadyNotification:I = 0xd

.field static final blacklist TRANSACTION_simTypeInfoChangedInd:I = 0xf

.field static final blacklist TRANSACTION_smlSlotLockInfoChangedInd:I = 0xe


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 83
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 84
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->markVintfStability()V

    .line 85
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 86
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 93
    if-nez p0, :cond_4

    .line 94
    const/4 v0, 0x0

    return-object v0

    .line 96
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 97
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;

    if-eqz v1, :cond_14

    .line 98
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;

    return-object v1

    .line 100
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 104
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 108
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 109
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 110
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 113
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 114
    return v2

    .line 116
    :cond_16
    if-ne p1, v1, :cond_23

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 119
    return v2

    .line 121
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 122
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 124
    return v2

    .line 126
    :cond_33
    packed-switch p1, :pswitch_data_124

    .line 276
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 267
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 269
    .local v1, "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;

    .line 270
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 271
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->simTypeInfoChangedInd(ILvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;)V

    .line 272
    goto/16 :goto_123

    .line 257
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;
    :pswitch_4f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 259
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 260
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 261
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->smlSlotLockInfoChangedInd(I[I)V

    .line 262
    goto/16 :goto_123

    .line 247
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_5f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 249
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 250
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 251
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->phbReadyNotification(II)V

    .line 252
    goto/16 :goto_123

    .line 237
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_6f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 239
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;

    .line 240
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 241
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onVsimEventIndication(ILvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;)V

    .line 242
    goto/16 :goto_123

    .line 227
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;
    :pswitch_83
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 229
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 230
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 231
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onVirtualSimStatusChanged(II)V

    .line 232
    goto/16 :goto_123

    .line 219
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_93
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 220
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 221
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onStkMenuReset(I)V

    .line 222
    goto/16 :goto_123

    .line 209
    .end local v1    # "_arg0":I
    :pswitch_9f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 211
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 212
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 213
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onSimPowerChangedInd(I[I)V

    .line 214
    goto/16 :goto_123

    .line 197
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_af
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 199
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 201
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 202
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 203
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onSimHotSwapInd(IILjava/lang/String;)V

    .line 204
    goto :goto_123

    .line 187
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_c2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 189
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 190
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 191
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onRsuSimLockEvent(II)V

    .line 192
    goto :goto_123

    .line 175
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_d1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 177
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 179
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 180
    .restart local v4    # "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 181
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onRsuEvent(IILjava/lang/String;)V

    .line 182
    goto :goto_123

    .line 167
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_e4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 168
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 169
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onImsiRefreshDone(I)V

    .line 170
    goto :goto_123

    .line 159
    .end local v1    # "_arg0":I
    :pswitch_ef
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 160
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 161
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onImeiLock(I)V

    .line 162
    goto :goto_123

    .line 151
    .end local v1    # "_arg0":I
    :pswitch_fa
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 152
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 153
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->onCardDetectedInd(I)V

    .line 154
    goto :goto_123

    .line 141
    .end local v1    # "_arg0":I
    :pswitch_105
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 143
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 144
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 145
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->iccidChanged(ILjava/lang/String;)V

    .line 146
    goto :goto_123

    .line 131
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_114
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 133
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 134
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 135
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->bipProactiveCommand(ILjava/lang/String;)V

    .line 136
    nop

    .line 279
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :goto_123
    return v2

    :pswitch_data_124
    .packed-switch 0x1
        :pswitch_114
        :pswitch_105
        :pswitch_fa
        :pswitch_ef
        :pswitch_e4
        :pswitch_d1
        :pswitch_c2
        :pswitch_af
        :pswitch_9f
        :pswitch_93
        :pswitch_83
        :pswitch_6f
        :pswitch_5f
        :pswitch_4f
        :pswitch_3b
    .end packed-switch
.end method
