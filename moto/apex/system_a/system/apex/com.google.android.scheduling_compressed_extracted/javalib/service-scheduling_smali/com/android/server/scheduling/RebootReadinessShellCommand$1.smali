.class Lcom/android/server/scheduling/RebootReadinessShellCommand$1;
.super Landroid/content/BroadcastReceiver;
.source "RebootReadinessShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/scheduling/RebootReadinessShellCommand;->runStartReadinessChecks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/scheduling/RebootReadinessShellCommand;


# direct methods
.method constructor <init>(Lcom/android/server/scheduling/RebootReadinessShellCommand;)V
    .registers 2

    .line 134
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand$1;->this$0:Lcom/android/server/scheduling/RebootReadinessShellCommand;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 137
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object p1

    .line 138
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand$1;->this$0:Lcom/android/server/scheduling/RebootReadinessShellCommand;

    invoke-virtual {v0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "State changed to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "android.scheduling.extra.IS_READY_TO_REBOOT"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " at time: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/time/format/DateTimeFormatter;->ISO_LOCAL_TIME:Ljava/time/format/DateTimeFormatter;

    .line 140
    invoke-virtual {p1, p2}, Ljava/time/LocalDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 141
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand$1;->this$0:Lcom/android/server/scheduling/RebootReadinessShellCommand;

    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method
