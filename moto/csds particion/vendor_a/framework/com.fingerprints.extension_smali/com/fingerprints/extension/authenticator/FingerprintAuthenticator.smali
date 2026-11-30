.class public Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;
.super Ljava/lang/Object;
.source "FingerprintAuthenticator.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    }
.end annotation


# static fields
.field private static keyAuthenticator:Ljava/lang/String;


# instance fields
.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mHandler:Landroid/os/Handler;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    const-string v0, "Authenticator"

    sput-object v0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->keyAuthenticator:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 82
    const-string v1, "FingerprintAuthenticator"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mHandler:Landroid/os/Handler;

    .line 84
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 85
    if-eqz v0, :cond_2c

    .line 86
    sget-object v2, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->keyAuthenticator:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    goto :goto_33

    .line 88
    :cond_2c
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "Failed to get mFpcExtService"

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 90
    :goto_33
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method static synthetic access$000(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;)Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    .line 25
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    return-object v0
.end method


# virtual methods
.method public cancel()V
    .registers 5

    .line 121
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_16

    .line 123
    const-string v2, " "

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/16 v3, 0x25b

    invoke-virtual {v0, v3, v2}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 125
    :cond_16
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 126
    return-void
.end method

.method public isUserValid(J)Z
    .registers 8
    .param p1, "userId"    # J

    .line 109
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "isUserValid"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 110
    const/4 v0, 0x0

    .line 111
    .local v0, "result":Z
    invoke-static {p1, p2}, Lcom/fingerprints/extension/util/BytesUtil;->longToBytes(J)[B

    move-result-object v1

    .line 112
    .local v1, "s":[B
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_15

    .line 113
    const/16 v3, 0x25a

    invoke-virtual {v2, v3, v1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 115
    :cond_15
    const/4 v2, 0x0

    aget-byte v2, v1, v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->toBoolean(B)Z

    move-result v0

    .line 116
    iget-object v2, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isUserValid, result:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 117
    return v0
.end method

.method public onServiceCallback(I[B[B)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "result"    # [B
    .param p3, "result1"    # [B

    .line 34
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FingerprintAuthenticator :: onServiceCallback"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 35
    packed-switch p1, :pswitch_data_46

    goto :goto_45

    .line 52
    :pswitch_b
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "VERIFY_USER_CB_HELP"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 53
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 54
    .local v0, "helpCode":I
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;

    invoke-direct {v2, p0, v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;-><init>(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    goto :goto_45

    .line 37
    .end local v0    # "helpCode":I
    :pswitch_22
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "VERIFY_USER_CB_RESULT"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 38
    new-instance v0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    invoke-direct {v0}, Lcom/fingerprints/extension/stream/VerifyUserDataStream;-><init>()V

    .line 39
    .local v0, "vuds":Lcom/fingerprints/extension/stream/VerifyUserDataStream;
    invoke-virtual {v0, p2}, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->streamTo([B)I

    .line 40
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0}, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 41
    iget-object v1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;

    invoke-direct {v2, p0, v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;-><init>(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;Lcom/fingerprints/extension/stream/VerifyUserDataStream;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 50
    nop

    .line 66
    .end local v0    # "vuds":Lcom/fingerprints/extension/stream/VerifyUserDataStream;
    :goto_45
    return-void

    :pswitch_data_46
    .packed-switch 0x11
        :pswitch_22
        :pswitch_b
    .end packed-switch
.end method

.method public onServiceDied()V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 72
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method public verifyUser(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;[B[BLjava/lang/String;)I
    .registers 11
    .param p1, "callback"    # Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    .param p2, "fido_auth_input_1"    # [B
    .param p3, "fido_auth_input_2"    # [B
    .param p4, "dstAppName"    # Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "verifyUser"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 96
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    .line 97
    const/4 v0, 0x0

    .line 98
    .local v0, "status":I
    new-instance v2, Lcom/fingerprints/extension/stream/AuthInputDataStream;

    invoke-direct {v2, p2, p3, p4}, Lcom/fingerprints/extension/stream/AuthInputDataStream;-><init>([B[BLjava/lang/String;)V

    .line 99
    .local v2, "aids":Lcom/fingerprints/extension/stream/AuthInputDataStream;
    iget-object v3, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/AuthInputDataStream;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/AuthInputDataStream;->toStream()[B

    move-result-object v3

    .line 101
    .local v3, "s":[B
    iget-object v4, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v4, :cond_25

    .line 102
    const/16 v5, 0x259

    invoke-virtual {v4, v5, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 104
    :cond_25
    iget-object v4, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v4, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 105
    return v0
.end method
