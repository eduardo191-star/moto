.class Lcom/android/role/RoleShellCommand$CallbackFuture;
.super Ljava/util/concurrent/CompletableFuture;
.source "RoleShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/role/RoleShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallbackFuture"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/role/RoleShellCommand;


# direct methods
.method public static synthetic $r8$lambda$1zw5G4RdG6FwOY6WxVp2RAv8SuE(Lcom/android/role/RoleShellCommand$CallbackFuture;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleShellCommand$CallbackFuture;->lambda$createCallback$0(Landroid/os/Bundle;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/role/RoleShellCommand;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcom/android/role/RoleShellCommand$CallbackFuture;->this$0:Lcom/android/role/RoleShellCommand;

    invoke-direct {p0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/role/RoleShellCommand;Lcom/android/role/RoleShellCommand-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleShellCommand$CallbackFuture;-><init>(Lcom/android/role/RoleShellCommand;)V

    return-void
.end method

.method private synthetic lambda$createCallback$0(Landroid/os/Bundle;)V
    .registers 3

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    .line 53
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void

    .line 55
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Failed"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method


# virtual methods
.method public createCallback()Landroid/os/RemoteCallback;
    .registers 3

    .line 50
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/role/RoleShellCommand$CallbackFuture$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/role/RoleShellCommand$CallbackFuture$$ExternalSyntheticLambda0;-><init>(Lcom/android/role/RoleShellCommand$CallbackFuture;)V

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    return-object v0
.end method

.method public waitForResult()I
    .registers 4

    .line 62
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_9

    const/4 p0, 0x0

    return p0

    :catch_9
    move-exception v0

    .line 65
    iget-object p0, p0, Lcom/android/role/RoleShellCommand$CallbackFuture;->this$0:Lcom/android/role/RoleShellCommand;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error: see logcat for details.\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method
