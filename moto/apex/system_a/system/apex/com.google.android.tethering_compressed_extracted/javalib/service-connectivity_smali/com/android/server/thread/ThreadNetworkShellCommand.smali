.class public final Lcom/android/server/thread/ThreadNetworkShellCommand;
.super Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;
.source "ThreadNetworkShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;
    }
.end annotation


# static fields
.field private static final CONFIG_TIMEOUT:Ljava/time/Duration;

.field private static final FORCE_STOP_TIMEOUT:Ljava/time/Duration;

.field private static final LEAVE_TIMEOUT:Ljava/time/Duration;

.field private static final MIGRATE_TIMEOUT:Ljava/time/Duration;

.field private static final OT_CTL_COMMAND_TIMEOUT:Ljava/time/Duration;

.field private static final SET_ENABLED_TIMEOUT:Ljava/time/Duration;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

.field private final mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

.field private mErrorWriter:Ljava/io/PrintWriter;

.field private mOutputWriter:Ljava/io/PrintWriter;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide/16 v0, 0x2

    .line 56
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/thread/ThreadNetworkShellCommand;->SET_ENABLED_TIMEOUT:Ljava/time/Duration;

    .line 57
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/thread/ThreadNetworkShellCommand;->LEAVE_TIMEOUT:Ljava/time/Duration;

    .line 58
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadNetworkShellCommand;->MIGRATE_TIMEOUT:Ljava/time/Duration;

    const-wide/16 v0, 0x1

    .line 59
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/thread/ThreadNetworkShellCommand;->FORCE_STOP_TIMEOUT:Ljava/time/Duration;

    const-wide/16 v2, 0x5

    .line 60
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/thread/ThreadNetworkShellCommand;->OT_CTL_COMMAND_TIMEOUT:Ljava/time/Duration;

    .line 61
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadNetworkShellCommand;->CONFIG_TIMEOUT:Ljava/time/Duration;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkCountryCode;)V
    .registers 4

    .line 76
    invoke-direct {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mContext:Landroid/content/Context;

    .line 78
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    .line 79
    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    return-void
.end method

.method private static argEnabledOrDisabled(Ljava/lang/String;)Z
    .registers 3

    .line 433
    const-string v0, "enabled"

    const-string v1, "disabled"

    invoke-static {p0, v0, v1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 416
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 418
    :cond_8
    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p0, 0x0

    return p0

    .line 421
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' or \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' as next arg but got \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private ensureTestingPermission()V
    .registers 3

    .line 162
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.THREAD_NETWORK_TESTING"

    const-string v1, "Permission android.permission.THREAD_NETWORK_TESTING is missing!"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private forceCountryCode()I
    .registers 5

    .line 238
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->ensureTestingPermission()V

    .line 239
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const/4 v1, -0x1

    .line 242
    :try_start_8
    const-string v2, "enabled"

    const-string v3, "disabled"

    invoke-direct {p0, v2, v3}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_10} :catch_40

    if-eqz v2, :cond_39

    .line 249
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 250
    invoke-static {v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 251
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Invalid argument: Country code must be a 2-letter string. But got country code "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " instead"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 258
    :cond_33
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-virtual {p0, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->setOverrideCountryCode(Ljava/lang/String;)V

    goto :goto_3e

    .line 260
    :cond_39
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->clearOverrideCountryCode()V

    :goto_3e
    const/4 p0, 0x0

    return p0

    :catch_40
    move-exception p0

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid argument: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1
.end method

.method private forceStopOtDaemon()I
    .registers 5

    .line 222
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->ensureTestingPermission()V

    .line 223
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 226
    :try_start_7
    const-string v1, "enabled"

    const-string v2, "disabled"

    invoke-direct {p0, v1, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_f} :catch_28

    .line 232
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 233
    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/android/server/thread/ThreadNetworkControllerService;->forceStopOtDaemonForTest(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 234
    sget-object v0, Lcom/android/server/thread/ThreadNetworkShellCommand;->FORCE_STOP_TIMEOUT:Ljava/time/Duration;

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    :catch_28
    move-exception p0

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid argument: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method private getConfig()Landroid/net/thread/ThreadConfiguration;
    .registers 4

    .line 299
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 300
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    new-instance v2, Lcom/android/server/thread/ThreadNetworkShellCommand$1;

    invoke-direct {v2, p0, v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$1;-><init>(Lcom/android/server/thread/ThreadNetworkShellCommand;Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerConfigurationCallback(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    .line 308
    :try_start_f
    sget-object p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->CONFIG_TIMEOUT:Ljava/time/Duration;

    invoke-virtual {p0}, Ljava/time/Duration;->toSeconds()J

    move-result-wide v1

    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/thread/ThreadConfiguration;
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_1d} :catch_1e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_1d} :catch_1e
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_f .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 310
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Failed to get config within timeout"

    invoke-direct {v0, v1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private getCountryCode()I
    .registers 4

    .line 266
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->ensureTestingPermission()V

    .line 267
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getOutputWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread country code = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getErrorWriter()Ljava/io/PrintWriter;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mErrorWriter:Ljava/io/PrintWriter;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    return-object p0
.end method

.method private getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 437
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 438
    invoke-static {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private getOutputWriter()Ljava/io/PrintWriter;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mOutputWriter:Ljava/io/PrintWriter;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    return-object p0
.end method

.method private handleConfigCommand()I
    .registers 7

    .line 272
    const-string v0, "Thread configuration = "

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->ensureTestingPermission()V

    .line 275
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_40

    .line 277
    :try_start_d
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getConfig()Landroid/net/thread/ThreadConfiguration;

    move-result-object v1

    .line 278
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getOutputWriter()Ljava/io/PrintWriter;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_24
    .catch Ljava/lang/AssertionError; {:try_start_d .. :try_end_24} :catch_25

    return v3

    :catch_25
    move-exception v0

    .line 280
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/AssertionError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2

    .line 287
    :cond_40
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 288
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    .line 290
    :try_start_48
    invoke-direct {p0, v0, v1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->setConfig(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/AssertionError; {:try_start_48 .. :try_end_4b} :catch_4c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_48 .. :try_end_4b} :catch_4c

    return v3

    :catch_4c
    move-exception v0

    .line 292
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2
.end method

.method private handleOtCtlCommand()I
    .registers 6

    .line 361
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->ensureTestingPermission()V

    .line 363
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkShellCommand;->isRootProcess()Z

    move-result v0

    if-nez v0, :cond_14

    .line 364
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v0, "No access to ot-ctl command"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    .line 368
    :cond_14
    const-string v0, " "

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 370
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 371
    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    new-instance v3, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;

    .line 374
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getOutputWriter()Ljava/io/PrintWriter;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;-><init>(Ljava/util/concurrent/CompletableFuture;Ljava/io/PrintWriter;)V

    const/4 v4, 0x0

    .line 371
    invoke-virtual {v2, v0, v4, v3}, Lcom/android/server/thread/ThreadNetworkControllerService;->runOtCtlCommand(Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V

    .line 375
    sget-object v0, Lcom/android/server/thread/ThreadNetworkShellCommand;->OT_CTL_COMMAND_TIMEOUT:Ljava/time/Duration;

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    move-result p0

    return p0
.end method

.method private static isRootProcess()Z
    .registers 1

    .line 89
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method private join()I
    .registers 4

    .line 174
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 177
    :try_start_8
    invoke-static {v0}, Landroid/net/thread/ActiveOperationalDataset;->fromThreadTlvs([B)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_c} :catch_18

    .line 183
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    new-instance v1, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Default;

    invoke-direct {v1}, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Default;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->join(Landroid/net/thread/ActiveOperationalDataset;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    const/4 p0, 0x0

    return p0

    :catch_18
    move-exception v0

    .line 179
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid dataset argument: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method private leave()I
    .registers 4

    .line 188
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 189
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService;->leave(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 190
    sget-object v1, Lcom/android/server/thread/ThreadNetworkShellCommand;->LEAVE_TIMEOUT:Ljava/time/Duration;

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    move-result p0

    return p0
.end method

.method private migrate()I
    .registers 7

    .line 194
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, -0x1

    .line 197
    :try_start_9
    invoke-static {v0}, Landroid/net/thread/ActiveOperationalDataset;->fromThreadTlvs([B)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_d} :catch_5b

    .line 205
    :try_start_d
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_15} :catch_40

    .line 211
    new-instance v2, Landroid/net/thread/PendingOperationalDataset;

    .line 214
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v3

    invoke-static {v3}, Landroid/net/thread/OperationalDatasetTimestamp;->fromInstant(Ljava/time/Instant;)Landroid/net/thread/OperationalDatasetTimestamp;

    move-result-object v3

    int-to-long v4, v1

    .line 215
    invoke-static {v4, v5}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v1

    invoke-direct {v2, v0, v3, v1}, Landroid/net/thread/PendingOperationalDataset;-><init>(Landroid/net/thread/ActiveOperationalDataset;Landroid/net/thread/OperationalDatasetTimestamp;Ljava/time/Duration;)V

    .line 216
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 217
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/thread/ThreadNetworkControllerService;->scheduleMigration(Landroid/net/thread/PendingOperationalDataset;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 218
    sget-object v1, Lcom/android/server/thread/ThreadNetworkShellCommand;->MIGRATE_TIMEOUT:Ljava/time/Duration;

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    :catch_40
    move-exception v0

    .line 207
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid delay argument: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    :catch_5b
    move-exception v0

    .line 199
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid dataset argument: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1
.end method

.method private static newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;
    .registers 2

    .line 379
    new-instance v0, Lcom/android/server/thread/ThreadNetworkShellCommand$2;

    invoke-direct {v0, p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$2;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    return-object v0
.end method

.method private setConfig(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    if-eqz p1, :cond_77

    if-eqz p2, :cond_77

    .line 320
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getConfig()Landroid/net/thread/ThreadConfiguration;

    move-result-object v0

    .line 321
    new-instance v1, Landroid/net/thread/ThreadConfiguration$Builder;

    invoke-direct {v1, v0}, Landroid/net/thread/ThreadConfiguration$Builder;-><init>(Landroid/net/thread/ThreadConfiguration;)V

    .line 323
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_80

    goto :goto_39

    :sswitch_19
    const-string v0, "nat64"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_39

    :cond_22
    const/4 v2, 0x2

    goto :goto_39

    :sswitch_24
    const-string v0, "pd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_39

    :cond_2d
    const/4 v2, 0x1

    goto :goto_39

    :sswitch_2f
    const-string v0, "br"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    :goto_39
    packed-switch v2, :pswitch_data_8e

    .line 327
    const-string p0, "Invalid config name: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 325
    :pswitch_46
    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->argEnabledOrDisabled(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/net/thread/ThreadConfiguration$Builder;->setNat64Enabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    goto :goto_5d

    .line 326
    :pswitch_4e
    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->argEnabledOrDisabled(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/net/thread/ThreadConfiguration$Builder;->setDhcpv6PdEnabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    goto :goto_5d

    .line 324
    :pswitch_56
    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->argEnabledOrDisabled(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/net/thread/ThreadConfiguration$Builder;->setBorderRouterEnabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    .line 329
    :goto_5d
    new-instance p1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 330
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-virtual {v1}, Landroid/net/thread/ThreadConfiguration$Builder;->build()Landroid/net/thread/ThreadConfiguration;

    move-result-object v0

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->setConfiguration(Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 331
    sget-object p2, Lcom/android/server/thread/ThreadNetworkShellCommand;->CONFIG_TIMEOUT:Ljava/time/Duration;

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mErrorWriter:Ljava/io/PrintWriter;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    return-void

    .line 317
    :cond_77
    const-string p0, "Invalid config name = "

    const-string v0, ", value="

    invoke-static {p0, p1, v0, p2}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    nop

    :sswitch_data_80
    .sparse-switch
        0xc50 -> :sswitch_2f
        0xdf4 -> :sswitch_24
        0x63beb9f -> :sswitch_19
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_56
        :pswitch_4e
        :pswitch_46
    .end packed-switch
.end method

.method private setThreadEnabled(Z)I
    .registers 5

    .line 168
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 169
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService;->setEnabled(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 170
    sget-object p1, Lcom/android/server/thread/ThreadNetworkShellCommand;->SET_ENABLED_TIMEOUT:Ljava/time/Duration;

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getErrorWriter()Ljava/io/PrintWriter;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I

    move-result p0

    return p0
.end method

.method private waitForFuture(Ljava/util/concurrent/CompletableFuture;Ljava/time/Duration;Ljava/io/PrintWriter;)I
    .registers 7

    .line 401
    const-string p0, "Failed: "

    :try_start_2
    invoke-virtual {p2}, Ljava/time/Duration;->toSeconds()J

    move-result-wide v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_b} :catch_f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_b} :catch_d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_b} :catch_11

    const/4 p0, 0x0

    return p0

    :catch_d
    move-exception p1

    goto :goto_23

    :catch_f
    move-exception p1

    goto :goto_3b

    .line 409
    :catch_11
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed: command timeout for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_55

    .line 407
    :goto_23
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_55

    .line 404
    :goto_3b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 405
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_55
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 6

    .line 131
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 132
    const-string p1, "help"

    .line 135
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_c4

    goto/16 :goto_8a

    :sswitch_17
    const-string v0, "disable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_8a

    :cond_21
    const/16 v3, 0x9

    goto/16 :goto_8a

    :sswitch_25
    const-string v0, "force-stop-ot-daemon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    goto/16 :goto_8a

    :cond_2f
    const/16 v3, 0x8

    goto/16 :goto_8a

    :sswitch_33
    const-string v0, "migrate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_8a

    :cond_3c
    const/4 v3, 0x7

    goto :goto_8a

    :sswitch_3e
    const-string v0, "leave"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto :goto_8a

    :cond_47
    const/4 v3, 0x6

    goto :goto_8a

    :sswitch_49
    const-string v0, "join"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    goto :goto_8a

    :cond_52
    const/4 v3, 0x5

    goto :goto_8a

    :sswitch_54
    const-string v0, "force-country-code"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_8a

    :cond_5d
    const/4 v3, 0x4

    goto :goto_8a

    :sswitch_5f
    const-string v0, "get-country-code"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    goto :goto_8a

    :cond_68
    const/4 v3, 0x3

    goto :goto_8a

    :sswitch_6a
    const-string v0, "ot-ctl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    goto :goto_8a

    :cond_73
    const/4 v3, 0x2

    goto :goto_8a

    :sswitch_75
    const-string v0, "enable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7e

    goto :goto_8a

    :cond_7e
    move v3, v1

    goto :goto_8a

    :sswitch_80
    const-string v0, "config"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_89

    goto :goto_8a

    :cond_89
    move v3, v2

    :goto_8a
    packed-switch v3, :pswitch_data_ee

    .line 157
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 139
    :pswitch_92
    invoke-direct {p0, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;->setThreadEnabled(Z)I

    move-result p0

    return p0

    .line 149
    :pswitch_97
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->forceStopOtDaemon()I

    move-result p0

    return p0

    .line 147
    :pswitch_9c
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->migrate()I

    move-result p0

    return p0

    .line 145
    :pswitch_a1
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->leave()I

    move-result p0

    return p0

    .line 143
    :pswitch_a6
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->join()I

    move-result p0

    return p0

    .line 151
    :pswitch_ab
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->forceCountryCode()I

    move-result p0

    return p0

    .line 153
    :pswitch_b0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getCountryCode()I

    move-result p0

    return p0

    .line 155
    :pswitch_b5
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->handleOtCtlCommand()I

    move-result p0

    return p0

    .line 137
    :pswitch_ba
    invoke-direct {p0, v1}, Lcom/android/server/thread/ThreadNetworkShellCommand;->setThreadEnabled(Z)I

    move-result p0

    return p0

    .line 141
    :pswitch_bf
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->handleConfigCommand()I

    move-result p0

    return p0

    :sswitch_data_c4
    .sparse-switch
        -0x50c07cbe -> :sswitch_80
        -0x4d6ada7d -> :sswitch_75
        -0x3c1d75cd -> :sswitch_6a
        -0x2fb08925 -> :sswitch_5f
        -0x225a4a9a -> :sswitch_54
        0x31dd2a -> :sswitch_49
        0x6214eb7 -> :sswitch_3e
        0x3f14d5ab -> :sswitch_33
        0x4977d683 -> :sswitch_25
        0x639e22e8 -> :sswitch_17
    .end sparse-switch

    :pswitch_data_ee
    .packed-switch 0x0
        :pswitch_bf
        :pswitch_ba
        :pswitch_b5
        :pswitch_b0
        :pswitch_ab
        :pswitch_a6
        :pswitch_a1
        :pswitch_9c
        :pswitch_97
        :pswitch_92
    .end packed-switch
.end method

.method public onHelp()V
    .registers 2

    .line 102
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand;->getOutputWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 103
    const-string v0, "Thread network commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 104
    const-string v0, "  help or -h"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 105
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 106
    const-string v0, "  enable"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 107
    const-string v0, "    Enables Thread radio"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 108
    const-string v0, "  disable"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 109
    const-string v0, "    Disables Thread radio"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 110
    const-string v0, "  join <active-dataset-tlvs>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 111
    const-string v0, "    Joins a network of the given dataset"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 112
    const-string v0, "  migrate <active-dataset-tlvs> <delay-seconds>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 113
    const-string v0, "    Migrate to the given network by a specific delay"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 114
    const-string v0, "  leave"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 115
    const-string v0, "    Leave the current network and erase datasets"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 116
    const-string v0, "  force-stop-ot-daemon enabled | disabled "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 117
    const-string v0, "    force stop ot-daemon service"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 118
    const-string v0, "  get-country-code"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    const-string v0, "    Gets country code as a two-letter string"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 120
    const-string v0, "  force-country-code enabled <two-letter code> | disabled "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 121
    const-string v0, "    Sets country code to <two-letter code> or left for normal value"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 122
    const-string v0, "  ot-ctl <subcommand>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 123
    const-string v0, "    Runs ot-ctl command"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 124
    const-string v0, "  config [name] [value]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 125
    const-string v0, "    Gets the config or sets the value for a config entry"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public setPrintWriters(Ljava/io/PrintWriter;Ljava/io/PrintWriter;)V
    .registers 3

    .line 84
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mOutputWriter:Ljava/io/PrintWriter;

    .line 85
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand;->mErrorWriter:Ljava/io/PrintWriter;

    return-void
.end method
