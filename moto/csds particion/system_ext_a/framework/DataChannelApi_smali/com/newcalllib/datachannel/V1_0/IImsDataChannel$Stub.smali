.class public abstract Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;
.super Landroid/os/Binder;
.source "IImsDataChannel.java"

# interfaces
.implements Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_bufferedAmount:I = 0x7

.field static final TRANSACTION_close:I = 0x4

.field static final TRANSACTION_getDCType:I = 0x8

.field static final TRANSACTION_getDcLabel:I = 0x5

.field static final TRANSACTION_getPhoneNumber:I = 0xc

.field static final TRANSACTION_getState:I = 0x9

.field static final TRANSACTION_getStreamId:I = 0xb

.field static final TRANSACTION_getSubProtocol:I = 0x6

.field static final TRANSACTION_getTelecomCallId:I = 0xa

.field static final TRANSACTION_registerObserver:I = 0x1

.field static final TRANSACTION_send:I = 0x3

.field static final TRANSACTION_unregisterObserver:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 79
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 80
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannel"

    invoke-virtual {p0, p0, v0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 88
    if-nez p0, :cond_4

    .line 89
    const/4 v0, 0x0

    return-object v0

    .line 91
    :cond_4
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannel"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 92
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;

    if-eqz v1, :cond_14

    .line 93
    move-object v1, v0

    check-cast v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;

    return-object v1

    .line 95
    :cond_14
    new-instance v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 99
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 103
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannel"

    .line 104
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 105
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 107
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 108
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 109
    return v1

    .line 111
    :cond_16
    packed-switch p1, :pswitch_data_b8

    .line 206
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 199
    :pswitch_1e
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getPhoneNumber()Ljava/lang/String;

    move-result-object v2

    .line 200
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 201
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 202
    goto/16 :goto_b7

    .line 192
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_2a
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getStreamId()Ljava/lang/String;

    move-result-object v2

    .line 193
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 194
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 195
    goto/16 :goto_b7

    .line 185
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_36
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getTelecomCallId()Ljava/lang/String;

    move-result-object v2

    .line 186
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 187
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 188
    goto/16 :goto_b7

    .line 178
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_42
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getState()Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;

    move-result-object v2

    .line 179
    .local v2, "_result":Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 180
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 181
    goto :goto_b7

    .line 171
    .end local v2    # "_result":Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
    :pswitch_4d
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getDCType()I

    move-result v2

    .line 172
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 173
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 174
    goto :goto_b7

    .line 164
    .end local v2    # "_result":I
    :pswitch_58
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->bufferedAmount()J

    move-result-wide v2

    .line 165
    .local v2, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 167
    goto :goto_b7

    .line 157
    .end local v2    # "_result":J
    :pswitch_63
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getSubProtocol()Ljava/lang/String;

    move-result-object v2

    .line 158
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 159
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 160
    goto :goto_b7

    .line 150
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_6e
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->getDcLabel()Ljava/lang/String;

    move-result-object v2

    .line 151
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 152
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 153
    goto :goto_b7

    .line 144
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_79
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->close()V

    .line 145
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 146
    goto :goto_b7

    .line 131
    :pswitch_80
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 133
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 135
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback;

    move-result-object v4

    .line 136
    .local v4, "_arg2":Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 137
    invoke-virtual {p0, v2, v3, v4}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->send([BILcom/newcalllib/datachannel/V1_0/IDCSendDataCallback;)Z

    move-result v5

    .line 138
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 139
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 140
    goto :goto_b7

    .line 124
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback;
    .end local v5    # "_result":Z
    :pswitch_9e
    invoke-virtual {p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->unregisterObserver()V

    .line 125
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    goto :goto_b7

    .line 116
    :pswitch_a5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/newcalllib/datachannel/V1_0/IImsDCObserver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;

    move-result-object v2

    .line 117
    .local v2, "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 118
    invoke-virtual {p0, v2}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannel$Stub;->registerObserver(Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;)V

    .line 119
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    nop

    .line 209
    .end local v2    # "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;
    :goto_b7
    return v1

    :pswitch_data_b8
    .packed-switch 0x1
        :pswitch_a5
        :pswitch_9e
        :pswitch_80
        :pswitch_79
        :pswitch_6e
        :pswitch_63
        :pswitch_58
        :pswitch_4d
        :pswitch_42
        :pswitch_36
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
