.class public Lcom/log/handler/instance/VendorHalLog;
.super Lcom/log/handler/instance/AbstractLogInstance;
.source "VendorHalLog.java"


# direct methods
.method public constructor <init>(Lcom/log/handler/connection/ILogConnection;)V
    .registers 3
    .param p1, "logConnection"    # Lcom/log/handler/connection/ILogConnection;

    .line 18
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/log/handler/instance/VendorHalLog;-><init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V

    .line 19
    return-void
.end method

.method public constructor <init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V
    .registers 3
    .param p1, "logConnection"    # Lcom/log/handler/connection/ILogConnection;
    .param p2, "logType"    # Lcom/log/handler/LogHandlerUtils$LogType;

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/log/handler/instance/AbstractLogInstance;-><init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V

    .line 29
    return-void
.end method


# virtual methods
.method public executeCommand(Ljava/lang/String;Z)Z
    .registers 5
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "isWaitingResponse"    # Z

    .line 33
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->isConnection()Z

    move-result v0

    if-nez v0, :cond_27

    .line 34
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->connect()Z

    move-result v0

    if-nez v0, :cond_27

    .line 35
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->disConnect()V

    .line 36
    new-instance v0, Lcom/log/handler/connection/LogHidlConnection;

    iget-object v1, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v1}, Lcom/log/handler/connection/ILogConnection;->getServerName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/log/handler/connection/LogHidlConnection;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    .line 37
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->addServerObserver(Ljava/util/Observer;)V

    .line 40
    :cond_27
    invoke-super {p0, p1, p2}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getLogStatusSystemProperty()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, ""

    return-object v0
.end method

.method public getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;
    .registers 6
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 45
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->isConnection()Z

    move-result v0

    if-nez v0, :cond_27

    .line 46
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->connect()Z

    move-result v0

    if-nez v0, :cond_27

    .line 47
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->disConnect()V

    .line 48
    new-instance v0, Lcom/log/handler/connection/LogHidlConnection;

    iget-object v1, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v1}, Lcom/log/handler/connection/ILogConnection;->getServerName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/log/handler/connection/LogHidlConnection;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    .line 49
    iget-object v0, p0, Lcom/log/handler/instance/VendorHalLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->addServerObserver(Ljava/util/Observer;)V

    .line 52
    :cond_27
    invoke-super {p0, p1, p2, p3}, Lcom/log/handler/instance/AbstractLogInstance;->getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
