.class Lcom/motorola/datacollection/DataCollectionListener$1;
.super Lcom/motorola/datacollection/IDataCollectionListener$Stub;
.source "DataCollectionListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/datacollection/DataCollectionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/motorola/datacollection/DataCollectionListener;


# direct methods
.method constructor blacklist <init>(Lcom/motorola/datacollection/DataCollectionListener;)V
    .registers 2
    .param p1, "this$0"    # Lcom/motorola/datacollection/DataCollectionListener;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/motorola/datacollection/DataCollectionListener$1;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    invoke-direct {p0}, Lcom/motorola/datacollection/IDataCollectionListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onEventLog(Ljava/lang/String;)V
    .registers 5
    .param p1, "log"    # Ljava/lang/String;

    .line 39
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener$1;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    iget-object v0, v0, Lcom/motorola/datacollection/DataCollectionListener;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 40
    return-void
.end method

.method public blacklist onOldLogs(Ljava/lang/String;)V
    .registers 5
    .param p1, "log"    # Ljava/lang/String;

    .line 43
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener$1;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    iget-object v0, v0, Lcom/motorola/datacollection/DataCollectionListener;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 44
    return-void
.end method
