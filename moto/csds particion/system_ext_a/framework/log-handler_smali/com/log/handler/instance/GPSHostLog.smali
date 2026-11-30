.class public Lcom/log/handler/instance/GPSHostLog;
.super Lcom/log/handler/instance/AbstractLogInstance;
.source "GPSHostLog.java"


# static fields
.field private static final SYSTEM_PROPERTY_LOG_STATUS:Ljava/lang/String; = "vendor.gpsdbglog.enable"


# direct methods
.method public constructor <init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V
    .registers 3
    .param p1, "logConnection"    # Lcom/log/handler/connection/ILogConnection;
    .param p2, "logType"    # Lcom/log/handler/LogHandlerUtils$LogType;

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/log/handler/instance/AbstractLogInstance;-><init>(Lcom/log/handler/connection/ILogConnection;Lcom/log/handler/LogHandlerUtils$LogType;)V

    .line 23
    return-void
.end method


# virtual methods
.method public executeCommand(Ljava/lang/String;Z)Z
    .registers 5
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "isWaitingResponse"    # Z

    .line 27
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->isConnection()Z

    move-result v0

    if-nez v0, :cond_27

    .line 28
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->connect()Z

    move-result v0

    if-nez v0, :cond_27

    .line 29
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->disConnect()V

    .line 30
    new-instance v0, Lcom/log/handler/connection/LbsHidlConnection;

    iget-object v1, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v1}, Lcom/log/handler/connection/ILogConnection;->getServerName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/log/handler/connection/LbsHidlConnection;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    .line 31
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->addServerObserver(Ljava/util/Observer;)V

    .line 34
    :cond_27
    invoke-super {p0, p1, p2}, Lcom/log/handler/instance/AbstractLogInstance;->executeCommand(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getLogStatusSystemProperty()Ljava/lang/String;
    .registers 2

    .line 51
    const-string v0, "vendor.gpsdbglog.enable"

    return-object v0
.end method

.method public getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;
    .registers 6
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 39
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->isConnection()Z

    move-result v0

    if-nez v0, :cond_27

    .line 40
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->connect()Z

    move-result v0

    if-nez v0, :cond_27

    .line 41
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0}, Lcom/log/handler/connection/ILogConnection;->disConnect()V

    .line 42
    new-instance v0, Lcom/log/handler/connection/LbsHidlConnection;

    iget-object v1, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v1}, Lcom/log/handler/connection/ILogConnection;->getServerName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/log/handler/connection/LbsHidlConnection;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    .line 43
    iget-object v0, p0, Lcom/log/handler/instance/GPSHostLog;->mLogConnection:Lcom/log/handler/connection/ILogConnection;

    invoke-interface {v0, p0}, Lcom/log/handler/connection/ILogConnection;->addServerObserver(Ljava/util/Observer;)V

    .line 46
    :cond_27
    invoke-super {p0, p1, p2, p3}, Lcom/log/handler/instance/AbstractLogInstance;->getValueFromServer(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
