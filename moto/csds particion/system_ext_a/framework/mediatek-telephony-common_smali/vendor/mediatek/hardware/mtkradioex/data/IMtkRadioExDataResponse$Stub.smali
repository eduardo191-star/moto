.class public abstract Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExDataResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_dataConnectionAttachResponse:I = 0x1

.field static final blacklist TRANSACTION_dataConnectionDetachResponse:I = 0x2

.field static final blacklist TRANSACTION_enableDsdaIndicationResponse:I = 0x3

.field static final blacklist TRANSACTION_getDsdaStatusResponse:I = 0x4

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_resetAllConnectionsResponse:I = 0x5

.field static final blacklist TRANSACTION_resetMdDataRetryCountResponse:I = 0x6

.field static final blacklist TRANSACTION_setupDataCallResponseSlice:I = 0x7


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 60
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->markVintfStability()V

    .line 61
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_4

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;

    if-eqz v1, :cond_14

    .line 74
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;

    return-object v1

    .line 76
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 80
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

    .line 84
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 85
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 86
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 89
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    return v2

    .line 92
    :cond_16
    if-ne p1, v1, :cond_23

    .line 93
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 94
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    return v2

    .line 97
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 98
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 99
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 100
    return v2

    .line 102
    :cond_33
    packed-switch p1, :pswitch_data_b2

    .line 166
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 157
    :pswitch_3b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 159
    .local v1, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;

    .line 160
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 161
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->setupDataCallResponseSlice(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;)V

    .line 162
    goto :goto_b0

    .line 149
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;
    :pswitch_52
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 150
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 151
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->resetMdDataRetryCountResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 152
    goto :goto_b0

    .line 141
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_61
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 142
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 143
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->resetAllConnectionsResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 144
    goto :goto_b0

    .line 131
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_70
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 133
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 134
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 135
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->getDsdaStatusResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 136
    goto :goto_b0

    .line 123
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_83
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 124
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 125
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->enableDsdaIndicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 126
    goto :goto_b0

    .line 115
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_92
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 116
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 117
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->dataConnectionDetachResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 118
    goto :goto_b0

    .line 107
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_a1
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 108
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 109
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->dataConnectionAttachResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 110
    nop

    .line 169
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :goto_b0
    return v2

    nop

    :pswitch_data_b2
    .packed-switch 0x1
        :pswitch_a1
        :pswitch_92
        :pswitch_83
        :pswitch_70
        :pswitch_61
        :pswitch_52
        :pswitch_3b
    .end packed-switch
.end method
