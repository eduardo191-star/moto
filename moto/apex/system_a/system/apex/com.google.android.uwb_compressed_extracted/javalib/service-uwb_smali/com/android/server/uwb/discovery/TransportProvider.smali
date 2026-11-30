.class public abstract Lcom/android/server/uwb/discovery/TransportProvider;
.super Ljava/lang/Object;
.source "TransportProvider.java"

# interfaces
.implements Lcom/android/server/uwb/discovery/Transport;


# static fields
.field private static final TAG:Ljava/lang/String; = "TransportProvider"


# instance fields
.field private mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

.field private mDestinationSecid:I

.field private mSecid:I

.field protected mStarted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method protected constructor <init>(I)V
    .registers 3

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 86
    iput v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mDestinationSecid:I

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mStarted:Z

    .line 100
    iput p1, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mSecid:I

    return-void
.end method

.method private processAdminMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)V
    .registers 5

    .line 249
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->isAdminErrorMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 250
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->convertToAdminErrorMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Lcom/android/server/uwb/discovery/info/AdminErrorMessage;

    move-result-object p1

    .line 251
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received AdminErrorMessage:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    iget-object p1, p1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->errorType:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_74

    return-void

    .line 263
    :pswitch_2b
    sget-object p1, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_SECID_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/discovery/TransportProvider;->terminateOnError(Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;)V

    return-void

    .line 256
    :pswitch_31
    sget-object p1, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_MESSAGE_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/discovery/TransportProvider;->terminateOnError(Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;)V

    return-void

    .line 266
    :cond_37
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->isAdminEventMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result p0

    if-eqz p0, :cond_5f

    .line 267
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->convertToAdminEventMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Lcom/android/server/uwb/discovery/info/AdminEventMessage;

    move-result-object p0

    .line 268
    sget-object p1, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received AdminEventMessage:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    sget-object p1, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminEventMessage$EventType:[I

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->eventType:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, p1, p0

    return-void

    .line 276
    :cond_5f
    sget-object p0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Admin FiraConnectorMessage received:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_2b
        :pswitch_2b
        :pswitch_2b
        :pswitch_2b
        :pswitch_2b
    .end packed-switch
.end method


# virtual methods
.method public isStarted()Z
    .registers 1

    .line 154
    iget-boolean p0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mStarted:Z

    return p0
.end method

.method protected onMessageReceived(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)V
    .registers 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    .line 200
    invoke-direct {p0, p2}, Lcom/android/server/uwb/discovery/TransportProvider;->processAdminMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)V

    return-void

    .line 203
    :cond_7
    iget v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mSecid:I

    if-eq p1, v0, :cond_2e

    .line 204
    sget-object p2, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onMessageReceived rejected due to invalid SECID. Expect:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mSecid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Received:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    sget-object p1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/discovery/TransportProvider;->sentAdminErrorMessage(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)V

    return-void

    .line 213
    :cond_2e
    iget-object p0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

    if-eqz p0, :cond_37

    .line 214
    iget-object p1, p2, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    invoke-interface {p0, p1}, Lcom/android/server/uwb/discovery/Transport$DataReceiver;->onDataReceived([B)V

    :cond_37
    return-void
.end method

.method public registerDataReceiver(Lcom/android/server/uwb/discovery/Transport$DataReceiver;)V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

    if-eqz v0, :cond_c

    .line 133
    sget-object p0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    const-string p1, "Already has a registered data receiver."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 136
    :cond_c
    iput-object p1, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

    return-void
.end method

.method public sendData(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;[BLcom/android/server/uwb/discovery/Transport$SendingDataCallback;)V
    .registers 7

    .line 117
    iget v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mDestinationSecid:I

    new-instance v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;

    sget-object v2, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    invoke-direct {v1, p1, v2, p2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;-><init>(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;[B)V

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/discovery/TransportProvider;->sendMessage(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 124
    invoke-interface {p3}, Lcom/android/server/uwb/discovery/Transport$SendingDataCallback;->onSuccess()V

    return-void

    .line 126
    :cond_13
    invoke-interface {p3}, Lcom/android/server/uwb/discovery/Transport$SendingDataCallback;->onFailure()V

    return-void
.end method

.method public abstract sendMessage(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z
.end method

.method protected sentAdminErrorMessage(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)V
    .registers 4

    .line 225
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;-><init>(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/discovery/TransportProvider;->sendMessage(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result p0

    if-nez p0, :cond_24

    .line 226
    sget-object p0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sentAdminErrorMessage with ErrorType:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " failed."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    return-void
.end method

.method public start()Z
    .registers 2

    .line 163
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->isStarted()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 164
    sget-object p0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    const-string v0, "Transport already started."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method public stop()Z
    .registers 2

    .line 176
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->isStarted()Z

    move-result p0

    if-nez p0, :cond_f

    .line 177
    sget-object p0, Lcom/android/server/uwb/discovery/TransportProvider;->TAG:Ljava/lang/String;

    const-string v0, "Transport already stopped."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method protected abstract terminateOnError(Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;)V
.end method
