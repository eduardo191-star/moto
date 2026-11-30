.class public abstract Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;
.super Landroid/os/Binder;
.source "IOnDeviceIntelligenceManager.java"

# interfaces
.implements Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getFeature:I = 0x3

.field static final blacklist TRANSACTION_getFeatureDetails:I = 0x5

.field static final blacklist TRANSACTION_getLatestInferenceInfo:I = 0xb

.field static final blacklist TRANSACTION_getRemoteServicePackageName:I = 0xa

.field static final blacklist TRANSACTION_getVersion:I = 0x2

.field static final blacklist TRANSACTION_listFeatures:I = 0x4

.field static final blacklist TRANSACTION_processRequest:I = 0x8

.field static final blacklist TRANSACTION_processRequestStreaming:I = 0x9

.field static final blacklist TRANSACTION_requestFeatureDownload:I = 0x6

.field static final blacklist TRANSACTION_requestTokenInfo:I = 0x7


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 60
    const-string v0, "android.app.ondeviceintelligence.IOnDeviceIntelligenceManager"

    invoke-virtual {p0, p0, v0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 61
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 68
    if-nez p0, :cond_4

    .line 69
    const/4 v0, 0x0

    return-object v0

    .line 71
    :cond_4
    const-string v0, "android.app.ondeviceintelligence.IOnDeviceIntelligenceManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 72
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;

    if-eqz v1, :cond_14

    .line 73
    move-object v1, v0

    check-cast v1, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;

    return-object v1

    .line 75
    :cond_14
    new-instance v1, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 84
    packed-switch p0, :pswitch_data_28

    .line 128
    const/4 v0, 0x0

    return-object v0

    .line 124
    :pswitch_5
    const-string v0, "getLatestInferenceInfo"

    return-object v0

    .line 120
    :pswitch_8
    const-string v0, "getRemoteServicePackageName"

    return-object v0

    .line 116
    :pswitch_b
    const-string/jumbo v0, "processRequestStreaming"

    return-object v0

    .line 112
    :pswitch_f
    const-string/jumbo v0, "processRequest"

    return-object v0

    .line 108
    :pswitch_13
    const-string/jumbo v0, "requestTokenInfo"

    return-object v0

    .line 104
    :pswitch_17
    const-string/jumbo v0, "requestFeatureDownload"

    return-object v0

    .line 100
    :pswitch_1b
    const-string v0, "getFeatureDetails"

    return-object v0

    .line 96
    :pswitch_1e
    const-string/jumbo v0, "listFeatures"

    return-object v0

    .line 92
    :pswitch_22
    const-string v0, "getFeature"

    return-object v0

    .line 88
    :pswitch_25
    const-string v0, "getVersion"

    return-object v0

    :pswitch_data_28
    .packed-switch 0x2
        :pswitch_25
        :pswitch_22
        :pswitch_1e
        :pswitch_1b
        :pswitch_17
        :pswitch_13
        :pswitch_f
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 79
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 480
    const/16 v0, 0xa

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 135
    invoke-static {p1}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 24
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 139
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    const-string v11, "android.app.ondeviceintelligence.IOnDeviceIntelligenceManager"

    .line 140
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt v8, v12, :cond_15

    const v0, 0xffffff

    if-gt v8, v0, :cond_15

    .line 141
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 143
    :cond_15
    const v0, 0x5f4e5446

    if-ne v8, v0, :cond_1e

    .line 144
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 145
    return v12

    .line 147
    :cond_1e
    packed-switch v8, :pswitch_data_178

    .line 274
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 265
    :pswitch_26
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 266
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 267
    invoke-virtual {v7, v0, v1}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getLatestInferenceInfo(J)Ljava/util/List;

    move-result-object v2

    .line 268
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/app/ondeviceintelligence/InferenceInfo;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 269
    invoke-virtual {v10, v2, v12}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 270
    goto/16 :goto_176

    .line 257
    .end local v0    # "_arg0":J
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/app/ondeviceintelligence/InferenceInfo;>;"
    :pswitch_39
    invoke-virtual/range {p0 .. p0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getRemoteServicePackageName()Ljava/lang/String;

    move-result-object v0

    .line 258
    .local v0, "_result":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 259
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 260
    goto/16 :goto_176

    .line 239
    .end local v0    # "_result":Ljava/lang/String;
    :pswitch_45
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/app/ondeviceintelligence/Feature;

    .line 241
    .local v13, "_arg0":Landroid/app/ondeviceintelligence/Feature;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/os/Bundle;

    .line 243
    .local v14, "_arg1":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 245
    .local v15, "_arg2":I
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/android/internal/infra/AndroidFuture;

    .line 247
    .local v16, "_arg3":Lcom/android/internal/infra/AndroidFuture;
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/android/internal/infra/AndroidFuture;

    .line 249
    .local v17, "_arg4":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/IStreamingResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IStreamingResponseCallback;

    move-result-object v18

    .line 250
    .local v18, "_arg5":Landroid/app/ondeviceintelligence/IStreamingResponseCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 251
    move-object/from16 v0, p0

    move-object v1, v13

    move-object v2, v14

    move v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->processRequestStreaming(Landroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;ILcom/android/internal/infra/AndroidFuture;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IStreamingResponseCallback;)V

    .line 252
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 253
    goto/16 :goto_176

    .line 220
    .end local v13    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v14    # "_arg1":Landroid/os/Bundle;
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":Lcom/android/internal/infra/AndroidFuture;
    .end local v17    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    .end local v18    # "_arg5":Landroid/app/ondeviceintelligence/IStreamingResponseCallback;
    :pswitch_8d
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/app/ondeviceintelligence/Feature;

    .line 222
    .restart local v13    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/os/Bundle;

    .line 224
    .restart local v14    # "_arg1":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 226
    .restart local v15    # "_arg2":I
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/android/internal/infra/AndroidFuture;

    .line 228
    .restart local v16    # "_arg3":Lcom/android/internal/infra/AndroidFuture;
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/android/internal/infra/AndroidFuture;

    .line 230
    .restart local v17    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/IResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IResponseCallback;

    move-result-object v18

    .line 231
    .local v18, "_arg5":Landroid/app/ondeviceintelligence/IResponseCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 232
    move-object/from16 v0, p0

    move-object v1, v13

    move-object v2, v14

    move v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->processRequest(Landroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;ILcom/android/internal/infra/AndroidFuture;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IResponseCallback;)V

    .line 233
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 234
    goto/16 :goto_176

    .line 205
    .end local v13    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v14    # "_arg1":Landroid/os/Bundle;
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":Lcom/android/internal/infra/AndroidFuture;
    .end local v17    # "_arg4":Lcom/android/internal/infra/AndroidFuture;
    .end local v18    # "_arg5":Landroid/app/ondeviceintelligence/IResponseCallback;
    :pswitch_d5
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ondeviceintelligence/Feature;

    .line 207
    .local v0, "_arg0":Landroid/app/ondeviceintelligence/Feature;
    sget-object v1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    .line 209
    .local v1, "_arg1":Landroid/os/Bundle;
    sget-object v2, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/infra/AndroidFuture;

    .line 211
    .local v2, "_arg2":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/app/ondeviceintelligence/ITokenInfoCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/ITokenInfoCallback;

    move-result-object v3

    .line 212
    .local v3, "_arg3":Landroid/app/ondeviceintelligence/ITokenInfoCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 213
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->requestTokenInfo(Landroid/app/ondeviceintelligence/Feature;Landroid/os/Bundle;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/ITokenInfoCallback;)V

    .line 214
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 215
    goto/16 :goto_176

    .line 192
    .end local v0    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v1    # "_arg1":Landroid/os/Bundle;
    .end local v2    # "_arg2":Lcom/android/internal/infra/AndroidFuture;
    .end local v3    # "_arg3":Landroid/app/ondeviceintelligence/ITokenInfoCallback;
    :pswitch_100
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ondeviceintelligence/Feature;

    .line 194
    .restart local v0    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    sget-object v1, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/infra/AndroidFuture;

    .line 196
    .local v1, "_arg1":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/app/ondeviceintelligence/IDownloadCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IDownloadCallback;

    move-result-object v2

    .line 197
    .local v2, "_arg2":Landroid/app/ondeviceintelligence/IDownloadCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 198
    invoke-virtual {v7, v0, v1, v2}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->requestFeatureDownload(Landroid/app/ondeviceintelligence/Feature;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IDownloadCallback;)V

    .line 199
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 200
    goto :goto_176

    .line 181
    .end local v0    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v1    # "_arg1":Lcom/android/internal/infra/AndroidFuture;
    .end local v2    # "_arg2":Landroid/app/ondeviceintelligence/IDownloadCallback;
    :pswitch_122
    sget-object v0, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ondeviceintelligence/Feature;

    .line 183
    .restart local v0    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/app/ondeviceintelligence/IFeatureDetailsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;

    move-result-object v1

    .line 184
    .local v1, "_arg1":Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 185
    invoke-virtual {v7, v0, v1}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getFeatureDetails(Landroid/app/ondeviceintelligence/Feature;Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;)V

    .line 186
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 187
    goto :goto_176

    .line 172
    .end local v0    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v1    # "_arg1":Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;
    :pswitch_13c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/ondeviceintelligence/IListFeaturesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IListFeaturesCallback;

    move-result-object v0

    .line 173
    .local v0, "_arg0":Landroid/app/ondeviceintelligence/IListFeaturesCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 174
    invoke-virtual {v7, v0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->listFeatures(Landroid/app/ondeviceintelligence/IListFeaturesCallback;)V

    .line 175
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    goto :goto_176

    .line 161
    .end local v0    # "_arg0":Landroid/app/ondeviceintelligence/IListFeaturesCallback;
    :pswitch_14e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 163
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/app/ondeviceintelligence/IFeatureCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IFeatureCallback;

    move-result-object v1

    .line 164
    .local v1, "_arg1":Landroid/app/ondeviceintelligence/IFeatureCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 165
    invoke-virtual {v7, v0, v1}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getFeature(ILandroid/app/ondeviceintelligence/IFeatureCallback;)V

    .line 166
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 167
    goto :goto_176

    .line 152
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/app/ondeviceintelligence/IFeatureCallback;
    :pswitch_164
    sget-object v0, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallback;

    .line 153
    .local v0, "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 154
    invoke-virtual {v7, v0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->getVersion(Landroid/os/RemoteCallback;)V

    .line 155
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 156
    nop

    .line 277
    .end local v0    # "_arg0":Landroid/os/RemoteCallback;
    :goto_176
    return v12

    nop

    :pswitch_data_178
    .packed-switch 0x2
        :pswitch_164
        :pswitch_14e
        :pswitch_13c
        :pswitch_122
        :pswitch_100
        :pswitch_d5
        :pswitch_8d
        :pswitch_45
        :pswitch_39
        :pswitch_26
    .end packed-switch
.end method
