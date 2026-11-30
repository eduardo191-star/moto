.class public abstract Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;
.super Landroid/os/Binder;
.source "IMBrain.java"

# interfaces
.implements Lvendor/mediatek/hardware/mbrain/IMBrain;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mbrain/IMBrain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mbrain/IMBrain$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_GetRegisterToken:I = 0x6

.field static final blacklist TRANSACTION_IsMBrainSupport:I = 0x1

.field static final blacklist TRANSACTION_Notify:I = 0x2

.field static final blacklist TRANSACTION_NotifyExt:I = 0x5

.field static final blacklist TRANSACTION_RegisterCallback:I = 0x3

.field static final blacklist TRANSACTION_RegisterCallbackByHashID:I = 0x7

.field static final blacklist TRANSACTION_UnRegisterCallback:I = 0x4

.field static final blacklist TRANSACTION_UnRegisterCallbackByHashID:I = 0x8

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 70
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 71
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->markVintfStability()V

    .line 72
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrain;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 80
    if-nez p0, :cond_4

    .line 81
    const/4 v0, 0x0

    return-object v0

    .line 83
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 84
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-eqz v1, :cond_14

    .line 85
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mbrain/IMBrain;

    return-object v1

    .line 87
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 91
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

    .line 95
    sget-object v0, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 96
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 97
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 100
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 101
    return v2

    .line 103
    :cond_16
    if-ne p1, v1, :cond_23

    .line 104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 105
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    return v2

    .line 108
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 110
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 111
    return v2

    .line 113
    :cond_33
    packed-switch p1, :pswitch_data_104

    .line 206
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 195
    :pswitch_3b
    sget-object v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    .line 197
    .local v1, "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    move-result-object v3

    .line 198
    .local v3, "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 199
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->UnRegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    move-result v4

    .line 200
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 201
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 202
    goto/16 :goto_102

    .line 183
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "_result":I
    :pswitch_5a
    sget-object v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    .line 185
    .restart local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    move-result-object v3

    .line 186
    .restart local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 187
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->RegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    move-result v4

    .line 188
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 189
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 190
    goto/16 :goto_102

    .line 173
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "_result":I
    :pswitch_79
    sget-object v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;

    .line 174
    .local v1, "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 175
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->GetRegisterToken(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;)I

    move-result v3

    .line 176
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 177
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 178
    goto :goto_102

    .line 161
    .end local v1    # "_arg0":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;
    .end local v3    # "_result":I
    :pswitch_8f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 163
    .local v1, "_arg0":I
    sget-object v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 164
    .local v3, "_arg1":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 165
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->NotifyExt(ILvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I

    move-result v4

    .line 166
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 167
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 168
    goto :goto_102

    .line 149
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .end local v4    # "_result":I
    :pswitch_a9
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 151
    .local v1, "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    move-result-object v3

    .line 152
    .local v3, "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 153
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->UnRegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    move-result v4

    .line 154
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 155
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    goto :goto_102

    .line 137
    .end local v1    # "_arg0":B
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "_result":I
    :pswitch_c3
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 139
    .restart local v1    # "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    move-result-object v3

    .line 140
    .restart local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 141
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->RegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    move-result v4

    .line 142
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    goto :goto_102

    .line 125
    .end local v1    # "_arg0":B
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "_result":I
    :pswitch_dd
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 127
    .restart local v1    # "_arg0":B
    sget-object v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 128
    .local v3, "_arg1":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 129
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I

    move-result v4

    .line 130
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 131
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 132
    goto :goto_102

    .line 117
    .end local v1    # "_arg0":B
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .end local v4    # "_result":I
    :pswitch_f7
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->IsMBrainSupport()I

    move-result v1

    .line 118
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 119
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    nop

    .line 209
    .end local v1    # "_result":I
    :goto_102
    return v2

    nop

    :pswitch_data_104
    .packed-switch 0x1
        :pswitch_f7
        :pswitch_dd
        :pswitch_c3
        :pswitch_a9
        :pswitch_8f
        :pswitch_79
        :pswitch_5a
        :pswitch_3b
    .end packed-switch
.end method
