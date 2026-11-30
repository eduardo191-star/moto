.class Lcom/android/server/uwb/secure/ResponderSecureChannel;
.super Lcom/android/server/uwb/secure/FiRaSecureChannel;
.source "ResponderSecureChannel.java"


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/SecureElementChannel;Lcom/android/server/uwb/discovery/Transport;Landroid/os/Looper;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 5

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/FiRaSecureChannel;-><init>(Lcom/android/server/uwb/secure/SecureElementChannel;Lcom/android/server/uwb/discovery/Transport;Landroid/os/Looper;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    return-void
.end method

.method private isSelectApdu([B)Z
    .registers 4

    const/4 p0, 0x0

    .line 105
    :try_start_1
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->parse([B)Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->getCla()B

    move-result v0

    if-nez v0, :cond_1b

    .line 107
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->getIns()B

    move-result v0

    const/16 v1, -0x5c

    if-ne v0, v1, :cond_1b

    .line 108
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->getP1()B

    move-result p1
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_17} :catch_1b

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1b

    const/4 p0, 0x1

    :catch_1b
    :cond_1b
    return p0
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 121
    const-string p0, "ResponderSecureChannel"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected doOpenSeChannelAfterInit()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected handleScMessage(Landroid/os/Message;)V
    .registers 8

    .line 49
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    .line 84
    invoke-super {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->handleScMessage(Landroid/os/Message;)V

    return-void

    :cond_9
    const/4 p1, 0x0

    const/4 v0, 0x4

    .line 52
    :try_start_b
    iget-object v2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {v2}, Lcom/android/server/uwb/secure/SecureElementChannel;->openChannelWithResponse()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v2

    .line 53
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v3

    sget-object v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v4}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v4

    if-ne v3, v4, :cond_69

    .line 54
    iget-object v3, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v3, v3, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->secureBlob:Ljava/util/Optional;

    invoke-virtual {v3}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_57

    .line 55
    iget-object v3, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v3, v3, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->secureBlob:Ljava/util/Optional;

    .line 56
    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iget-object v4, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v5, v4, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->oidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

    iget-object v4, v4, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->controleeInfo:Ljava/util/Optional;

    .line 58
    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/uwb/secure/csml/ControleeInfo;

    invoke-virtual {v4}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->toBytes()[B

    move-result-object v4

    .line 55
    invoke-virtual {p0, v3, v5, v4}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->swapInAdf([BLcom/android/server/uwb/util/ObjectIdentifier;[B)Z

    move-result v3

    if-eqz v3, :cond_48

    goto :goto_57

    .line 59
    :cond_48
    iget-object v2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {v2}, Lcom/android/server/uwb/secure/SecureElementChannel;->closeChannel()Z

    .line 60
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Error on swapping in ADF"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_55
    move-exception v2

    goto :goto_77

    .line 63
    :cond_57
    :goto_57
    sget-object v3, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->CHANNEL_OPENED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v3, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 68
    iget-object v3, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    .line 71
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->toByteArray()[B

    move-result-object v2

    .line 69
    invoke-virtual {v3, v0, v1, p1, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 68
    invoke-virtual {v3, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 65
    :cond_69
    new-instance v3, Ljava/lang/IllegalStateException;

    .line 66
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_77} :catch_55
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_77} :catch_55

    .line 73
    :goto_77
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error on open channel: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/ResponderSecureChannel;->logw(Ljava/lang/String;)V

    .line 74
    iget-object v2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    sget-object v3, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->OPEN_SE_CHANNEL:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    invoke-interface {v2, v3}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onSetUpError(Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;)V

    .line 75
    sget-object v2, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_APPLET_SELECT_FAILED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 76
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    .line 79
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->toByteArray()[B

    move-result-object v2

    .line 77
    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 76
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected preprocessRemoteCommand([B)Z
    .registers 4

    .line 95
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    if-ne v0, v1, :cond_17

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ResponderSecureChannel;->isSelectApdu([B)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 96
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return p1

    :cond_17
    const/4 p0, 0x0

    return p0
.end method
