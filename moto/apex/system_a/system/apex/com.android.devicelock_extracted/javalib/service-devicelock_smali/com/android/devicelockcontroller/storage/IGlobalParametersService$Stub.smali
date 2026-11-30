.class public abstract Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;
.super Landroid/os/Binder;
.source "IGlobalParametersService.java"

# interfaces
.implements Lcom/android/devicelockcontroller/storage/IGlobalParametersService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/devicelockcontroller/storage/IGlobalParametersService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_clear:I = 0x1

.field static final TRANSACTION_dump:I = 0x2

.field static final TRANSACTION_getDeviceState:I = 0x9

.field static final TRANSACTION_getFinalizationState:I = 0xb

.field static final TRANSACTION_getLastReceivedProvisionState:I = 0xd

.field static final TRANSACTION_getRegisteredDeviceId:I = 0x5

.field static final TRANSACTION_isProvisionForced:I = 0x7

.field static final TRANSACTION_isProvisionReady:I = 0x3

.field static final TRANSACTION_setDeviceState:I = 0xa

.field static final TRANSACTION_setFinalizationState:I = 0xc

.field static final TRANSACTION_setLastReceivedProvisionState:I = 0xe

.field static final TRANSACTION_setProvisionForced:I = 0x8

.field static final TRANSACTION_setProvisionReady:I = 0x4

.field static final TRANSACTION_setRegisteredDeviceId:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    const-string v0, "com.android.devicelockcontroller.storage.IGlobalParametersService"

    invoke-virtual {p0, p0, v0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 76
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/devicelockcontroller/storage/IGlobalParametersService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 83
    if-nez p0, :cond_4

    .line 84
    const/4 v0, 0x0

    return-object v0

    .line 86
    :cond_4
    const-string v0, "com.android.devicelockcontroller.storage.IGlobalParametersService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 87
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/devicelockcontroller/storage/IGlobalParametersService;

    if-eqz v1, :cond_14

    .line 88
    move-object v1, v0

    check-cast v1, Lcom/android/devicelockcontroller/storage/IGlobalParametersService;

    return-object v1

    .line 90
    :cond_14
    new-instance v1, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 99
    packed-switch p0, :pswitch_data_30

    .line 159
    const/4 v0, 0x0

    return-object v0

    .line 155
    :pswitch_5
    const-string v0, "setLastReceivedProvisionState"

    return-object v0

    .line 151
    :pswitch_8
    const-string v0, "getLastReceivedProvisionState"

    return-object v0

    .line 147
    :pswitch_b
    const-string v0, "setFinalizationState"

    return-object v0

    .line 143
    :pswitch_e
    const-string v0, "getFinalizationState"

    return-object v0

    .line 139
    :pswitch_11
    const-string v0, "setDeviceState"

    return-object v0

    .line 135
    :pswitch_14
    const-string v0, "getDeviceState"

    return-object v0

    .line 131
    :pswitch_17
    const-string v0, "setProvisionForced"

    return-object v0

    .line 127
    :pswitch_1a
    const-string v0, "isProvisionForced"

    return-object v0

    .line 123
    :pswitch_1d
    const-string v0, "setRegisteredDeviceId"

    return-object v0

    .line 119
    :pswitch_20
    const-string v0, "getRegisteredDeviceId"

    return-object v0

    .line 115
    :pswitch_23
    const-string v0, "setProvisionReady"

    return-object v0

    .line 111
    :pswitch_26
    const-string v0, "isProvisionReady"

    return-object v0

    .line 107
    :pswitch_29
    const-string v0, "dump"

    return-object v0

    .line 103
    :pswitch_2c
    const-string v0, "clear"

    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 94
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 2

    .line 548
    const/16 v0, 0xd

    return v0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 166
    invoke-static {p1}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 170
    const-string v0, "com.android.devicelockcontroller.storage.IGlobalParametersService"

    .line 171
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 172
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 174
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 175
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 176
    return v1

    .line 178
    :cond_16
    packed-switch p1, :pswitch_data_c8

    .line 290
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 282
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 283
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 284
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setLastReceivedProvisionState(I)V

    .line 285
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 286
    goto/16 :goto_c6

    .line 274
    .end local v2    # "_arg0":I
    :pswitch_2d
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->getLastReceivedProvisionState()I

    move-result v2

    .line 275
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 276
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 277
    goto/16 :goto_c6

    .line 266
    .end local v2    # "_result":I
    :pswitch_39
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 267
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 268
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setFinalizationState(I)V

    .line 269
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 270
    goto/16 :goto_c6

    .line 258
    .end local v2    # "_arg0":I
    :pswitch_48
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->getFinalizationState()I

    move-result v2

    .line 259
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 260
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 261
    goto/16 :goto_c6

    .line 250
    .end local v2    # "_result":I
    :pswitch_54
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 251
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 252
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setDeviceState(I)V

    .line 253
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 254
    goto :goto_c6

    .line 242
    .end local v2    # "_arg0":I
    :pswitch_62
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->getDeviceState()I

    move-result v2

    .line 243
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 244
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 245
    goto :goto_c6

    .line 234
    .end local v2    # "_result":I
    :pswitch_6d
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 235
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 236
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setProvisionForced(Z)V

    .line 237
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 238
    goto :goto_c6

    .line 226
    .end local v2    # "_arg0":Z
    :pswitch_7b
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->isProvisionForced()Z

    move-result v2

    .line 227
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 228
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 229
    goto :goto_c6

    .line 218
    .end local v2    # "_result":Z
    :pswitch_86
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 219
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 220
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setRegisteredDeviceId(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 222
    goto :goto_c6

    .line 210
    .end local v2    # "_arg0":Ljava/lang/String;
    :pswitch_94
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->getRegisteredDeviceId()Ljava/lang/String;

    move-result-object v2

    .line 211
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 212
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 213
    goto :goto_c6

    .line 202
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_9f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 203
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 204
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->setProvisionReady(Z)V

    .line 205
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 206
    goto :goto_c6

    .line 194
    .end local v2    # "_arg0":Z
    :pswitch_ad
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->isProvisionReady()Z

    move-result v2

    .line 195
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 197
    goto :goto_c6

    .line 188
    .end local v2    # "_result":Z
    :pswitch_b8
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->dump()V

    .line 189
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 190
    goto :goto_c6

    .line 182
    :pswitch_bf
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/IGlobalParametersService$Stub;->clear()V

    .line 183
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 184
    nop

    .line 293
    :goto_c6
    return v1

    nop

    :pswitch_data_c8
    .packed-switch 0x1
        :pswitch_bf
        :pswitch_b8
        :pswitch_ad
        :pswitch_9f
        :pswitch_94
        :pswitch_86
        :pswitch_7b
        :pswitch_6d
        :pswitch_62
        :pswitch_54
        :pswitch_48
        :pswitch_39
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
