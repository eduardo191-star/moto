.class public abstract Lcom/log/handler/instance/AbstractLogInstance;
.super Ljava/lang/Object;
.source "AbstractLogInstance.java"

# interfaces
.implements Ljava/util/Observer;


# static fields
.field protected static final COMMAND_EXECUTE_SUCCESS:Ljava/lang/String; = "1"

.field protected static final COMMAND_SET_LOG_SIZE:Ljava/lang/String; = "logsize="

.field protected static final COMMAND_SET_SAVE_BOOTUP_LOG:Ljava/lang/String; = "autostart="

.field protected static final COMMAND_SET_STORAGE_PATH:Ljava/lang/String; = "set_storage_path,"

.field protected static final COMMAND_START:Ljava/lang/String; = "deep_start"

.field protected static final COMMAND_STOP:Ljava/lang/String; = "deep_stop"

.field private static final TAG:Ljava/lang/String; = "LogHandler/AbstractLogInstance"


# instance fields
.field private mAbnormalEventMonitorList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;",
            ">;"
        }
    .end annotation
.end field

.field protected mLogConnection:Lcom/log/handler/connection/ILogConnection;

.field protected mLogType:Lcom/log/handler/LogHandlerUtils$LogType;

.field private mStartCommand:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V
    .registers 4
    .param p1, "logConnection"    # Lcom/log/handler/connection/ILogConnection;
    .param p2, "logType"    # Lcom/log/handler/LogHandlerUtils$LogType;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const-string v0, "deep_start"

    iput-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mStartCommand:Ljava/lang/String;

    .line 212
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    .line 42
    iput-object p1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    .line 43
    iput-object p2, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogType:Lcom/log/handler/LogHandlerUtils$LogType;

    .line 44
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->addServerObserver(Ljava/util/Observer;)V

    .line 45
    return-void
.end method

.method private getResponse(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "command"    # Ljava/lang/String;

    .line 90
    const-wide/16 v0, 0x3a98

    invoke-direct {p0, p1, v0, v1}, Lcom/log/handler/instance/AbstractLogInstance;->getResponse(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getResponse(Ljava/lang/String;J)Ljava/lang/String;
    .registers 8
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 116
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p1}, Lcom/log/handler/connection/ILogConnection;->getResponseFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    .local v0, "responseStr":Ljava/lang/String;
    :goto_6
    const-string v1, "LogHandler/AbstractLogInstance"

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_48

    .line 119
    :cond_10
    const-wide/16 v2, 0x64

    :try_start_12
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_15} :catch_17

    .line 120
    sub-long/2addr p2, v2

    .line 123
    goto :goto_1b

    .line 121
    :catch_17
    move-exception v2

    .line 122
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 124
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_1b
    iget-object v2, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v2}, Lcom/log/handler/connection/ILogConnection;->isConnection()Z

    move-result v2

    if-eqz v2, :cond_31

    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-gtz v2, :cond_2a

    goto :goto_31

    .line 128
    :cond_2a
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v1, p1}, Lcom/log/handler/connection/ILogConnection;->getResponseFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 125
    :cond_31
    :goto_31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "receiveFromServer timeout, command = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    nop

    .line 130
    :cond_48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResponse, responseStr = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " and waiting time remaining = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    return-object v0
.end method


# virtual methods
.method public disConnect()V
    .registers 2

    .line 208
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->disConnect()V

    .line 209
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->deleteServerObserver(Ljava/util/Observer;)V

    .line 210
    return-void
.end method

.method public executeCommand(Ljava/lang/String;)Z
    .registers 3
    .param p1, "command"    # Ljava/lang/String;

    .line 53
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public executeCommand(Ljava/lang/String;Z)Z
    .registers 9
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "isWaitingResponse"    # Z

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-->executeCommand(), command = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isWaitingResponse = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogHandler/AbstractLogInstance"

    invoke-static {v1, v0}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p1}, Lcom/log/handler/connection/ILogConnection;->sendToServer(Ljava/lang/String;)Z

    move-result v0

    .line 67
    .local v0, "sendSuccess":Z
    if-eqz v0, :cond_74

    if-nez p2, :cond_2d

    goto :goto_74

    .line 71
    :cond_2d
    const/4 v2, 0x0

    .line 72
    .local v2, "isSuccess":Z
    invoke-direct {p0, p1}, Lcom/log/handler/instance/AbstractLogInstance;->getResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 73
    .local v3, "response":Ljava/lang/String;
    if-eqz v3, :cond_5d

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 74
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 76
    :cond_5d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<--executeCommand result, isSuccess = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/log/handler/LogHandlerUtils;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    return v2

    .line 68
    .end local v2    # "isSuccess":Z
    .end local v3    # "response":Ljava/lang/String;
    :cond_74
    :goto_74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "executeCommand result, sendSuccess = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    return v0
.end method

.method public abstract getLogStatusSystemProperty()Ljava/lang/String;
.end method

.method public getLogType()Lcom/log/handler/LogHandlerUtils$LogType;
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogType:Lcom/log/handler/LogHandlerUtils$LogType;

    return-object v0
.end method

.method protected getStartCommand()Ljava/lang/String;
    .registers 2

    .line 159
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mStartCommand:Ljava/lang/String;

    return-object v0
.end method

