.class Lcom/log/handler/connection/LbsAidlConnection$2;
.super Lvendor/mediatek/hardware/lbs/ILbsCallback$Stub;
.source "LbsAidlConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/connection/LbsAidlConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/log/handler/connection/LbsAidlConnection;


# direct methods
.method constructor <init>(Lcom/log/handler/connection/LbsAidlConnection;)V
    .registers 2
    .param p1, "this$0"    # Lcom/log/handler/connection/LbsAidlConnection;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/log/handler/connection/LbsAidlConnection$2;->this$0:Lcom/log/handler/connection/LbsAidlConnection;

    invoke-direct {p0}, Lvendor/mediatek/hardware/lbs/ILbsCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public callbackToClient([B)Z
    .registers 5
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 139
    if-eqz p1, :cond_24

    .line 140
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    .line 141
    .local v0, "dataStr":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackToClient dataStr = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LogHandler/LbsAidlConnection"

    invoke-static {v2, v1}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v1, p0, Lcom/log/handler/connection/LbsAidlConnection$2;->this$0:Lcom/log/handler/connection/LbsAidlConnection;

    invoke-virtual {v1, v0}, Lcom/log/handler/connection/LbsAidlConnection;->setResponseFromServer(Ljava/lang/String;)V

    .line 144
    .end local v0    # "dataStr":Ljava/lang/String;
    :cond_24
    const/4 v0, 0x1

    return v0
.end method

.method public final getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 154
    const-string v0, "d253174e3797cf8e912493fd18a7b0dc9336cbe3"

    return-object v0
.end method

.method public final getInterfaceVersion()I
    .registers 2

    .line 149
    const/4 v0, 0x1

    return v0
.end method
