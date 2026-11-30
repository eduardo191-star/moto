.class public abstract Landroid/system/virtualizationservice/IVirtualizationService$Stub;
.super Landroid/os/Binder;
.source "IVirtualizationService.java"

# interfaces
.implements Landroid/system/virtualizationservice/IVirtualizationService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationservice/IVirtualizationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationservice/IVirtualizationService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_allocateInstanceId:I = 0x2

.field static final blacklist TRANSACTION_claimVmInstance:I = 0xd

.field static final blacklist TRANSACTION_createOrUpdateIdsigFile:I = 0x4

.field static final blacklist TRANSACTION_createVm:I = 0x1

.field static final blacklist TRANSACTION_debugListVms:I = 0x5

.field static final blacklist TRANSACTION_enableTestAttestation:I = 0x9

.field static final blacklist TRANSACTION_getAssignableDevices:I = 0x6

.field static final blacklist TRANSACTION_getSupportedOSList:I = 0x7

.field static final blacklist TRANSACTION_initializeWritablePartition:I = 0x3

.field static final blacklist TRANSACTION_isFeatureEnabled:I = 0x8

.field static final blacklist TRANSACTION_isRemoteAttestationSupported:I = 0xa

.field static final blacklist TRANSACTION_isUpdatableVmSupported:I = 0xb

.field static final blacklist TRANSACTION_removeVmInstance:I = 0xc


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 117
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 118
    const-string v0, "android.system.virtualizationservice.IVirtualizationService"

    invoke-virtual {p0, p0, v0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 119
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationservice/IVirtualizationService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 126
    if-nez p0, :cond_4

    .line 127
    const/4 v0, 0x0

    return-object v0

    .line 129
    :cond_4
    const-string v0, "android.system.virtualizationservice.IVirtualizationService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 130
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/system/virtualizationservice/IVirtualizationService;

    if-eqz v1, :cond_14

    .line 131
    move-object v1, v0

    check-cast v1, Landroid/system/virtualizationservice/IVirtualizationService;

    return-object v1

    .line 133
    :cond_14
    new-instance v1, Landroid/system/virtualizationservice/IVirtualizationService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 137
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 12
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 141
    const-string v0, "android.system.virtualizationservice.IVirtualizationService"

    .line 142
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 143
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 145
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 146
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 147
    return v1

    .line 149
    :cond_16
    const-class v2, [B

    const/16 v3, 0x40

    packed-switch p1, :pswitch_data_114

    .line 269
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 261
    :pswitch_22
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 262
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 263
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->claimVmInstance([B)V

    .line 264
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 265
    goto/16 :goto_113

    .line 252
    .end local v2    # "_arg0":[B
    :pswitch_37
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 253
    .restart local v2    # "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 254
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->removeVmInstance([B)V

    .line 255
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 256
    goto/16 :goto_113

    .line 244
    .end local v2    # "_arg0":[B
    :pswitch_4c
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->isUpdatableVmSupported()Z

    move-result v2

    .line 245
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 246
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 247
    goto/16 :goto_113

    .line 237
    .end local v2    # "_result":Z
    :pswitch_58
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->isRemoteAttestationSupported()Z

    move-result v2

    .line 238
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 239
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 240
    goto/16 :goto_113

    .line 231
    .end local v2    # "_result":Z
    :pswitch_64
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->enableTestAttestation()V

    .line 232
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 233
    goto/16 :goto_113

    .line 222
    :pswitch_6c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 223
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 224
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->isFeatureEnabled(Ljava/lang/String;)Z

    move-result v3

    .line 225
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 226
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 227
    goto/16 :goto_113

    .line 214
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_7f
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->getSupportedOSList()[Ljava/lang/String;

    move-result-object v2

    .line 215
    .local v2, "_result":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 216
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 217
    goto/16 :goto_113

    .line 207
    .end local v2    # "_result":[Ljava/lang/String;
    :pswitch_8b
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->getAssignableDevices()[Landroid/system/virtualizationservice/AssignableDevice;

    move-result-object v2

    .line 208
    .local v2, "_result":[Landroid/system/virtualizationservice/AssignableDevice;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 209
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 210
    goto/16 :goto_113

    .line 200
    .end local v2    # "_result":[Landroid/system/virtualizationservice/AssignableDevice;
    :pswitch_97
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->debugListVms()[Landroid/system/virtualizationservice/VirtualMachineDebugInfo;

    move-result-object v2

    .line 201
    .local v2, "_result":[Landroid/system/virtualizationservice/VirtualMachineDebugInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 202
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 203
    goto :goto_113

    .line 190
    .end local v2    # "_result":[Landroid/system/virtualizationservice/VirtualMachineDebugInfo;
    :pswitch_a2
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 192
    .local v2, "_arg0":Landroid/os/ParcelFileDescriptor;
    sget-object v3, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .line 193
    .local v3, "_arg1":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 194
    invoke-virtual {p0, v2, v3}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->createOrUpdateIdsigFile(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)V

    .line 195
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    goto :goto_113

    .line 177
    .end local v2    # "_arg0":Landroid/os/ParcelFileDescriptor;
    .end local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    :pswitch_bc
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 179
    .restart local v2    # "_arg0":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 181
    .local v3, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 182
    .local v5, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 183
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->initializeWritablePartition(Landroid/os/ParcelFileDescriptor;JI)V

    .line 184
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 185
    goto :goto_113

    .line 169
    .end local v2    # "_arg0":Landroid/os/ParcelFileDescriptor;
    .end local v3    # "_arg1":J
    .end local v5    # "_arg2":I
    :pswitch_d6
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->allocateInstanceId()[B

    move-result-object v2

    .line 170
    .local v2, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 171
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p3, v2, v1, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 172
    goto :goto_113

    .line 154
    .end local v2    # "_result":[B
    :pswitch_e5
    sget-object v2, Landroid/system/virtualizationservice/VirtualMachineConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualizationservice/VirtualMachineConfig;

    .line 156
    .local v2, "_arg0":Landroid/system/virtualizationservice/VirtualMachineConfig;
    sget-object v3, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .line 158
    .local v3, "_arg1":Landroid/os/ParcelFileDescriptor;
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelFileDescriptor;

    .line 160
    .local v4, "_arg2":Landroid/os/ParcelFileDescriptor;
    sget-object v5, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/ParcelFileDescriptor;

    .line 161
    .local v5, "_arg3":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 162
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/system/virtualizationservice/IVirtualizationService$Stub;->createVm(Landroid/system/virtualizationservice/VirtualMachineConfig;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v6

    .line 163
    .local v6, "_result":Landroid/system/virtualizationservice/IVirtualMachine;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 164
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 165
    nop

    .line 272
    .end local v2    # "_arg0":Landroid/system/virtualizationservice/VirtualMachineConfig;
    .end local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    .end local v4    # "_arg2":Landroid/os/ParcelFileDescriptor;
    .end local v5    # "_arg3":Landroid/os/ParcelFileDescriptor;
    .end local v6    # "_result":Landroid/system/virtualizationservice/IVirtualMachine;
    :goto_113
    return v1

    :pswitch_data_114
    .packed-switch 0x1
        :pswitch_e5
        :pswitch_d6
        :pswitch_bc
        :pswitch_a2
        :pswitch_97
        :pswitch_8b
        :pswitch_7f
        :pswitch_6c
        :pswitch_64
        :pswitch_58
        :pswitch_4c
        :pswitch_37
        :pswitch_22
    .end packed-switch
.end method
