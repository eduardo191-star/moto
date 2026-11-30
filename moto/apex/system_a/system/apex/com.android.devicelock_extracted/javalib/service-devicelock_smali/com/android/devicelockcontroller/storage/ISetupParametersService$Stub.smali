.class public abstract Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;
.super Landroid/os/Binder;
.source "ISetupParametersService.java"

# interfaces
.implements Lcom/android/devicelockcontroller/storage/ISetupParametersService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/devicelockcontroller/storage/ISetupParametersService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_clear:I = 0x3

.field static final TRANSACTION_createPrefs:I = 0x2

.field static final TRANSACTION_dump:I = 0x4

.field static final TRANSACTION_getKioskAllowlist:I = 0x7

.field static final TRANSACTION_getKioskAppProviderName:I = 0xc

.field static final TRANSACTION_getKioskPackage:I = 0x5

.field static final TRANSACTION_getOutgoingCallsDisabled:I = 0x6

.field static final TRANSACTION_getProvisioningType:I = 0xa

.field static final TRANSACTION_getSupportUrl:I = 0xf

.field static final TRANSACTION_getTermsAndConditionsUrl:I = 0xe

.field static final TRANSACTION_isDebuggingAllowed:I = 0x9

.field static final TRANSACTION_isInstallingFromUnknownSourcesDisallowed:I = 0xd

.field static final TRANSACTION_isNotificationsInLockTaskModeEnabled:I = 0x8

.field static final TRANSACTION_isProvisionMandatory:I = 0xb

.field static final TRANSACTION_overridePrefs:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 82
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 83
    const-string v0, "com.android.devicelockcontroller.storage.ISetupParametersService"

    invoke-virtual {p0, p0, v0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/devicelockcontroller/storage/ISetupParametersService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 91
    if-nez p0, :cond_4

    .line 92
    const/4 v0, 0x0

    return-object v0

    .line 94
    :cond_4
    const-string v0, "com.android.devicelockcontroller.storage.ISetupParametersService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 95
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/devicelockcontroller/storage/ISetupParametersService;

    if-eqz v1, :cond_14

    .line 96
    move-object v1, v0

    check-cast v1, Lcom/android/devicelockcontroller/storage/ISetupParametersService;

    return-object v1

    .line 98
    :cond_14
    new-instance v1, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 107
    packed-switch p0, :pswitch_data_32

    .line 171
    const/4 v0, 0x0

    return-object v0

    .line 167
    :pswitch_5
    const-string v0, "getSupportUrl"

    return-object v0

    .line 163
    :pswitch_8
    const-string v0, "getTermsAndConditionsUrl"

    return-object v0

    .line 159
    :pswitch_b
    const-string v0, "isInstallingFromUnknownSourcesDisallowed"

    return-object v0

    .line 155
    :pswitch_e
    const-string v0, "getKioskAppProviderName"

    return-object v0

    .line 151
    :pswitch_11
    const-string v0, "isProvisionMandatory"

    return-object v0

    .line 147
    :pswitch_14
    const-string v0, "getProvisioningType"

    return-object v0

    .line 143
    :pswitch_17
    const-string v0, "isDebuggingAllowed"

    return-object v0

    .line 139
    :pswitch_1a
    const-string v0, "isNotificationsInLockTaskModeEnabled"

    return-object v0

    .line 135
    :pswitch_1d
    const-string v0, "getKioskAllowlist"

    return-object v0

    .line 131
    :pswitch_20
    const-string v0, "getOutgoingCallsDisabled"

    return-object v0

    .line 127
    :pswitch_23
    const-string v0, "getKioskPackage"

    return-object v0

    .line 123
    :pswitch_26
    const-string v0, "dump"

    return-object v0

    .line 119
    :pswitch_29
    const-string v0, "clear"

    return-object v0

    .line 115
    :pswitch_2c
    const-string v0, "createPrefs"

    return-object v0

    .line 111
    :pswitch_2f
    const-string v0, "overridePrefs"

    return-object v0

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_2f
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

    .line 102
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 2

    .line 585
    const/16 v0, 0xe

    return v0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 178
    invoke-static {p1}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 182
    const-string v0, "com.android.devicelockcontroller.storage.ISetupParametersService"

    .line 183
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 184
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 186
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 187
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 188
    return v1

    .line 190
    :cond_16
    packed-switch p1, :pswitch_data_d0

    .line 301
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 294
    :pswitch_1e
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getSupportUrl()Ljava/lang/String;

    move-result-object v2

    .line 295
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 296
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 297
    goto/16 :goto_ce

    .line 287
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_2a
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getTermsAndConditionsUrl()Ljava/lang/String;

    move-result-object v2

    .line 288
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 289
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 290
    goto/16 :goto_ce

    .line 280
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_36
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->isInstallingFromUnknownSourcesDisallowed()Z

    move-result v2

    .line 281
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 282
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 283
    goto/16 :goto_ce

    .line 273
    .end local v2    # "_result":Z
    :pswitch_42
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getKioskAppProviderName()Ljava/lang/String;

    move-result-object v2

    .line 274
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 275
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 276
    goto/16 :goto_ce

    .line 266
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_4e
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->isProvisionMandatory()Z

    move-result v2

    .line 267
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 268
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 269
    goto/16 :goto_ce

    .line 259
    .end local v2    # "_result":Z
    :pswitch_5a
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getProvisioningType()I

    move-result v2

    .line 260
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 261
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 262
    goto :goto_ce

    .line 252
    .end local v2    # "_result":I
    :pswitch_65
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->isDebuggingAllowed()Z

    move-result v2

    .line 253
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 254
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 255
    goto :goto_ce

    .line 245
    .end local v2    # "_result":Z
    :pswitch_70
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->isNotificationsInLockTaskModeEnabled()Z

    move-result v2

    .line 246
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 247
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 248
    goto :goto_ce

    .line 238
    .end local v2    # "_result":Z
    :pswitch_7b
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getKioskAllowlist()Ljava/util/List;

    move-result-object v2

    .line 239
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 240
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 241
    goto :goto_ce

    .line 231
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_86
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getOutgoingCallsDisabled()Z

    move-result v2

    .line 232
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 233
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 234
    goto :goto_ce

    .line 224
    .end local v2    # "_result":Z
    :pswitch_91
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->getKioskPackage()Ljava/lang/String;

    move-result-object v2

    .line 225
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 226
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 227
    goto :goto_ce

    .line 218
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_9c
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->dump()V

    .line 219
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 220
    goto :goto_ce

    .line 212
    :pswitch_a3
    invoke-virtual {p0}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->clear()V

    .line 213
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 214
    goto :goto_ce

    .line 204
    :pswitch_aa
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 205
    .local v2, "_arg0":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 206
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->createPrefs(Landroid/os/Bundle;)V

    .line 207
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 208
    goto :goto_ce

    .line 195
    .end local v2    # "_arg0":Landroid/os/Bundle;
    :pswitch_bc
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 196
    .restart local v2    # "_arg0":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 197
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/storage/ISetupParametersService$Stub;->overridePrefs(Landroid/os/Bundle;)V

    .line 198
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 199
    nop

    .line 304
    .end local v2    # "_arg0":Landroid/os/Bundle;
    :goto_ce
    return v1

    nop

    :pswitch_data_d0
    .packed-switch 0x1
        :pswitch_bc
        :pswitch_aa
        :pswitch_a3
        :pswitch_9c
        :pswitch_91
        :pswitch_86
        :pswitch_7b
        :pswitch_70
        :pswitch_65
        :pswitch_5a
        :pswitch_4e
        :pswitch_42
        :pswitch_36
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
