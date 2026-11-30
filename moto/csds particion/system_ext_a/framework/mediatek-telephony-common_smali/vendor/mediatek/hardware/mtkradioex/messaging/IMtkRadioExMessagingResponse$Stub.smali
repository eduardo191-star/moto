.class public abstract Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExMessagingResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_exitSCBMResponse:I = 0xa

.field static final blacklist TRANSACTION_getGsmBroadcastActivationRsp:I = 0x1

.field static final blacklist TRANSACTION_getGsmBroadcastLangsResponse:I = 0x2

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getSmsMemStatusResponse:I = 0x3

.field static final blacklist TRANSACTION_getSmsParametersResponse:I = 0x4

.field static final blacklist TRANSACTION_getSmsRuimMemoryStatusResponse:I = 0x5

.field static final blacklist TRANSACTION_removeCbMsgResponse:I = 0x6

.field static final blacklist TRANSACTION_setEtwsResponse:I = 0x7

.field static final blacklist TRANSACTION_setGsmBroadcastLangsResponse:I = 0x8

.field static final blacklist TRANSACTION_setSmsParametersResponse:I = 0x9


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 68
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 69
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->markVintfStability()V

    .line 70
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 71
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 78
    if-nez p0, :cond_4

    .line 79
    const/4 v0, 0x0

    return-object v0

    .line 81
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 82
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;

    if-eqz v1, :cond_14

    .line 83
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse;

    return-object v1

    .line 85
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 89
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

    .line 93
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 94
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 95
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 97
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 98
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 99
    return v2

    .line 101
    :cond_16
    if-ne p1, v1, :cond_23

    .line 102
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 103
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    return v2

    .line 106
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 107
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 108
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 109
    return v2

    .line 111
    :cond_33
    packed-switch p1, :pswitch_data_f6

    .line 205
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 198
    :pswitch_3b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 199
    .local v1, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 200
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->exitSCBMResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 201
    goto/16 :goto_f5

    .line 190
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_4b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 191
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->setSmsParametersResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 193
    goto/16 :goto_f5

    .line 182
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_5b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 183
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 184
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->setGsmBroadcastLangsResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 185
    goto/16 :goto_f5

    .line 174
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_6b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 175
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 176
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->setEtwsResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 177
    goto/16 :goto_f5

    .line 166
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_7b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 167
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 168
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->removeCbMsgResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 169
    goto :goto_f5

    .line 156
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_8a
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 158
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;

    .line 159
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 160
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getSmsRuimMemoryStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;)V

    .line 161
    goto :goto_f5

    .line 146
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;
    :pswitch_a1
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 148
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;

    .line 149
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 150
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getSmsParametersResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;)V

    .line 151
    goto :goto_f5

    .line 136
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    :pswitch_b8
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 138
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;

    .line 139
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 140
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getSmsMemStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;)V

    .line 141
    goto :goto_f5

    .line 126
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;
    :pswitch_cf
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 128
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 129
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 130
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getGsmBroadcastLangsResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 131
    goto :goto_f5

    .line 116
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_e2
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 118
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 119
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 120
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;->getGsmBroadcastActivationRsp(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 121
    nop

    .line 208
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :goto_f5
    return v2

    :pswitch_data_f6
    .packed-switch 0x1
        :pswitch_e2
        :pswitch_cf
        :pswitch_b8
        :pswitch_a1
        :pswitch_8a
        :pswitch_7b
        :pswitch_6b
        :pswitch_5b
        :pswitch_4b
        :pswitch_3b
    .end packed-switch
.end method
