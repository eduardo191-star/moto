.class public abstract Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;
.super Landroid/os/Binder;
.source "IDeviceLockControllerService.java"

# interfaces
.implements Lcom/android/devicelockcontroller/IDeviceLockControllerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/devicelockcontroller/IDeviceLockControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_clearDeviceRestrictions:I = 0x5

.field static final TRANSACTION_getDeviceIdentifier:I = 0x4

.field static final TRANSACTION_isDeviceLocked:I = 0x3

.field static final TRANSACTION_lockDevice:I = 0x1

.field static final TRANSACTION_onAppCrashed:I = 0x9

.field static final TRANSACTION_onUserSetupCompleted:I = 0x8

.field static final TRANSACTION_onUserSwitching:I = 0x6

.field static final TRANSACTION_onUserUnlocked:I = 0x7

.field static final TRANSACTION_unlockDevice:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 73
    const-string v0, "com.android.devicelockcontroller.IDeviceLockControllerService"

    invoke-virtual {p0, p0, v0}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 74
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/android/devicelockcontroller/IDeviceLockControllerService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 81
    if-nez p0, :cond_4

    .line 82
    const/4 v0, 0x0

    return-object v0

    .line 84
    :cond_4
    const-string v0, "com.android.devicelockcontroller.IDeviceLockControllerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 85
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    if-eqz v1, :cond_14

    .line 86
    move-object v1, v0

    check-cast v1, Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    return-object v1

    .line 88
    :cond_14
    new-instance v1, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 97
    packed-switch p0, :pswitch_data_20

    .line 137
    const/4 v0, 0x0

    return-object v0

    .line 133
    :pswitch_5
    const-string v0, "onAppCrashed"

    return-object v0

    .line 129
    :pswitch_8
    const-string v0, "onUserSetupCompleted"

    return-object v0

    .line 125
    :pswitch_b
    const-string v0, "onUserUnlocked"

    return-object v0

    .line 121
    :pswitch_e
    const-string v0, "onUserSwitching"

    return-object v0

    .line 117
    :pswitch_11
    const-string v0, "clearDeviceRestrictions"

    return-object v0

    .line 113
    :pswitch_14
    const-string v0, "getDeviceIdentifier"

    return-object v0

    .line 109
    :pswitch_17
    const-string v0, "isDeviceLocked"

    return-object v0

    .line 105
    :pswitch_1a
    const-string v0, "unlockDevice"

    return-object v0

    .line 101
    :pswitch_1d
    const-string v0, "lockDevice"

    return-object v0

    :pswitch_data_20
    .packed-switch 0x1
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

    .line 92
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 2

    .line 395
    const/16 v0, 0x8

    return v0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 144
    invoke-static {p1}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 148
    const-string v0, "com.android.devicelockcontroller.IDeviceLockControllerService"

    .line 149
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 150
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 152
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 153
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 154
    return v1

    .line 156
    :cond_16
    packed-switch p1, :pswitch_data_ac

    .line 234
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 225
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 227
    .local v2, "_arg0":Z
    sget-object v3, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/RemoteCallback;

    .line 228
    .local v3, "_arg1":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 229
    invoke-virtual {p0, v2, v3}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->onAppCrashed(ZLandroid/os/RemoteCallback;)V

    .line 230
    goto/16 :goto_aa

    .line 217
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Landroid/os/RemoteCallback;
    :pswitch_32
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 218
    .local v2, "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 219
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->onUserSetupCompleted(Landroid/os/RemoteCallback;)V

    .line 220
    goto :goto_aa

    .line 209
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_41
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 210
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 211
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->onUserUnlocked(Landroid/os/RemoteCallback;)V

    .line 212
    goto :goto_aa

    .line 201
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_50
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 202
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 203
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->onUserSwitching(Landroid/os/RemoteCallback;)V

    .line 204
    goto :goto_aa

    .line 193
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_5f
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 194
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 195
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->clearDeviceRestrictions(Landroid/os/RemoteCallback;)V

    .line 196
    goto :goto_aa

    .line 185
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_6e
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 186
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 187
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->getDeviceIdentifier(Landroid/os/RemoteCallback;)V

    .line 188
    goto :goto_aa

    .line 177
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_7d
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 178
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 179
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->isDeviceLocked(Landroid/os/RemoteCallback;)V

    .line 180
    goto :goto_aa

    .line 169
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_8c
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 170
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 171
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->unlockDevice(Landroid/os/RemoteCallback;)V

    .line 172
    goto :goto_aa

    .line 161
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :pswitch_9b
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 162
    .restart local v2    # "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 163
    invoke-virtual {p0, v2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->lockDevice(Landroid/os/RemoteCallback;)V

    .line 164
    nop

    .line 237
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :goto_aa
    return v1

    nop

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_9b
        :pswitch_8c
        :pswitch_7d
        :pswitch_6e
        :pswitch_5f
        :pswitch_50
        :pswitch_41
        :pswitch_32
        :pswitch_1e
    .end packed-switch
.end method
