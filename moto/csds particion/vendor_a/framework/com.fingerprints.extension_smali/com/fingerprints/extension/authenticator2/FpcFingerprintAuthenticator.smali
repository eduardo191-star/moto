.class public Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;
.super Ljava/lang/Object;
.source "FpcFingerprintAuthenticator.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static key:Ljava/lang/String;


# instance fields
.field private mEmptyBytes:[B

.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mHandler:Landroid/os/Handler;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    const-class v0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    .line 27
    const-string v0, "Authenticator2"

    sput-object v0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 26
    const-string v0, " "

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mEmptyBytes:[B

    .line 93
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FpcFingerprintAuthenticator"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mHandler:Landroid/os/Handler;

    .line 95
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 96
    if-eqz v0, :cond_36

    .line 97
    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    goto :goto_3d

    .line 99
    :cond_36
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "Failed to get mExtensionService"

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 101
    :goto_3d
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 102
    return-void
.end method


# virtual methods
.method public authenticate(Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;)V
    .registers 7
    .param p1, "receiver"    # Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 114
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " authenticate"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 116
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 117
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_27

    .line 118
    const/16 v1, 0x192

    iget-object v4, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mEmptyBytes:[B

    invoke-virtual {v0, v1, v4}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 121
    :cond_27
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 122
    return-void
.end method

.method public cancel()V
    .registers 6

    .line 149
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " cancel"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_25

    .line 152
    const/16 v1, 0x195

    iget-object v4, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mEmptyBytes:[B

    invoke-virtual {v0, v1, v4}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 155
    :cond_25
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 156
    return-void
.end method

.method public enroll(Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;)V
    .registers 7
    .param p1, "receiver"    # Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 105
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " enroll"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 106
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 107
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_27

    .line 108
    const/16 v1, 0x191

    iget-object v4, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mEmptyBytes:[B

    invoke-virtual {v0, v1, v4}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 110
    :cond_27
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 111
    return-void
.end method

.method public enumerate(Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;)V
    .registers 7
    .param p1, "receiver"    # Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 125
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " enumerate"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 127
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 129
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_27

    .line 130
    const/16 v1, 0x193

    iget-object v4, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mEmptyBytes:[B

    invoke-virtual {v0, v1, v4}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 133
    :cond_27
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method public onServiceCallback(I[B[B)V
    .registers 9
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B

    .line 31
    const/4 v0, 0x4

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_ee

    goto/16 :goto_ed

    .line 59
    :pswitch_7
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onError"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 60
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 61
    .local v0, "errorCode":I
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onError(I)V

    .line 63
    .end local v0    # "errorCode":I
    goto/16 :goto_ed

    .line 33
    :pswitch_2c
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onAcquired"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 34
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 35
    .local v0, "status":I
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onAcquired(I)V

    .line 37
    .end local v0    # "status":I
    goto/16 :goto_ed

    .line 65
    :pswitch_51
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onRemoved"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 66
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 67
    .local v1, "fingerId":I
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 68
    .local v0, "remaining":I
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v2, v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onRemoved(II)V

    .line 70
    .end local v0    # "remaining":I
    .end local v1    # "fingerId":I
    goto :goto_ed

    .line 52
    :pswitch_79
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onEnumerate"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 53
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 54
    .restart local v1    # "fingerId":I
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 55
    .restart local v0    # "remaining":I
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v2, v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onEnumerate(II)V

    .line 57
    .end local v0    # "remaining":I
    .end local v1    # "fingerId":I
    goto :goto_ed

    .line 39
    :pswitch_a1
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onAuthenticated"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 40
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 41
    .local v0, "fingerId":I
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onAuthenticated(I)V

    .line 43
    .end local v0    # "fingerId":I
    goto :goto_ed

    .line 45
    :pswitch_c5
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onEnrollResult"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 46
    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 47
    .restart local v1    # "fingerId":I
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 48
    .local v0, "remaining":I
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    invoke-interface {v2, v1, v0}, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;->onEnrollResult(II)V

    .line 50
    .end local v0    # "remaining":I
    .end local v1    # "fingerId":I
    nop

    .line 74
    :goto_ed
    return-void

    :pswitch_data_ee
    .packed-switch 0x15
        :pswitch_c5
        :pswitch_a1
        :pswitch_79
        :pswitch_51
        :pswitch_2c
        :pswitch_7
    .end packed-switch
.end method

.method public onServiceDied()V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 80
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public remove(ILcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;)V
    .registers 8
    .param p1, "id"    # I
    .param p2, "receiver"    # Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 137
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " remove"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 139
    iput-object p2, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mReceiver:Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator$IAuthenticatorServiceReceiver;

    .line 140
    invoke-static {p1}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v0

    .line 141
    .local v0, "idBuffer":[B
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v1, :cond_29

    .line 142
    const/16 v4, 0x194

    invoke-virtual {v1, v4, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 145
    :cond_29
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator2/FpcFingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 146
    return-void
.end method
