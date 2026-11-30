.class public abstract Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExDataIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_dedicatedBearerActivationInd:I = 0x1

.field static final blacklist TRANSACTION_dedicatedBearerDeactivationInd:I = 0x2

.field static final blacklist TRANSACTION_dedicatedBearerModificationInd:I = 0x3

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_mobileDataUsageInd:I = 0x4

.field static final blacklist TRANSACTION_networkRejectCauseInd:I = 0x9

.field static final blacklist TRANSACTION_onDsdaChangedInd:I = 0x5

.field static final blacklist TRANSACTION_onMdDataRetryCountReset:I = 0x6

.field static final blacklist TRANSACTION_onNwLimitInd:I = 0xa

.field static final blacklist TRANSACTION_onPlmnDataInd:I = 0x7

.field static final blacklist TRANSACTION_pcoDataAfterAttached:I = 0x8

.field static final blacklist TRANSACTION_postUrspRule:I = 0xc

.field static final blacklist TRANSACTION_qualifiedNetworkTypesChangedInd:I = 0xb


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->markVintfStability()V

    .line 76
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 77
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 84
    if-nez p0, :cond_4

    .line 85
    const/4 v0, 0x0

    return-object v0

    .line 87
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 88
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;

    if-eqz v1, :cond_14

    .line 89
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;

    return-object v1

    .line 91
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 95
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

    .line 99
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 100
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 101
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 103
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 104
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 105
    return v2

    .line 107
    :cond_16
    if-ne p1, v1, :cond_23

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    return v2

    .line 112
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 114
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 115
    return v2

    .line 117
    :cond_33
    packed-switch p1, :pswitch_data_10e

    .line 243
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 230
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 232
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 234
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 236
    .local v4, "_arg2":Ljava/lang/String;
    sget-object v5, Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;

    .line 237
    .local v5, "_arg3":[Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 238
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->postUrspRule(IILjava/lang/String;[Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;)V

    .line 239
    goto/16 :goto_10c

    .line 220
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_arg3":[Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;
    :pswitch_57
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 222
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 223
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 224
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->qualifiedNetworkTypesChangedInd(I[I)V

    .line 225
    goto/16 :goto_10c

    .line 210
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_67
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 212
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 213
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 214
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->onNwLimitInd(I[I)V

    .line 215
    goto/16 :goto_10c

    .line 200
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_77
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 202
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 203
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 204
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->networkRejectCauseInd(I[I)V

    .line 205
    goto/16 :goto_10c

    .line 190
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 192
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;

    .line 193
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 194
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->pcoDataAfterAttached(ILvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;)V

    .line 195
    goto/16 :goto_10c

    .line 180
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;
    :pswitch_9b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 182
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;

    .line 183
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 184
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->onPlmnDataInd(ILvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;)V

    .line 185
    goto :goto_10c

    .line 172
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;
    :pswitch_ae
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 173
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 174
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->onMdDataRetryCountReset(I)V

    .line 175
    goto :goto_10c

    .line 162
    .end local v1    # "_arg0":I
    :pswitch_b9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 164
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 165
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 166
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->onDsdaChangedInd(II)V

    .line 167
    goto :goto_10c

    .line 152
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_c8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 154
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 155
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 156
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->mobileDataUsageInd(I[I)V

    .line 157
    goto :goto_10c

    .line 142
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_d7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 144
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;

    .line 145
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 146
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->dedicatedBearerModificationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V

    .line 147
    goto :goto_10c

    .line 132
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    :pswitch_ea
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 134
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 135
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 136
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->dedicatedBearerDeactivationInd(II)V

    .line 137
    goto :goto_10c

    .line 122
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_f9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 124
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;

    .line 125
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 126
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->dedicatedBearerActivationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V

    .line 127
    nop

    .line 246
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    :goto_10c
    return v2

    nop

    :pswitch_data_10e
    .packed-switch 0x1
        :pswitch_f9
        :pswitch_ea
        :pswitch_d7
        :pswitch_c8
        :pswitch_b9
        :pswitch_ae
        :pswitch_9b
        :pswitch_87
        :pswitch_77
        :pswitch_67
        :pswitch_57
        :pswitch_3b
    .end packed-switch
.end method
