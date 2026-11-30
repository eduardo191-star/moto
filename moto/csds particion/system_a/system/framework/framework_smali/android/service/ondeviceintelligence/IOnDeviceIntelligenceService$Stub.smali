.class public abstract Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;
.super Landroid/os/Binder;
.source "IOnDeviceIntelligenceService.java"

# interfaces
.implements Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getFeature:I = 0x2

.field static final blacklist TRANSACTION_getFeatureDetails:I = 0x4

.field static final blacklist TRANSACTION_getReadOnlyFeatureFileDescriptorMap:I = 0x6

.field static final blacklist TRANSACTION_getReadOnlyFileDescriptor:I = 0x5

.field static final blacklist TRANSACTION_getVersion:I = 0x1

.field static final blacklist TRANSACTION_listFeatures:I = 0x3

.field static final blacklist TRANSACTION_notifyInferenceServiceConnected:I = 0x9

.field static final blacklist TRANSACTION_notifyInferenceServiceDisconnected:I = 0xa

.field static final blacklist TRANSACTION_ready:I = 0xb

.field static final blacklist TRANSACTION_registerRemoteServices:I = 0x8

.field static final blacklist TRANSACTION_requestFeatureDownload:I = 0x7


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    const-string v0, "android.service.ondeviceintelligence.IOnDeviceIntelligenceService"

    invoke-virtual {p0, p0, v0}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_4

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_4
    const-string v0, "android.service.ondeviceintelligence.IOnDeviceIntelligenceService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService;

    if-eqz v1, :cond_14

    .line 74
    move-object v1, v0

    check-cast v1, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService;

    return-object v1

    .line 76
    :cond_14
    new-instance v1, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 85
    packed-switch p0, :pswitch_data_2e

    .line 133
    const/4 v0, 0x0

    return-object v0

    .line 129
    :pswitch_5
    const-string/jumbo v0, "ready"

    return-object v0

    .line 125
    :pswitch_9
    const-string/jumbo v0, "notifyInferenceServiceDisconnected"

    return-object v0

    .line 121
    :pswitch_d
    const-string/jumbo v0, "notifyInferenceServiceConnected"

    return-object v0

    .line 117
    :pswitch_11
    const-string/jumbo v0, "registerRemoteServices"

    return-object v0

    .line 113
    :pswitch_15
    const-string/jumbo v0, "requestFeatureDownload"

    return-object v0

    .line 109
    :pswitch_19
    const-string v0, "getReadOnlyFeatureFileDescriptorMap"

    return-object v0

    .line 105
    :pswitch_1c
    const-string v0, "getReadOnlyFileDescriptor"

    return-object v0

    .line 101
    :pswitch_1f
    const-string v0, "getFeatureDetails"

    return-object v0

    .line 97
    :pswitch_22
    const-string/jumbo v0, "listFeatures"

    return-object v0

    .line 93
    :pswitch_26
    const-string v0, "getFeature"

    return-object v0

    .line 89
    :pswitch_29
    const-string/jumbo v0, "getVersion"

    return-object v0

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_29
        :pswitch_26
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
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

    .line 80
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 429
    const/16 v0, 0xa

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 140
    invoke-static {p1}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 144
    const-string v0, "android.service.ondeviceintelligence.IOnDeviceIntelligenceService"

    .line 145
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 146
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 148
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 149
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 150
    return v1

    .line 152
    :cond_16
    packed-switch p1, :pswitch_data_e0

    .line 255
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 250
    :pswitch_1e
    invoke-virtual {p0}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->ready()V

    .line 251
    goto/16 :goto_df

    .line 245
    :pswitch_23
    invoke-virtual {p0}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->notifyInferenceServiceDisconnected()V

    .line 246
    goto/16 :goto_df

    .line 240
    :pswitch_28
    invoke-virtual {p0}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->notifyInferenceServiceConnected()V

    .line 241
    goto/16 :goto_df

    .line 233
    :pswitch_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/service/ondeviceintelligence/IRemoteProcessingService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/ondeviceintelligence/IRemoteProcessingService;

    move-result-object v2

    .line 234
    .local v2, "_arg0":Landroid/service/ondeviceintelligence/IRemoteProcessingService;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 235
    invoke-virtual {p0, v2}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->registerRemoteServices(Landroid/service/ondeviceintelligence/IRemoteProcessingService;)V

    .line 236
    goto/16 :goto_df

    .line 219
    .end local v2    # "_arg0":Landroid/service/ondeviceintelligence/IRemoteProcessingService;
    :pswitch_3d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 221
    .local v2, "_arg0":I
    sget-object v3, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ondeviceintelligence/Feature;

    .line 223
    .local v3, "_arg1":Landroid/app/ondeviceintelligence/Feature;
    sget-object v4, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/infra/AndroidFuture;

    .line 225
    .local v4, "_arg2":Lcom/android/internal/infra/AndroidFuture;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/app/ondeviceintelligence/IDownloadCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IDownloadCallback;

    move-result-object v5

    .line 226
    .local v5, "_arg3":Landroid/app/ondeviceintelligence/IDownloadCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->requestFeatureDownload(ILandroid/app/ondeviceintelligence/Feature;Lcom/android/internal/infra/AndroidFuture;Landroid/app/ondeviceintelligence/IDownloadCallback;)V

    .line 228
    goto/16 :goto_df

    .line 209
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    .end local v4    # "_arg2":Lcom/android/internal/infra/AndroidFuture;
    .end local v5    # "_arg3":Landroid/app/ondeviceintelligence/IDownloadCallback;
    :pswitch_61
    sget-object v2, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ondeviceintelligence/Feature;

    .line 211
    .local v2, "_arg0":Landroid/app/ondeviceintelligence/Feature;
    sget-object v3, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/RemoteCallback;

    .line 212
    .local v3, "_arg1":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 213
    invoke-virtual {p0, v2, v3}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getReadOnlyFeatureFileDescriptorMap(Landroid/app/ondeviceintelligence/Feature;Landroid/os/RemoteCallback;)V

    .line 214
    goto :goto_df

    .line 199
    .end local v2    # "_arg0":Landroid/app/ondeviceintelligence/Feature;
    .end local v3    # "_arg1":Landroid/os/RemoteCallback;
    :pswitch_78
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 201
    .local v2, "_arg0":Ljava/lang/String;
    sget-object v3, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/infra/AndroidFuture;

    .line 202
    .local v3, "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/os/ParcelFileDescriptor;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 203
    invoke-virtual {p0, v2, v3}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getReadOnlyFileDescriptor(Ljava/lang/String;Lcom/android/internal/infra/AndroidFuture;)V

    .line 204
    goto :goto_df

    .line 187
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/os/ParcelFileDescriptor;>;"
    :pswitch_8b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 189
    .local v2, "_arg0":I
    sget-object v3, Landroid/app/ondeviceintelligence/Feature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ondeviceintelligence/Feature;

    .line 191
    .local v3, "_arg1":Landroid/app/ondeviceintelligence/Feature;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/app/ondeviceintelligence/IFeatureDetailsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;

    move-result-object v4

    .line 192
    .local v4, "_arg2":Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 193
    invoke-virtual {p0, v2, v3, v4}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getFeatureDetails(ILandroid/app/ondeviceintelligence/Feature;Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;)V

    .line 194
    goto :goto_df

    .line 177
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/app/ondeviceintelligence/Feature;
    .end local v4    # "_arg2":Landroid/app/ondeviceintelligence/IFeatureDetailsCallback;
    :pswitch_a6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 179
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/app/ondeviceintelligence/IListFeaturesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IListFeaturesCallback;

    move-result-object v3

    .line 180
    .local v3, "_arg1":Landroid/app/ondeviceintelligence/IListFeaturesCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 181
    invoke-virtual {p0, v2, v3}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->listFeatures(ILandroid/app/ondeviceintelligence/IListFeaturesCallback;)V

    .line 182
    goto :goto_df

    .line 165
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/app/ondeviceintelligence/IListFeaturesCallback;
    :pswitch_b9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 167
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 169
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/app/ondeviceintelligence/IFeatureCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IFeatureCallback;

    move-result-object v4

    .line 170
    .local v4, "_arg2":Landroid/app/ondeviceintelligence/IFeatureCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 171
    invoke-virtual {p0, v2, v3, v4}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getFeature(IILandroid/app/ondeviceintelligence/IFeatureCallback;)V

    .line 172
    goto :goto_df

    .line 157
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/app/ondeviceintelligence/IFeatureCallback;
    :pswitch_d0
    sget-object v2, Landroid/os/RemoteCallback;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallback;

    .line 158
    .local v2, "_arg0":Landroid/os/RemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 159
    invoke-virtual {p0, v2}, Landroid/service/ondeviceintelligence/IOnDeviceIntelligenceService$Stub;->getVersion(Landroid/os/RemoteCallback;)V

    .line 160
    nop

    .line 258
    .end local v2    # "_arg0":Landroid/os/RemoteCallback;
    :goto_df
    return v1

    :pswitch_data_e0
    .packed-switch 0x1
        :pswitch_d0
        :pswitch_b9
        :pswitch_a6
        :pswitch_8b
        :pswitch_78
        :pswitch_61
        :pswitch_3d
        :pswitch_2d
        :pswitch_28
        :pswitch_23
        :pswitch_1e
    .end packed-switch
.end method
