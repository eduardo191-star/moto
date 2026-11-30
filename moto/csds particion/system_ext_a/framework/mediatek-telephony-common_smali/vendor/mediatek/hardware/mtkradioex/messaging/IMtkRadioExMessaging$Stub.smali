.class public abstract Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExMessaging.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_exitSCBM:I = 0xa

.field static final blacklist TRANSACTION_getGsmBroadcastActivation:I = 0x1

.field static final blacklist TRANSACTION_getGsmBroadcastLangs:I = 0x2

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getSmsMemStatus:I = 0x3

.field static final blacklist TRANSACTION_getSmsParameters:I = 0x4

.field static final blacklist TRANSACTION_getSmsRuimMemoryStatus:I = 0x5

.field static final blacklist TRANSACTION_removeCbMsg:I = 0x6

.field static final blacklist TRANSACTION_responseAcknowledgementMtk:I = 0xb

.field static final blacklist TRANSACTION_setEtws:I = 0x7

.field static final blacklist TRANSACTION_setGsmBroadcastLangs:I = 0x8

.field static final blacklist TRANSACTION_setResponseFunctionsMtk:I = 0xc

.field static final blacklist TRANSACTION_setSmsParameters:I = 0x9


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->markVintfStability()V

    .line 76
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 77
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 84
    if-nez p0, :cond_4

    .line 85
    const/4 v0, 0x0

    return-object v0

    .line 87
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 88
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    if-eqz v1, :cond_14

    .line 89
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    return-object v1

    .line 91
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->DESCRIPTOR:Ljava/lang/String;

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
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getInterfaceVersion()I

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
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 115
    return v2

    .line 117
    :cond_33
    packed-switch p1, :pswitch_data_10a

    .line 246
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 237
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;

    move-result-object v1

    .line 239
    .local v1, "_arg0":Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;

    move-result-object v3

    .line 240
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 241
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;)V

    .line 242
    goto/16 :goto_109

    .line 231
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication;
    :pswitch_53
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->responseAcknowledgementMtk()V

    .line 232
    goto/16 :goto_109

    .line 222
    :pswitch_58
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 224
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 225
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 226
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->exitSCBM(II)V

    .line 227
    goto/16 :goto_109

    .line 210
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_68
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 212
    .restart local v1    # "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;

    .line 214
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 215
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 216
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->setSmsParameters(ILvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;I)V

    .line 217
    goto/16 :goto_109

    .line 198
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    .end local v4    # "_arg2":I
    :pswitch_80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 200
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 202
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 203
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 204
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->setGsmBroadcastLangs(ILjava/lang/String;I)V

    .line 205
    goto/16 :goto_109

    .line 186
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":I
    :pswitch_94
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 188
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 190
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 191
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->setEtws(III)V

    .line 193
    goto :goto_109

    .line 172
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_a7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 174
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 176
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 178
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 179
    .local v5, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 180
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->removeCbMsg(IIII)V

    .line 181
    goto :goto_109

    .line 162
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":I
    :pswitch_be
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 164
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 165
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 166
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getSmsRuimMemoryStatus(II)V

    .line 167
    goto :goto_109

    .line 152
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_cd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 154
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 155
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 156
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getSmsParameters(II)V

    .line 157
    goto :goto_109

    .line 142
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_dc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 144
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 145
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 146
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getSmsMemStatus(II)V

    .line 147
    goto :goto_109

    .line 132
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_eb
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 134
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 135
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 136
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getGsmBroadcastLangs(II)V

    .line 137
    goto :goto_109

    .line 122
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :pswitch_fa
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 124
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 125
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 126
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging$Stub;->getGsmBroadcastActivation(II)V

    .line 127
    nop

    .line 249
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    :goto_109
    return v2

    :pswitch_data_10a
    .packed-switch 0x1
        :pswitch_fa
        :pswitch_eb
        :pswitch_dc
        :pswitch_cd
        :pswitch_be
        :pswitch_a7
        :pswitch_94
        :pswitch_80
        :pswitch_68
        :pswitch_58
        :pswitch_53
        :pswitch_3b
    .end packed-switch
.end method
