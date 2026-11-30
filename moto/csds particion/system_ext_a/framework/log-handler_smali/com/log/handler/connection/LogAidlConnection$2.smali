.class Lcom/log/handler/connection/LogAidlConnection$2;
.super Lvendor/mediatek/hardware/log/ILogCallback$Stub;
.source "LogAidlConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/connection/LogAidlConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/log/handler/connection/LogAidlConnection;


# direct methods
.method constructor <init>(Lcom/log/handler/connection/LogAidlConnection;)V
    .registers 2
    .param p1, "this$0"    # Lcom/log/handler/connection/LogAidlConnection;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/log/handler/connection/LogAidlConnection$2;->this$0:Lcom/log/handler/connection/LogAidlConnection;

    invoke-direct {p0}, Lvendor/mediatek/hardware/log/ILogCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public callbackToClient(Ljava/lang/String;)Z
    .registers 4
    .param p1, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callbackToClient data = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogHandler/LogAidlConnection"

    invoke-static {v1, v0}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v0, p0, Lcom/log/handler/connection/LogAidlConnection$2;->this$0:Lcom/log/handler/connection/LogAidlConnection;

    invoke-virtual {v0, p1}, Lcom/log/handler/connection/LogAidlConnection;->setResponseFromServer(Ljava/lang/String;)V

    .line 128
    const/4 v0, 0x1

    return v0
.end method

.method public final getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 138
    const-string v0, "8c062e3044dfa782aa50cbe7757b73c0b831e5fd"

    return-object v0
.end method

.method public final getInterfaceVersion()I
    .registers 2

    .line 133
    const/4 v0, 0x1

    return v0
.end method
