.class public abstract Lcom/payjoy/service/IPayJoyAccessService$Stub;
.super Landroid/os/Binder;
.source "IPayJoyAccessService.java"

# interfaces
.implements Lcom/payjoy/service/IPayJoyAccessService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/service/IPayJoyAccessService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/payjoy/service/IPayJoyAccessService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_closeFloatingWindows:I = 0xc

.field static final blacklist TRANSACTION_dumpPayJoyDataBlock:I = 0x8

.field static final blacklist TRANSACTION_enableDebuggingFeature:I = 0x7

.field static final blacklist TRANSACTION_erasePayJoyDataBlock:I = 0x9

.field static final blacklist TRANSACTION_getAppOpPermissionPackages:I = 0x6

.field static final blacklist TRANSACTION_getPayJoyControlState:I = 0x2

.field static final blacklist TRANSACTION_getPayJoyDataLocation:I = 0xb

.field static final blacklist TRANSACTION_getPayJoyDataVersion:I = 0xa

.field static final blacklist TRANSACTION_getPersistedCountryCode:I = 0x4

.field static final blacklist TRANSACTION_getVersion:I = 0x1

.field static final blacklist TRANSACTION_setPayJoyAppAsDeviceOwner:I = 0x5

.field static final blacklist TRANSACTION_setPayJoyControlState:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 67
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 68
    const-string v0, "com.payjoy.service.IPayJoyAccessService"

    invoke-virtual {p0, p0, v0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/payjoy/service/IPayJoyAccessService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 76
    if-nez p0, :cond_4

    .line 77
    const/4 v0, 0x0

    return-object v0

    .line 79
    :cond_4
    const-string v0, "com.payjoy.service.IPayJoyAccessService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 80
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/payjoy/service/IPayJoyAccessService;

    if-eqz v1, :cond_14

    .line 81
    move-object v1, v0

    check-cast v1, Lcom/payjoy/service/IPayJoyAccessService;

    return-object v1

    .line 83
    :cond_14
    new-instance v1, Lcom/payjoy/service/IPayJoyAccessService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 92
    packed-switch p0, :pswitch_data_2a

    .line 144
    const/4 v0, 0x0

    return-object v0

    .line 140
    :pswitch_5
    const-string v0, "closeFloatingWindows"

    return-object v0

    .line 136
    :pswitch_8
    const-string v0, "getPayJoyDataLocation"

    return-object v0

    .line 132
    :pswitch_b
    const-string v0, "getPayJoyDataVersion"

    return-object v0

    .line 128
    :pswitch_e
    const-string v0, "erasePayJoyDataBlock"

    return-object v0

    .line 124
    :pswitch_11
    const-string v0, "dumpPayJoyDataBlock"

    return-object v0

    .line 120
    :pswitch_14
    const-string v0, "enableDebuggingFeature"

    return-object v0

    .line 116
    :pswitch_17
    const-string v0, "getAppOpPermissionPackages"

    return-object v0

    .line 112
    :pswitch_1a
    const-string v0, "setPayJoyAppAsDeviceOwner"

    return-object v0

    .line 108
    :pswitch_1d
    const-string v0, "getPersistedCountryCode"

    return-object v0

    .line 104
    :pswitch_20
    const-string v0, "setPayJoyControlState"

    return-object v0

    .line 100
    :pswitch_23
    const-string v0, "getPayJoyControlState"

    return-object v0

    .line 96
    :pswitch_26
    const-string v0, "getVersion"

    return-object v0

    nop

    :pswitch_data_2a
    .packed-switch 0x1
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
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 87
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 505
    const/16 v0, 0xb

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 151
    invoke-static {p1}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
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

    .line 155
    const-string v0, "com.payjoy.service.IPayJoyAccessService"

    .line 156
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 157
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 159
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 160
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 161
    return v1

    .line 163
    :cond_16
    packed-switch p1, :pswitch_data_c6

    .line 267
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 258
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 259
    .local v2, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 260
    invoke-virtual {p0, v2}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->closeFloatingWindows([I)Z

    move-result v3

    .line 261
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 262
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 263
    goto/16 :goto_c5

    .line 250
    .end local v2    # "_arg0":[I
    .end local v3    # "_result":Z
    :pswitch_31
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getPayJoyDataLocation()I

    move-result v2

    .line 251
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 252
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 253
    goto/16 :goto_c5

    .line 243
    .end local v2    # "_result":I
    :pswitch_3d
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getPayJoyDataVersion()I

    move-result v2

    .line 244
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 245
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 246
    goto/16 :goto_c5

    .line 237
    .end local v2    # "_result":I
    :pswitch_49
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->erasePayJoyDataBlock()V

    .line 238
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 239
    goto/16 :goto_c5

    .line 231
    :pswitch_51
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->dumpPayJoyDataBlock()V

    .line 232
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 233
    goto :goto_c5

    .line 225
    :pswitch_58
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->enableDebuggingFeature()V

    .line 226
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 227
    goto :goto_c5

    .line 216
    :pswitch_5f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 217
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 218
    invoke-virtual {p0, v2}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 219
    .local v3, "_result":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 220
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 221
    goto :goto_c5

    .line 202
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":[Ljava/lang/String;
    :pswitch_71
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 204
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 206
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 207
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 208
    invoke-virtual {p0, v2, v3, v4}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->setPayJoyAppAsDeviceOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    .line 209
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 210
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 211
    goto :goto_c5

    .line 192
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_result":Z
    :pswitch_8b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 193
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 194
    invoke-virtual {p0, v2}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getPersistedCountryCode(I)Ljava/lang/String;

    move-result-object v3

    .line 195
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 197
    goto :goto_c5

    .line 182
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_9d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 183
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 184
    invoke-virtual {p0, v2}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->setPayJoyControlState(I)I

    move-result v3

    .line 185
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 186
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 187
    goto :goto_c5

    .line 174
    .end local v2    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_af
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getPayJoyControlState()I

    move-result v2

    .line 175
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 177
    goto :goto_c5

    .line 167
    .end local v2    # "_result":I
    :pswitch_ba
    invoke-virtual {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;->getVersion()Ljava/lang/String;

    move-result-object v2

    .line 168
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 169
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 170
    nop

    .line 270
    .end local v2    # "_result":Ljava/lang/String;
    :goto_c5
    return v1

    :pswitch_data_c6
    .packed-switch 0x1
        :pswitch_ba
        :pswitch_af
        :pswitch_9d
        :pswitch_8b
        :pswitch_71
        :pswitch_5f
        :pswitch_58
        :pswitch_51
        :pswitch_49
        :pswitch_3d
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method
