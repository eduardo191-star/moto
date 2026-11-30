.class Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;
.super Ljava/lang/Object;
.source "SdkSandboxShellCommand.java"

# interfaces
.implements Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LatchSandboxServiceConnectionCallback"
.end annotation


# instance fields
.field private final mLatch:Ljava/util/concurrent/CountDownLatch;

.field private mSuccess:Z

.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxShellCommand;


# direct methods
.method private constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxShellCommand;)V
    .registers 3

    .line 244
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxShellCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mLatch:Ljava/util/concurrent/CountDownLatch;

    const/4 p1, 0x0

    .line 248
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mSuccess:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxShellCommand;Lcom/android/server/sdksandbox/SdkSandboxShellCommand-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;-><init>(Lcom/android/server/sdksandbox/SdkSandboxShellCommand;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 6

    const/4 v0, 0x0

    .line 265
    :try_start_1
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 267
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxShellCommand;

    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v1, "Error: Sdk sandbox failed to start in 5 seconds"

    .line 268
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v0

    .line 274
    :cond_19
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mSuccess:Z

    if-nez v1, :cond_29

    .line 275
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxShellCommand;

    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v1, "Error: Sdk sandbox failed to start"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_28} :catch_2b

    return v0

    :cond_29
    const/4 p0, 0x1

    return p0

    :catch_2b
    return v0
.end method

.method public onBindingFailed(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 3

    .line 260
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onBindingSuccessful(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 3

    const/4 p1, 0x1

    .line 254
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mSuccess:Z

    .line 255
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
