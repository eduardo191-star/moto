.class Lcom/log/handler/connection/LbsAidlConnection$1;
.super Ljava/lang/Object;
.source "LbsAidlConnection.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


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

    .line 125
    iput-object p1, p0, Lcom/log/handler/connection/LbsAidlConnection$1;->this$0:Lcom/log/handler/connection/LbsAidlConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 129
    const-string v0, "LogHandler/LbsAidlConnection"

    const-string v1, "serviceDied!"

    invoke-static {v0, v1}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection$1;->this$0:Lcom/log/handler/connection/LbsAidlConnection;

    invoke-virtual {v0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V

    .line 131
    return-void
.end method