.method public getValueFromServer(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "command"    # Ljava/lang/String;

    .line 86
    const-wide/16 v0, 0x3a98

    invoke-virtual {p0, p1, v0, v1}, Lcom/log/handler/instance/AbstractLogInstance;->getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;
    .registers 9
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-->getValueFromServer(), command = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogHandler/AbstractLogInstance"

    invoke-static {v1, v0}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p1}, Lcom/log/handler/connection/ILogConnection;->sendToServer(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendToServer failed, command = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/log/handler/LogHandlerUtils;->loge(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    const-string v0, ""

    return-object v0

    .line 106
    :cond_39
    const-string v0, ""

    .line 107
    .local v0, "serverValue":Ljava/lang/String;
    invoke-direct {p0, p1, p2, p3}, Lcom/log/handler/instance/AbstractLogInstance;->getResponse(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "response":Ljava/lang/String;
    if-eqz v2, :cond_64

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 111
    :cond_64
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<--getValueFromServer(), serverValue = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    return-object v0
.end method

.method public isLogRunning()Z
    .registers 3

    .line 192
    invoke-virtual {p0}, Lcom/log/handler/instance/AbstractLogInstance;->getLogStatusSystemProperty()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public registerAbnormalEventMonitor(Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;)Z
    .registers 4
    .param p1, "abnormalEventMonitor"    # Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;

    .line 222
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    monitor-enter v0

    .line 223
    if-eqz p1, :cond_15

    :try_start_5
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    .line 224
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 225
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 227
    :cond_15
    monitor-exit v0

    .line 228
    const/4 v0, 0x0

    return v0

    .line 227
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public setBootupLogSaved(Z)Z
    .registers 4
    .param p1, "enable"    # Z

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "autostart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_10

    const-string v1, "1"

    goto :goto_12

    :cond_10
    const-string v1, "0"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setLogRecycleSize(I)Z
    .registers 4
    .param p1, "logSize"    # I

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "logsize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected setStartCommand(Ljava/lang/String;)V
    .registers 2
    .param p1, "startCommand"    # Ljava/lang/String;

    .line 163
    iput-object p1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mStartCommand:Ljava/lang/String;

    .line 164
    return-void
.end method

.method public declared-synchronized startLog(Ljava/lang/String;)Z
    .registers 3
    .param p1, "logPath"    # Ljava/lang/String;

    monitor-enter p0

    .line 141
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0, p1, v0}, Lcom/log/handler/instance/AbstractLogInstance;->startLog(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    monitor-exit p0

    return v0

    .line 141
    .end local p0    # "this":Lcom/log/handler/instance/AbstractLogInstance;
    .end local p1    # "logPath":Ljava/lang/String;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized startLog(Ljava/lang/String;Z)Z
    .registers 5
    .param p1, "logPath"    # Ljava/lang/String;
    .param p2, "waitingSetPathResponse"    # Z

    monitor-enter p0

    .line 152
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set_storage_path,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    .line 153
    invoke-virtual {p0}, Lcom/log/handler/instance/AbstractLogInstance;->getStartCommand()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    monitor-exit p0

    return v0

    .line 151
    .end local p0    # "this":Lcom/log/handler/instance/AbstractLogInstance;
    .end local p1    # "logPath":Ljava/lang/String;
    .end local p2    # "waitingSetPathResponse":Z
    :catchall_22
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopLog()Z
    .registers 3

    monitor-enter p0

    .line 170
    :try_start_1
    const-string v0, "deep_stop"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return v0

    .line 170
    .end local p0    # "this":Lcom/log/handler/instance/AbstractLogInstance;
    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public unregisterAbnormalEventMonitor(Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;)Z
    .registers 4
    .param p1, "abnormalEventMonitor"    # Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;

    .line 238
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    monitor-enter v0

    .line 239
    if-eqz p1, :cond_15

    :try_start_5
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    .line 240
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 241
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 243
    :cond_15
    monitor-exit v0

    .line 244
    const/4 v0, 0x0

    return v0

    .line 243
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .registers 8
    .param p1, "o"    # Ljava/util/Observable;
    .param p2, "arg"    # Ljava/lang/Object;

    .line 249
    iget-object v0, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    monitor-enter v0

    .line 250
    :try_start_3
    iget-object v1, p0, Lcom/log/handler/instance/AbstractLogInstance;->mAbnormalEventMonitorList:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;

    .line 251
    .local v2, "abnormalEventMonitor":Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;
    invoke-virtual {p0}, Lcom/log/handler/instance/AbstractLogInstance;->getLogType()Lcom/log/handler/LogHandlerUtils$LogType;

    move-result-object v3

    sget-object v4, Lcom/log/handler/LogHandlerUtils$AbnormalEvent;->WRITE_FILE_FAILED:Lcom/log/handler/LogHandlerUtils$AbnormalEvent;

    invoke-interface {v2, v3, v4}, Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;->abnormalEvenHappened(Lcom/log/handler/LogHandlerUtils$LogType;Lcom/log/handler/LogHandlerUtils$AbnormalEvent;)V

    .line 253
    .end local v2    # "abnormalEventMonitor":Lcom/log/handler/LogHandlerUtils$IAbnormalEventMonitor;
    goto :goto_9

    .line 254
    :cond_1f
    monitor-exit v0

    .line 255
    return-void

    .line 254
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method
