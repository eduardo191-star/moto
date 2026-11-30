.class public abstract Landroid/adservices/common/IAdServicesCommonService$Stub;
.super Landroid/os/Binder;
.source "IAdServicesCommonService.java"

# interfaces
.implements Landroid/adservices/common/IAdServicesCommonService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/adservices/common/IAdServicesCommonService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/adservices/common/IAdServicesCommonService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_enableAdServices:I = 0x3

.field static final blacklist TRANSACTION_getAdServicesCommonStates:I = 0x5

.field static final blacklist TRANSACTION_getAdServicesModuleStates:I = 0x9

.field static final blacklist TRANSACTION_getAdServicesModuleUserChoices:I = 0xa

.field static final blacklist TRANSACTION_isAdServicesEnabled:I = 0x1

.field static final blacklist TRANSACTION_requestAdServicesModuleOverrides:I = 0x6

.field static final blacklist TRANSACTION_requestAdServicesModuleUserChoices:I = 0x7

.field static final blacklist TRANSACTION_setAdServicesEnabled:I = 0x2

.field static final blacklist TRANSACTION_setAdsPersonalizationStatus:I = 0x8

.field static final blacklist TRANSACTION_updateAdIdCache:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    const-string v0, "android.adservices.common.IAdServicesCommonService"

    invoke-virtual {p0, p0, v0}, Landroid/adservices/common/IAdServicesCommonService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IAdServicesCommonService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_4

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_4
    const-string v0, "android.adservices.common.IAdServicesCommonService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/adservices/common/IAdServicesCommonService;

    if-eqz v1, :cond_14

    .line 74
    move-object v1, v0

    check-cast v1, Landroid/adservices/common/IAdServicesCommonService;

    return-object v1

    .line 76
    :cond_14
    new-instance v1, Landroid/adservices/common/IAdServicesCommonService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/adservices/common/IAdServicesCommonService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 85
    packed-switch p0, :pswitch_data_24

    .line 129
    const/4 v0, 0x0

    return-object v0

    .line 125
    :pswitch_5
    const-string v0, "getAdServicesModuleUserChoices"

    return-object v0

    .line 121
    :pswitch_8
    const-string v0, "getAdServicesModuleStates"

    return-object v0

    .line 117
    :pswitch_b
    const-string v0, "setAdsPersonalizationStatus"

    return-object v0

    .line 113
    :pswitch_e
    const-string v0, "requestAdServicesModuleUserChoices"

    return-object v0

    .line 109
    :pswitch_11
    const-string v0, "requestAdServicesModuleOverrides"

    return-object v0

    .line 105
    :pswitch_14
    const-string v0, "getAdServicesCommonStates"

    return-object v0

    .line 101
    :pswitch_17
    const-string v0, "updateAdIdCache"

    return-object v0

    .line 97
    :pswitch_1a
    const-string v0, "enableAdServices"

    return-object v0

    .line 93
    :pswitch_1d
    const-string v0, "setAdServicesEnabled"

    return-object v0

    .line 89
    :pswitch_20
    const-string v0, "isAdServicesEnabled"

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x1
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

    .line 80
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 440
    const/16 v0, 0x9

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 136
    invoke-static {p1}, Landroid/adservices/common/IAdServicesCommonService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 140
    const-string v0, "android.adservices.common.IAdServicesCommonService"

    .line 141
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 142
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 145
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 146
    return v1

    .line 148
    :cond_16
    packed-switch p1, :pswitch_data_ee

    .line 248
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 241
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/adservices/common/IGetAdServicesUserChoicesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IGetAdServicesUserChoicesCallback;

    move-result-object v2

    .line 242
    .local v2, "_arg0":Landroid/adservices/common/IGetAdServicesUserChoicesCallback;
    invoke-virtual {p0, v2}, Landroid/adservices/common/IAdServicesCommonService$Stub;->getAdServicesModuleUserChoices(Landroid/adservices/common/IGetAdServicesUserChoicesCallback;)V

    .line 243
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 244
    goto/16 :goto_ec

    .line 233
    .end local v2    # "_arg0":Landroid/adservices/common/IGetAdServicesUserChoicesCallback;
    :pswitch_2e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/adservices/common/IGetAdServicesModuleStatesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IGetAdServicesModuleStatesCallback;

    move-result-object v2

    .line 234
    .local v2, "_arg0":Landroid/adservices/common/IGetAdServicesModuleStatesCallback;
    invoke-virtual {p0, v2}, Landroid/adservices/common/IAdServicesCommonService$Stub;->getAdServicesModuleStates(Landroid/adservices/common/IGetAdServicesModuleStatesCallback;)V

    .line 235
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 236
    goto/16 :goto_ec

    .line 223
    .end local v2    # "_arg0":Landroid/adservices/common/IGetAdServicesModuleStatesCallback;
    :pswitch_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 225
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/adservices/common/IAdsPersonalizationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IAdsPersonalizationCallback;

    move-result-object v3

    .line 226
    .local v3, "_arg1":Landroid/adservices/common/IAdsPersonalizationCallback;
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->setAdsPersonalizationStatus(ILandroid/adservices/common/IAdsPersonalizationCallback;)V

    .line 227
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 228
    goto/16 :goto_ec

    .line 213
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/adservices/common/IAdsPersonalizationCallback;
    :pswitch_52
    sget-object v2, Landroid/adservices/common/UpdateAdServicesUserChoicesParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/common/UpdateAdServicesUserChoicesParams;

    .line 215
    .local v2, "_arg0":Landroid/adservices/common/UpdateAdServicesUserChoicesParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/adservices/common/IRequestAdServicesModuleUserChoicesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IRequestAdServicesModuleUserChoicesCallback;

    move-result-object v3

    .line 216
    .local v3, "_arg1":Landroid/adservices/common/IRequestAdServicesModuleUserChoicesCallback;
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->requestAdServicesModuleUserChoices(Landroid/adservices/common/UpdateAdServicesUserChoicesParams;Landroid/adservices/common/IRequestAdServicesModuleUserChoicesCallback;)V

    .line 217
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 218
    goto/16 :goto_ec

    .line 203
    .end local v2    # "_arg0":Landroid/adservices/common/UpdateAdServicesUserChoicesParams;
    .end local v3    # "_arg1":Landroid/adservices/common/IRequestAdServicesModuleUserChoicesCallback;
    :pswitch_6a
    sget-object v2, Landroid/adservices/common/UpdateAdServicesModuleStatesParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/common/UpdateAdServicesModuleStatesParams;

    .line 205
    .local v2, "_arg0":Landroid/adservices/common/UpdateAdServicesModuleStatesParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/adservices/common/IRequestAdServicesModuleOverridesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IRequestAdServicesModuleOverridesCallback;

    move-result-object v3

    .line 206
    .local v3, "_arg1":Landroid/adservices/common/IRequestAdServicesModuleOverridesCallback;
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->requestAdServicesModuleOverrides(Landroid/adservices/common/UpdateAdServicesModuleStatesParams;Landroid/adservices/common/IRequestAdServicesModuleOverridesCallback;)V

    .line 207
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 208
    goto :goto_ec

    .line 191
    .end local v2    # "_arg0":Landroid/adservices/common/UpdateAdServicesModuleStatesParams;
    .end local v3    # "_arg1":Landroid/adservices/common/IRequestAdServicesModuleOverridesCallback;
    :pswitch_81
    sget-object v2, Landroid/adservices/common/GetAdServicesCommonStatesParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/common/GetAdServicesCommonStatesParams;

    .line 193
    .local v2, "_arg0":Landroid/adservices/common/GetAdServicesCommonStatesParams;
    sget-object v3, Landroid/adservices/common/CallerMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/adservices/common/CallerMetadata;

    .line 195
    .local v3, "_arg1":Landroid/adservices/common/CallerMetadata;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/adservices/common/IAdServicesCommonStatesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IAdServicesCommonStatesCallback;

    move-result-object v4

    .line 196
    .local v4, "_arg2":Landroid/adservices/common/IAdServicesCommonStatesCallback;
    invoke-virtual {p0, v2, v3, v4}, Landroid/adservices/common/IAdServicesCommonService$Stub;->getAdServicesCommonStates(Landroid/adservices/common/GetAdServicesCommonStatesParams;Landroid/adservices/common/CallerMetadata;Landroid/adservices/common/IAdServicesCommonStatesCallback;)V

    .line 197
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 198
    goto :goto_ec

    .line 181
    .end local v2    # "_arg0":Landroid/adservices/common/GetAdServicesCommonStatesParams;
    .end local v3    # "_arg1":Landroid/adservices/common/CallerMetadata;
    .end local v4    # "_arg2":Landroid/adservices/common/IAdServicesCommonStatesCallback;
    :pswitch_a0
    sget-object v2, Landroid/adservices/common/UpdateAdIdRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/common/UpdateAdIdRequest;

    .line 183
    .local v2, "_arg0":Landroid/adservices/common/UpdateAdIdRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/adservices/common/IUpdateAdIdCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IUpdateAdIdCallback;

    move-result-object v3

    .line 184
    .local v3, "_arg1":Landroid/adservices/common/IUpdateAdIdCallback;
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->updateAdIdCache(Landroid/adservices/common/UpdateAdIdRequest;Landroid/adservices/common/IUpdateAdIdCallback;)V

    .line 185
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 186
    goto :goto_ec

    .line 171
    .end local v2    # "_arg0":Landroid/adservices/common/UpdateAdIdRequest;
    .end local v3    # "_arg1":Landroid/adservices/common/IUpdateAdIdCallback;
    :pswitch_b7
    sget-object v2, Landroid/adservices/common/AdServicesStates;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/common/AdServicesStates;

    .line 173
    .local v2, "_arg0":Landroid/adservices/common/AdServicesStates;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/adservices/common/IEnableAdServicesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IEnableAdServicesCallback;

    move-result-object v3

    .line 174
    .local v3, "_arg1":Landroid/adservices/common/IEnableAdServicesCallback;
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->enableAdServices(Landroid/adservices/common/AdServicesStates;Landroid/adservices/common/IEnableAdServicesCallback;)V

    .line 175
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    goto :goto_ec

    .line 161
    .end local v2    # "_arg0":Landroid/adservices/common/AdServicesStates;
    .end local v3    # "_arg1":Landroid/adservices/common/IEnableAdServicesCallback;
    :pswitch_ce
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 163
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 164
    .local v3, "_arg1":Z
    invoke-virtual {p0, v2, v3}, Landroid/adservices/common/IAdServicesCommonService$Stub;->setAdServicesEnabled(ZZ)V

    .line 165
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    goto :goto_ec

    .line 153
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Z
    :pswitch_dd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/adservices/common/IAdServicesCommonCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/common/IAdServicesCommonCallback;

    move-result-object v2

    .line 154
    .local v2, "_arg0":Landroid/adservices/common/IAdServicesCommonCallback;
    invoke-virtual {p0, v2}, Landroid/adservices/common/IAdServicesCommonService$Stub;->isAdServicesEnabled(Landroid/adservices/common/IAdServicesCommonCallback;)V

    .line 155
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 156
    nop

    .line 251
    .end local v2    # "_arg0":Landroid/adservices/common/IAdServicesCommonCallback;
    :goto_ec
    return v1

    nop

    :pswitch_data_ee
    .packed-switch 0x1
        :pswitch_dd
        :pswitch_ce
        :pswitch_b7
        :pswitch_a0
        :pswitch_81
        :pswitch_6a
        :pswitch_52
        :pswitch_3e
        :pswitch_2e
        :pswitch_1e
    .end packed-switch
.end method
