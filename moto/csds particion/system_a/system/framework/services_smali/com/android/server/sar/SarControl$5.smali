.class Lcom/android/server/sar/SarControl$5;
.super Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sar/SarControl;->telephonyRequestCellInfoUpdate()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 911
    iput-object p1, p0, Lcom/android/server/sar/SarControl$5;->this$0:Lcom/android/server/sar/SarControl;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;-><init>(Lcom/android/server/sar/SarControl;Lcom/android/server/sar/SarControl$FacadeCellInfoCallback-IA;)V

    return-void
.end method


# virtual methods
.method public onCellInfo(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 914
    .local p1, "ci":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    monitor-enter p0

    .line 915
    :try_start_1
    iput-object p1, p0, Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;->cellInfo:Ljava/util/List;

    .line 916
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 917
    iget-object v0, p0, Lcom/android/server/sar/SarControl$5;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 918
    iget-object v0, p0, Lcom/android/server/sar/SarControl$5;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/sar/SarControl$5;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 919
    const-string v0, "LagosSarControl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onCellInfo callback"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    monitor-exit p0

    .line 921
    return-void

    .line 920
    :catchall_3f
    move-exception v0

    monitor-exit p0
    :try_end_41
    .catchall {:try_start_1 .. :try_end_41} :catchall_3f

    throw v0
.end method

.method public onError(ILjava/lang/Throwable;)V
    .registers 5
    .param p1, "errorCode"    # I
    .param p2, "detail"    # Ljava/lang/Throwable;

    .line 925
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error in telephonyRequestCellInfoUpdate(): errorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "detail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LagosSarControl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    return-void
.end method
