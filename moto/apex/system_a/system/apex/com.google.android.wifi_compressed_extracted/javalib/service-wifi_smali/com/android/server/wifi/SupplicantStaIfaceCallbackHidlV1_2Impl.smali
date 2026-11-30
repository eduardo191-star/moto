.class abstract Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackHidlV1_2Impl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

.field private final mContext:Landroid/content/Context;

.field private final mIfaceName:Ljava/lang/String;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-class v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback$Stub;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 48
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mIfaceName:Ljava/lang/String;

    .line 49
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mContext:Landroid/content/Context;

    .line 50
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 53
    new-instance p3, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    return-void
.end method

.method private halToFrameworkDppFailureCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_1c

    .line 278
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppFailureCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/4 p0, 0x7

    return p0

    :pswitch_e
    const/4 p0, 0x6

    return p0

    :pswitch_10
    const/4 p0, 0x5

    return p0

    :pswitch_12
    const/4 p0, 0x4

    return p0

    :pswitch_14
    const/4 p0, 0x3

    return p0

    :pswitch_16
    const/4 p0, 0x2

    return p0

    :pswitch_18
    const/4 p0, 0x1

    return p0

    :pswitch_1a
    const/4 p0, 0x0

    return p0

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_e
        :pswitch_c
    .end packed-switch
.end method

.method private halToFrameworkDppProgressCode(I)I
    .registers 2

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    .line 254
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppProgressCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_d
    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    move-result-object p0

    return-object p0
.end method

.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 4

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V

    return-void
.end method

.method public onAssociationRejected([BIZ)V
    .registers 4

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onAssociationRejected([BIZ)V

    return-void
.end method

.method public onAuthenticationTimeout([B)V
    .registers 2

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onAuthenticationTimeout([B)V

    return-void
.end method

.method public onBssidChanged(B[B)V
    .registers 3

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onBssidChanged(B[B)V

    return-void
.end method

.method public onDisconnected([BZI)V
    .registers 4

    .line 112
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onDisconnected([BZI)V

    return-void
.end method

.method public onDppFailure(I)V
    .registers 2

    .line 222
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->halToFrameworkDppFailureCode(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppFailureInternal(I)V

    return-void
.end method

.method protected onDppFailureInternal(I)V
    .registers 3

    .line 226
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 227
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0, v0, v0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void

    .line 229
    :cond_13
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppFailure callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppProgress(I)V
    .registers 2

    .line 236
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->halToFrameworkDppProgressCode(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppProgressInternal(I)V

    return-void
.end method

.method protected onDppProgressInternal(I)V
    .registers 3

    .line 240
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onProgress(I)V

    return-void

    .line 243
    :cond_12
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppProgress callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V
    .registers 7

    .line 169
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 170
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppSuccessConfigReceived callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 174
    :cond_10
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 177
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 178
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p1

    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    .line 177
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    .line 180
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz p2, :cond_3f

    .line 184
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\""

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_47

    :cond_3f
    if-eqz p3, :cond_47

    .line 186
    invoke-static {p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    :cond_47
    :goto_47
    const/4 p1, 0x2

    if-ne p4, p1, :cond_4f

    const/4 p2, 0x4

    .line 191
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_5d

    :cond_4f
    const/4 p2, 0x1

    if-eq p4, p2, :cond_5a

    if-nez p4, :cond_55

    goto :goto_5a

    :cond_55
    const/4 p1, 0x7

    .line 196
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppFailure(I)V

    return-void

    .line 193
    :cond_5a
    :goto_5a
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 201
    :goto_5d
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/16 p3, 0x3f2

    .line 202
    invoke-virtual {p2, p3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 203
    iput p1, v0, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 205
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccessConfigReceived(Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method

.method public onDppSuccessConfigSent()V
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 212
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccess(I)V

    return-void

    .line 215
    :cond_13
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->TAG:Ljava/lang/String;

    const-string v0, "onSuccessConfigSent callback is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onEapFailure()V
    .registers 1

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onEapFailure()V

    return-void
.end method

.method public onEapFailure_1_1(I)V
    .registers 2

    .line 138
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onEapFailure_1_1(I)V

    return-void
.end method

.method public onExtRadioWorkStart(I)V
    .registers 2

    .line 158
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onExtRadioWorkStart(I)V

    return-void
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onExtRadioWorkTimeout(I)V

    return-void
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 5

    .line 106
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onHs20DeauthImminentNotice([BIILjava/lang/String;)V

    return-void
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 94
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 4

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onHs20SubscriptionRemediation([BBLjava/lang/String;)V

    return-void
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 62
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onNetworkAdded(I)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onNetworkRemoved(I)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    .line 81
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;Z)V
    .registers 6

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onWpsEventFail([BSS)V
    .registers 4

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onWpsEventFail([BSS)V

    return-void
.end method

.method public onWpsEventPbcOverlap()V
    .registers 1

    .line 153
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onWpsEventPbcOverlap()V

    return-void
.end method

.method public onWpsEventSuccess()V
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->mCallbackV11:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onWpsEventSuccess()V

    return-void
.end method
