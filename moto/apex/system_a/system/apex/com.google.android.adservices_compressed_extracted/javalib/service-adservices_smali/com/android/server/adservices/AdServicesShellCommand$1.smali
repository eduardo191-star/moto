.class Lcom/android/server/adservices/AdServicesShellCommand$1;
.super Landroid/adservices/shell/IShellCommandCallback$Stub;
.source "AdServicesShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/adservices/AdServicesShellCommand;->runAdServicesShellCommand(Landroid/content/Context;[Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/adservices/AdServicesShellCommand;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$resultCode:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>(Lcom/android/server/adservices/AdServicesShellCommand;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 132
    iput-object p1, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->this$0:Lcom/android/server/adservices/AdServicesShellCommand;

    iput-object p2, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->val$resultCode:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/adservices/shell/IShellCommandCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Landroid/adservices/shell/ShellCommandResult;)V
    .registers 4

    .line 135
    invoke-virtual {p1}, Landroid/adservices/shell/ShellCommandResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 136
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->this$0:Lcom/android/server/adservices/AdServicesShellCommand;

    invoke-virtual {v0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-virtual {p1}, Landroid/adservices/shell/ShellCommandResult;->getOut()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->val$resultCode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Landroid/adservices/shell/ShellCommandResult;->getResultCode()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_2a

    .line 139
    :cond_1d
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->this$0:Lcom/android/server/adservices/AdServicesShellCommand;

    invoke-virtual {v0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-virtual {p1}, Landroid/adservices/shell/ShellCommandResult;->getErr()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 141
    :goto_2a
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesShellCommand$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
