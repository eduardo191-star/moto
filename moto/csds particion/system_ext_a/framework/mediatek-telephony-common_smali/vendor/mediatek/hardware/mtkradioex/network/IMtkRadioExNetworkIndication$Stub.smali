.class public abstract Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExNetworkIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_currentSignalStrengthWithWcdmaEcioInd:I = 0x1

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_iwlanRegistrationStateInd:I = 0x13

.field static final blacklist TRANSACTION_networkBandInfoInd:I = 0x2

.field static final blacklist TRANSACTION_networkInfoInd:I = 0x3

.field static final blacklist TRANSACTION_nrCaBandChangeInd:I = 0x4

.field static final blacklist TRANSACTION_nrSysInfoInd:I = 0x5

.field static final blacklist TRANSACTION_on5GUWInfoInd:I = 0x6

.field static final blacklist TRANSACTION_onMccMncChanged:I = 0x7

.field static final blacklist TRANSACTION_onNwCfgInfoInd:I = 0x8

.field static final blacklist TRANSACTION_onNwRrcStateInd:I = 0x9

.field static final blacklist TRANSACTION_onPseudoCellInfoInd:I = 0xa

.field static final blacklist TRANSACTION_responseCsNetworkStateChangeInd:I = 0xb

.field static final blacklist TRANSACTION_responseFemtocellInfo:I = 0xc

.field static final blacklist TRANSACTION_responseLteNetworkInfo:I = 0xd

.field static final blacklist TRANSACTION_responseModulationInfoInd:I = 0xe

.field static final blacklist TRANSACTION_responseNetworkEventInd:I = 0xf

.field static final blacklist TRANSACTION_responsePsNetworkStateChangeInd:I = 0x10

.field static final blacklist TRANSACTION_sib16TimeInfoInd:I = 0x11

.field static final blacklist TRANSACTION_toeInfoInd:I = 0x12


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 95
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 96
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->markVintfStability()V

    .line 97
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 98
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 105
    if-nez p0, :cond_4

    .line 106
    const/4 v0, 0x0

    return-object v0

    .line 108
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 109
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;

    if-eqz v1, :cond_14

    .line 110
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;

    return-object v1

    .line 112
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 116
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

    .line 120
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 121
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 122
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 125
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 126
    return v2

    .line 128
    :cond_16
    if-ne p1, v1, :cond_23

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 131
    return v2

    .line 133
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 134
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 135
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 136
    return v2

    .line 138
    :cond_33
    packed-switch p1, :pswitch_data_180

    .line 344
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 335
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 337
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 338
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 339
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->iwlanRegistrationStateInd(II)V

    .line 340
    goto/16 :goto_17f

    .line 321
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_4b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 323
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 325
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 327
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 328
    .local v5, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 329
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->toeInfoInd(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    goto/16 :goto_17f

    .line 309
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_arg3":Ljava/lang/String;
    :pswitch_63
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 311
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 313
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 314
    .local v4, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 315
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->sib16TimeInfoInd(ILjava/lang/String;J)V

    .line 316
    goto/16 :goto_17f

    .line 299
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":J
    :pswitch_77
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 301
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 302
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 303
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responsePsNetworkStateChangeInd(I[I)V

    .line 304
    goto/16 :goto_17f

    .line 289
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 291
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 292
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 293
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responseNetworkEventInd(I[I)V

    .line 294
    goto/16 :goto_17f

    .line 279
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_97
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 281
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 282
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 283
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responseModulationInfoInd(I[I)V

    .line 284
    goto/16 :goto_17f

    .line 269
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_a7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 271
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 272
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 273
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responseLteNetworkInfo(II)V

    .line 274
    goto/16 :goto_17f

    .line 259
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_b7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 261
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 262
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 263
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responseFemtocellInfo(I[Ljava/lang/String;)V

    .line 264
    goto/16 :goto_17f

    .line 249
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_c7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 251
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 252
    .restart local v3    # "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 253
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->responseCsNetworkStateChangeInd(I[Ljava/lang/String;)V

    .line 254
    goto/16 :goto_17f

    .line 239
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_d7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 241
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 242
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 243
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->onPseudoCellInfoInd(I[I)V

    .line 244
    goto/16 :goto_17f

    .line 227
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_e7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 229
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 231
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 232
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 233
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->onNwRrcStateInd(III)V

    .line 234
    goto/16 :goto_17f

    .line 213
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_fb
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 215
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 217
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 219
    .local v4, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    .line 220
    .local v5, "_arg3":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 221
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->onNwCfgInfoInd(IZZZ)V

    .line 222
    goto :goto_17f

    .line 203
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Z
    .end local v4    # "_arg2":Z
    .end local v5    # "_arg3":Z
    :pswitch_112
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 205
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 206
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 207
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->onMccMncChanged(ILjava/lang/String;)V

    .line 208
    goto :goto_17f

    .line 193
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_121
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 195
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 196
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 197
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->on5GUWInfoInd(I[I)V

    .line 198
    goto :goto_17f

    .line 183
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_130
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 185
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 186
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 187
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->nrSysInfoInd(I[I)V

    .line 188
    goto :goto_17f

    .line 173
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_13f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 175
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 176
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 177
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->nrCaBandChangeInd(I[I)V

    .line 178
    goto :goto_17f

    .line 163
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_14e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 165
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 166
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 167
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->networkInfoInd(I[Ljava/lang/String;)V

    .line 168
    goto :goto_17f

    .line 153
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_15d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 155
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 156
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 157
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->networkBandInfoInd(I[I)V

    .line 158
    goto :goto_17f

    .line 143
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :pswitch_16c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 145
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;

    .line 146
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 147
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->currentSignalStrengthWithWcdmaEcioInd(ILvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V

    .line 148
    nop

    .line 347
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    :goto_17f
    return v2

    :pswitch_data_180
    .packed-switch 0x1
        :pswitch_16c
        :pswitch_15d
        :pswitch_14e
        :pswitch_13f
        :pswitch_130
        :pswitch_121
        :pswitch_112
        :pswitch_fb
        :pswitch_e7
        :pswitch_d7
        :pswitch_c7
        :pswitch_b7
        :pswitch_a7
        :pswitch_97
        :pswitch_87
        :pswitch_77
        :pswitch_63
        :pswitch_4b
        :pswitch_3b
    .end packed-switch
.end method
