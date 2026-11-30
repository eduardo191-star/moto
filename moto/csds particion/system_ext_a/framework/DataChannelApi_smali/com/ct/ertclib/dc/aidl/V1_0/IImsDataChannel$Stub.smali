.class public abstract Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;
.super Landroid/os/Binder;
.source "IImsDataChannel.java"

# interfaces
.implements Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_bufferedAmount:I = 0x7

.field static final TRANSACTION_close:I = 0x4

.field static final TRANSACTION_getDCType:I = 0x8

.field static final TRANSACTION_getDcLabel:I = 0x5

.field static final TRANSACTION_getState:I = 0x9

.field static final TRANSACTION_getStreamId:I = 0xb

.field static final TRANSACTION_getSubProtocol:I = 0x6

.field static final TRANSACTION_getTelecommCallId:I = 0xa

.field static final TRANSACTION_registerObserver:I = 0x1

.field static final TRANSACTION_send:I = 0x3

.field static final TRANSACTION_unregisterObserver:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 63
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 64
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannel"

    invoke-virtual {p0, p0, v0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 72
    if-nez p0, :cond_4

    .line 73
    const/4 v0, 0x0

    return-object v0

    .line 75
    :cond_4
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannel"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 76
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel;

    if-eqz v1, :cond_14

    .line 77
    move-object v1, v0

    check-cast v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel;

    return-object v1

    .line 79
    :cond_14
    new-instance v1, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 83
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

    .line 87
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IImsDataChannel"

    .line 88
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 89
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 92
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 93
    return v1

    .line 95
    :cond_16
    packed-switch p1, :pswitch_data_ac

    .line 183
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 176
    :pswitch_1e
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getStreamId()Ljava/lang/String;

    move-result-object v2

    .line 177
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 178
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 179
    goto/16 :goto_ab

    .line 169
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_2a
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getTelecommCallId()Ljava/lang/String;

    move-result-object v2

    .line 170
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 171
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 172
    goto/16 :goto_ab

    .line 162
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_36
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getState()Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    move-result-object v2

    .line 163
    .local v2, "_result":Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 164
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 165
    goto :goto_ab

    .line 155
    .end local v2    # "_result":Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    :pswitch_41
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getDCType()I

    move-result v2

    .line 156
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 157
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 158
    goto :goto_ab

    .line 148
    .end local v2    # "_result":I
    :pswitch_4c
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->bufferedAmount()J

    move-result-wide v2

    .line 149
    .local v2, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 150
    invoke-virtual {p3, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 151
    goto :goto_ab

    .line 141
    .end local v2    # "_result":J
    :pswitch_57
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getSubProtocol()Ljava/lang/String;

    move-result-object v2

    .line 142
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 144
    goto :goto_ab

    .line 134
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_62
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->getDcLabel()Ljava/lang/String;

    move-result-object v2

    .line 135
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 137
    goto :goto_ab

    .line 128
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_6d
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->close()V

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    goto :goto_ab

    .line 115
    :pswitch_74
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 117
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 119
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;

    move-result-object v4

    .line 120
    .local v4, "_arg2":Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 121
    invoke-virtual {p0, v2, v3, v4}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->send([BILcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;)Z

    move-result v5

    .line 122
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 124
    goto :goto_ab

    .line 108
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;
    .end local v5    # "_result":Z
    :pswitch_92
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->unregisterObserver()V

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 110
    goto :goto_ab

    .line 100
    :pswitch_99
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;

    move-result-object v2

    .line 101
    .local v2, "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {p0, v2}, Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannel$Stub;->registerObserver(Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;)V

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    nop

    .line 186
    .end local v2    # "_arg0":Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;
    :goto_ab
    return v1

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_99
        :pswitch_92
        :pswitch_74
        :pswitch_6d
        :pswitch_62
        :pswitch_57
        :pswitch_4c
        :pswitch_41
        :pswitch_36
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
