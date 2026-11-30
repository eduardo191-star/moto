.class public Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;
.super Landroid/os/Handler;
.source "ImsNrSaModeHandler.java"


# static fields
.field public static final blacklist MMTEL_FEATURE_TAG:Ljava/lang/String; = "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.mmtel\""

.field public static final blacklist TAG:Ljava/lang/String; = "ImsNrSaModeHandler"


# instance fields
.field private final blacklist mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

.field private blacklist mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mIsInImsCall:Z

.field private blacklist mIsNrSaDisabledForWfc:Z

.field private blacklist mIsNrSaSupported:Z

.field private blacklist mIsVowifiRegistered:Z

.field private blacklist mNrSaDisablePolicy:I
    .annotation build Landroid/telephony/CarrierConfigManager$Ims$NrSaDisablePolicy;
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$a-lQSYD4fIPqMiBYcsSCGz6Y8Yw(I)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->lambda$setNrSaDisablePolicy$1(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xpULVt58LOPD4GPbmiFx51XWccs(Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->lambda$new$0(IIII)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Landroid/os/Looper;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/imsphone/ImsPhone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 75
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 71
    new-instance p2, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;)V

    iput-object p2, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 76
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 77
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "carrier_config"

    .line 78
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 80
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->registerForCarrierConfigChanges()V

    return-void
.end method

.method private blacklist isImsCallJustEstablished()Z
    .registers 3

    .line 336
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result v0

    if-nez v0, :cond_29

    .line 337
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-eq v0, v1, :cond_20

    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 338
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p0

    if-ne p0, v1, :cond_29

    .line 339
    :cond_20
    const-string p0, "ImsNrSaModeHandler"

    const-string v0, "isImsCallJustEstablished"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_29
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isImsCallJustTerminated()Z
    .registers 2

    .line 348
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call$State;->isAlive()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 349
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Call$State;->isAlive()Z

    move-result p0

    if-nez p0, :cond_2f

    .line 350
    const-string p0, "ImsNrSaModeHandler"

    const-string v0, "isImsCallJustTerminated"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_2f
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 72
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaDisablePolicy(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$setNrSaDisablePolicy$1(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 p0, 0x1

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method

.method private blacklist registerForCarrierConfigChanges()V
    .registers 3

    .line 245
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_e

    .line 246
    new-instance v1, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;)V

    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    invoke-virtual {v0, v1, p0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    :cond_e
    return-void
.end method

.method private blacklist registerForPreciseCallStateChanges()V
    .registers 4

    .line 231
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/16 v1, 0x65

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method private blacklist requestIsVonrEnabled(Z)V
    .registers 3

    .line 284
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/16 v0, 0x66

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 285
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist setNrSaDisablePolicy(I)V
    .registers 6

    .line 262
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubId()I

    move-result v0

    if-ne v0, p1, :cond_70

    iget-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz p1, :cond_70

    .line 263
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubId()I

    move-result v0

    const-string v1, "ims.sa_disable_policy_int"

    const-string v2, "carrier_nr_availabilities_int_array"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 265
    invoke-virtual {p1, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    .line 266
    invoke-virtual {p1, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_3c

    .line 268
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result p1

    if-eqz p1, :cond_3c

    move p1, v0

    goto :goto_3d

    :cond_3c
    const/4 p1, 0x0

    :goto_3d
    iput-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsNrSaSupported:Z

    .line 271
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setNrSaDisablePolicy : NrSaDisablePolicy = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", IsNrSaSupported = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsNrSaSupported:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    iget p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6d

    if-ne p1, v0, :cond_69

    goto :goto_6d

    .line 278
    :cond_69
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->unregisterForPreciseCallStateChanges()V

    goto :goto_70

    .line 276
    :cond_6d
    :goto_6d
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->registerForPreciseCallStateChanges()V

    :cond_70
    :goto_70
    return-void
.end method

.method private blacklist setNrSaMode(Z)V
    .registers 4

    .line 289
    iget-boolean v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsNrSaSupported:Z

    if-eqz v0, :cond_29

    .line 290
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->setN1ModeEnabled(ZLandroid/os/Message;)V

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setNrSaMode : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    xor-int/lit8 p1, p1, 0x1

    .line 293
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaDisabledForWfc(Z)V

    :cond_29
    return-void
.end method

.method private blacklist unregisterForCarrierConfigChanges()V
    .registers 2

    .line 255
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_9

    .line 256
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    invoke-virtual {v0, p0}, Landroid/telephony/CarrierConfigManager;->unregisterCarrierConfigChangeListener(Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    :cond_9
    return-void
.end method

.method private blacklist unregisterForPreciseCallStateChanges()V
    .registers 2

    .line 238
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/Phone;->unregisterForPreciseCallStateChanged(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 199
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "ImsNrSaModeHandler"

    packed-switch v0, :pswitch_data_56

    goto :goto_55

    .line 209
    :pswitch_8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 211
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v0, :cond_55

    .line 212
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "result isVoNrEnabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_55

    .line 216
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    goto :goto_55

    .line 204
    :pswitch_38
    const-string v0, "request isVoNrEnabled"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v1, 0x67

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 206
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const/4 p1, 0x0

    .line 205
    invoke-interface {v0, p0, p1}, Lcom/android/internal/telephony/CommandsInterface;->isVoNrEnabled(Landroid/os/Message;Landroid/os/WorkSource;)V

    goto :goto_55

    .line 201
    :pswitch_52
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->onPreciseCallStateChanged()V

    :cond_55
    :goto_55
    return-void

    :pswitch_data_56
    .packed-switch 0x65
        :pswitch_52
        :pswitch_38
        :pswitch_8
    .end packed-switch
.end method

.method public blacklist isImsCallOngoing()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 322
    iget-boolean p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsInImsCall:Z

    return p0
.end method

.method public blacklist isNrSaDisabledForWfc()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 327
    iget-boolean p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsNrSaDisabledForWfc:Z

    return p0
.end method

.method public blacklist isVowifiRegistered()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 317
    iget-boolean p0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsVowifiRegistered:Z

    return p0
.end method

.method public blacklist onImsRegistered(ILjava/util/Set;)V
    .registers 5
    .param p2    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 103
    iget v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    if-nez v0, :cond_5

    return-void

    .line 107
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onImsRegistered: ImsRegistrationTech = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    if-eq p1, v1, :cond_29

    const/4 p1, 0x0

    .line 112
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setVowifiRegStatus(Z)V

    goto :goto_3c

    .line 114
    :cond_29
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result v0

    if-nez v0, :cond_6a

    if-ne p1, v1, :cond_6a

    const-string p1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.mmtel\""

    .line 115
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 116
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setVowifiRegStatus(Z)V

    .line 121
    :goto_3c
    iget p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_4a

    .line 122
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result p1

    xor-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    goto :goto_6a

    :cond_4a
    const/4 p2, 0x2

    if-eq p1, v1, :cond_4f

    if-ne p1, p2, :cond_6a

    .line 126
    :cond_4f
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 127
    iget p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    if-ne p1, p2, :cond_62

    .line 128
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result p1

    xor-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->requestIsVonrEnabled(Z)V

    return-void

    .line 132
    :cond_62
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result p1

    xor-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    :cond_6a
    :goto_6a
    return-void
.end method

.method public blacklist onImsUnregistered(I)V
    .registers 5

    .line 144
    iget v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    if-eqz v0, :cond_47

    const/4 v0, 0x1

    if-ne p1, v0, :cond_47

    .line 145
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_47

    .line 149
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onImsUnregistered : ImsRegistrationTech = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 151
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setVowifiRegStatus(Z)V

    .line 153
    iget p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_31

    .line 154
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    goto :goto_47

    :cond_31
    const/4 v1, 0x2

    if-eq p1, v0, :cond_36

    if-ne p1, v1, :cond_47

    .line 157
    :cond_36
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result p1

    if-eqz p1, :cond_47

    .line 158
    iget p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    if-ne p1, v1, :cond_44

    .line 159
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->requestIsVonrEnabled(Z)V

    return-void

    .line 163
    :cond_44
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    :cond_47
    :goto_47
    return-void
.end method

.method public blacklist onPreciseCallStateChanged()V
    .registers 4

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPreciseCallStateChanged :  foreground state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 172
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", background state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 173
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 171
    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallJustEstablished()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3e

    .line 178
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setImsCallStatus(Z)V

    :goto_3c
    move v2, v1

    goto :goto_49

    .line 180
    :cond_3e
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallJustTerminated()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_49

    .line 181
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setImsCallStatus(Z)V

    goto :goto_3c

    .line 185
    :cond_49
    :goto_49
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isVowifiRegistered()Z

    move-result v0

    if-eqz v0, :cond_67

    if-eqz v2, :cond_67

    .line 186
    iget v0, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mNrSaDisablePolicy:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_5f

    .line 187
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->requestIsVonrEnabled(Z)V

    return-void

    .line 191
    :cond_5f
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isImsCallOngoing()Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    :cond_67
    return-void
.end method

.method public blacklist setImsCallStatus(Z)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setImsCallStatus : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iput-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsInImsCall:Z

    return-void
.end method

.method public blacklist setNrSaDisabledForWfc(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 332
    iput-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsNrSaDisabledForWfc:Z

    return-void
.end method

.method public blacklist setVowifiRegStatus(Z)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVowifiRegStatus : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsNrSaModeHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iput-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->mIsVowifiRegistered:Z

    return-void
.end method

.method public blacklist tearDown()V
    .registers 2

    .line 87
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->unregisterForCarrierConfigChanges()V

    .line 88
    invoke-direct {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->unregisterForPreciseCallStateChanges()V

    .line 90
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->isNrSaDisabledForWfc()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    .line 91
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;->setNrSaMode(Z)V

    :cond_10
    return-void
.end method
