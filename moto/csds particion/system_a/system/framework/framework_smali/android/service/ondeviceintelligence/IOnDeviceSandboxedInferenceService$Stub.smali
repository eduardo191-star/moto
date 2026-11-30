.class public abstract Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;
.super Landroid/os/Binder;
.source "IOnDeviceSandboxedInferenceService.java"

# interfaces
.implements Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_processRequest:I = 0x3

.field static final blacklist TRANSACTION_processRequestStreaming:I = 0x4

.field static final blacklist TRANSACTION_registerRemoteStorageService:I = 0x1

.field static final blacklist TRANSACTION_requestTokenInfo:I = 0x2

.field static final blacklist TRANSACTION_updateProcessingState:I = 0x5


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 43
    const-string v0, "android.service.ondeviceintelligence.IOnDeviceSandboxedInferenceService"

    invoke-virtual {p0, p0, v0}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 44
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 51
    if-nez p0, :cond_4

    .line 52
    const/4 v0, 0x0

    return-object v0

    .line 54
    :cond_4
    const-string v0, "android.service.ondeviceintelligence.IOnDeviceSandboxedInferenceService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 55
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService;

    if-eqz v1, :cond_14

    .line 56
    move-object v1, v0

    check-cast v1, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService;

    return-object v1

    .line 58
    :cond_14
    new-instance v1, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 67
    packed-switch p0, :pswitch_data_1a

    .line 91
    const/4 v0, 0x0

    return-object v0

    .line 87
    :pswitch_5
    const-string/jumbo v0, "updateProcessingState"

    return-object v0

    .line 83
    :pswitch_9
    const-string/jumbo v0, "processRequestStreaming"

    return-object v0

    .line 79
    :pswitch_d
    const-string/jumbo v0, "processRequest"

    return-object v0

    .line 75
    :pswitch_11
    const-string/jumbo v0, "requestTokenInfo"

    return-object v0

    .line 71
    :pswitch_15
    const-string/jumbo v0, "registerRemoteStorageService"

    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_15
        :pswitch_11
        :pswitch_d
        :pswitch_9
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 62
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 297
    const/4 v0, 0x4

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 98
    invoke-static {p1}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 26
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    move-object/from16 v8, p0

    move/from16 v9, p1

    move-object/from16 v10, p2

    const-string v11, "android.service.ondeviceintelligence.IOnDeviceSandboxedInferenceService"

    .line 103
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt v9, v12, :cond_13

    const v0, 0xffffff

    if-gt v9, v0, :cond_13

    .line 104
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 106
    :cond_13
    const v0, 0x5f4e5446

    if-ne v9, v0, :cond_1e

    .line 107
    move-object/from16 v13, p3

    invoke-virtual {v13, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    return v12

    .line 110
    :cond_1e
    move-object/from16 v13, p3

    packed-switch v9, :pswitch_data_128

    .line 190
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 181
    :pswitch_28
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    .line 183
    .local v0, "_arg0":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/service/ondeviceintelligence/IProcessingUpdateStatusCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/ondeviceintelligence/IProcessingUpdateStatusCallback;

    move-result-object v1

    .line 184
    .local v1, "_arg1":Landroid/service/ondeviceintelligence/IProcessingUpdateStatusCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 185
    invoke-virtual {v8, v0, v1}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->updateProcessingState(Landroid/os/Bundle;Landroid/service/ondeviceintelligence/IProcessingUpdateStatusCallback;)V

    .line 186
    goto/16 :goto_126

    .line 161
    .end local v0    # "_arg0":Landroid/os/Bundle;
    .end local v1    # "_arg1":Landroid/service/ondeviceintelligence/IProcessingUpdateStatusCallback;
    :pswitch_40
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 163
    .local v14, "_arg0":I
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/app/ondeviceintelligence/Feature;

    .line 165
    .local v15, "_arg1":Landroid/app/ondeviceintelligence/Feature;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/os/Bundle;

    .line 167
    .local v16, "_arg2":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 169
    .local v17, "_arg3":I
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/android/internal/infra/AndroidFuture;

    .line 171
    .local v18, "_arg4":Lcom/android/internal/infra/AndroidFuture;
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/android/internal/infra/AndroidFuture;

    .line 173
    .local v19, "_arg5":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/IStreamingResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IStreamingResponseCallback;

    move-result-object v20

    .line 174
    .local v20, "_arg6":Landroid/app/ondeviceintelligence/IStreamingResponseCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 175
    move-object/from16 v0, p0

    move v1, v14

    move-object v2, v15

    move-object/from16 v3, v16

    move/from16 v4, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->processRequestStreaming(ILandroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;ILcom/android/internal/infra/AndroidFuture;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IStreamingResponseCallback;)V

    .line 176
    goto/16 :goto_126

    .line 141
    .end local v14    # "_arg0":I
    .end local v15    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    .end local v16    # "_arg2":Landroid/os/Bundle;
    .end local v17    # "_arg3":I
    .end local v18    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    .end local v19    # "_arg5":Lcom/android/internal/infra/AndroidFuture;
    .end local v20    # "_arg6":Landroid/app/ondeviceintelligence/IStreamingResponseCallback;
    :pswitch_8d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 143
    .restart local v14    # "_arg0":I
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/app/ondeviceintelligence/Feature;

    .line 145
    .restart local v15    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/os/Bundle;

    .line 147
    .restart local v16    # "_arg2":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 149
    .restart local v17    # "_arg3":I
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/android/internal/infra/AndroidFuture;

    .line 151
    .restart local v18    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/android/internal/infra/AndroidFuture;

    .line 153
    .restart local v19    # "_arg5":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/IResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IResponseCallback;

    move-result-object v20

    .line 154
    .local v20, "_arg6":Landroid/app/ondeviceintelligence/IResponseCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 155
    move-object/from16 v0, p0

    move v1, v14

    move-object v2, v15

    move-object/from16 v3, v16

    move/from16 v4, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->processRequest(ILandroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;ILcom/android/internal/infra/AndroidFuture;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IResponseCallback;)V

    .line 156
    goto :goto_126

    .line 125
    .end local v14    # "_arg0":I
    .end local v15    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    .end local v16    # "_arg2":Landroid/os/Bundle;
    .end local v17    # "_arg3":I
    .end local v18    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    .end local v19    # "_arg5":Lcom/android/internal/infra/AndroidFuture;
    .end local v20    # "_arg6":Landroid/app/ondeviceintelligence/IResponseCallback;
    :pswitch_d9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 127
    .local v6, "_arg0":I
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/app/ondeviceintelligence/Feature;

    .line 129
    .local v7, "_arg1":Landroid/app/ondeviceintelligence/Feature;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/os/Bundle;

    .line 131
    .local v14, "_arg2":Landroid/os/Bundle;
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/internal/infra/AndroidFuture;

    .line 133
    .local v15, "_arg3":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/ITokenInfoCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/ITokenInfoCallback;

    move-result-object v16

    .line 134
    .local v16, "_arg4":Landroid/app/ondeviceintelligence/ITokenInfoCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 135
    move-object/from16 v0, p0

    move v1, v6

    move-object v2, v7

    move-object v3, v14

    move-object v4, v15

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->requestTokenInfo(ILandroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/ITokenInfoCallback;)V

    .line 136
    goto :goto_126

    .line 115
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    .end local v14    # "_arg2":Landroid/os/Bundle;
    .end local v15    # "_arg3":Lcom/android/internal/infra/AndroidFuture;
    .end local v16    # "_arg4":Landroid/app/ondeviceintelligence/ITokenInfoCallback;
    :pswitch_10f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/service/ondeviceintelligence/IRemoteStorageService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/ondeviceintelligence/IRemoteStorageService;

    move-result-object v0

    .line 117
    .local v0, "_arg0":Landroid/service/ondeviceintelligence/IRemoteStorageService;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IRemoteCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IRemoteCallback;

    move-result-object v1

    .line 118
    .local v1, "_arg1":Landroid/os/IRemoteCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 119
    invoke-virtual {v8, v0, v1}, Landroid/service/ondeviceintelligence/IOnDeviceSandboxedInferenceService$Stub;->registerRemoteStorageService(Landroid/service/ondeviceintelligence/IRemoteStorageService;Landroid/os/IRemoteCallback;)V

    .line 120
    nop

    .line 193
    .end local v0    # "_arg0":Landroid/service/ondeviceintelligence/IRemoteStorageService;
    .end local v1    # "_arg1":Landroid/os/IRemoteCallback;
    :goto_126
    return v12

    nop

    :pswitch_data_128
    .packed-switch 0x1
        :pswitch_10f
        :pswitch_d9
        :pswitch_8d
        :pswitch_40
        :pswitch_28
    .end packed-switch
.end method
