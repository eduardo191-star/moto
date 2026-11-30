.class Lcom/android/server/adservices/AdServicesShellCommand;
.super Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;
.source "AdServicesShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/adservices/AdServicesShellCommand$Injector;
    }
.end annotation


# static fields
.field static final CMD_HELP:Ljava/lang/String; = "help"

.field static final CMD_IS_SYSTEM_SERVICE_ENABLED:Ljava/lang/String; = "is-system-service-enabled"

.field static final CMD_SHORT_HELP:Ljava/lang/String; = "-h"

.field static final DEFAULT_TIMEOUT_MILLIS:J = 0x1388L

.field static final TIMEOUT_OFFSET_MILLIS:I = 0x1f4

.field static final WRONG_UID_TEMPLATE:Ljava/lang/String; = "adservices_manager shell cmd is only callable by ADB (called by %d)"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFlags:Lcom/android/server/adservices/Flags;

.field private final mInjector:Lcom/android/server/adservices/AdServicesShellCommand$Injector;

.field private mTimeoutMillis:J


# direct methods
.method public static synthetic $r8$lambda$w6UVrze0aWV-HG2kVe-mNdVPQUA(I)[Ljava/lang/String;
    .registers 1

    .line 191
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 79
    new-instance v0, Lcom/android/server/adservices/AdServicesShellCommand$Injector;

    invoke-direct {v0}, Lcom/android/server/adservices/AdServicesShellCommand$Injector;-><init>()V

    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/adservices/AdServicesShellCommand;-><init>(Lcom/android/server/adservices/AdServicesShellCommand$Injector;Lcom/android/server/adservices/Flags;Landroid/content/Context;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/adservices/AdServicesShellCommand$Injector;Lcom/android/server/adservices/Flags;Landroid/content/Context;)V
    .registers 6

    .line 83
    invoke-direct {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;-><init>()V

    const-wide/16 v0, 0x1388

    .line 76
    iput-wide v0, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mTimeoutMillis:J

    .line 84
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mInjector:Lcom/android/server/adservices/AdServicesShellCommand$Injector;

    .line 85
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p2, Lcom/android/server/adservices/Flags;

    iput-object p2, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mFlags:Lcom/android/server/adservices/Flags;

    .line 86
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p3

    check-cast p1, Landroid/content/Context;

    iput-object p3, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getContextForUser(Landroid/content/Context;I)Landroid/content/Context;
    .registers 3

    .line 271
    invoke-virtual {p1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    if-ne p2, p0, :cond_b

    return-object p1

    .line 274
    :cond_b
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private getMaxCommandDurationMillis(J)J
    .registers 5

    .line 0
    const-wide/16 v0, 0x1f4

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-lez p0, :cond_a

    return-wide p1

    :cond_a
    const-wide/16 p0, 0x1388

    return-wide p0
.end method

.method private handleAdServicesArgs([Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 181
    :goto_6
    array-length v2, p1

    if-ge v1, v2, :cond_26

    .line 182
    aget-object v2, p1, v1

    .line 183
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "--timeout"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    .line 188
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    .line 185
    invoke-direct {p0, p1, v1}, Lcom/android/server/adservices/AdServicesShellCommand;->parseTimeoutArg([Ljava/lang/String;I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mTimeoutMillis:J

    :goto_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 191
    :cond_26
    new-instance p0, Lcom/android/server/adservices/AdServicesShellCommand$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesShellCommand$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p0}, Ljava/util/List;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private parseTimeoutArg([Ljava/lang/String;I)I
    .registers 5

    .line 195
    array-length p0, p1

    if-ge p2, p0, :cond_23

    .line 200
    :try_start_3
    aget-object p0, p1, p2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_9} :catch_a

    return p0

    .line 202
    :catch_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad timeout value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 196
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Argument expected after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private runAdServicesShellCommand(Landroid/content/Context;[Ljava/lang/String;)I
    .registers 8

    .line 117
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/adservices/AdServicesShellCommand;->getContextForUser(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object p1

    .line 118
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mInjector:Lcom/android/server/adservices/AdServicesShellCommand$Injector;

    invoke-virtual {v0, p1}, Lcom/android/server/adservices/AdServicesShellCommand$Injector;->getShellCommandService(Landroid/content/Context;)Landroid/adservices/shell/IShellCommand;

    move-result-object p1

    const/4 v0, -0x1

    if-nez p1, :cond_1b

    .line 120
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string p1, "Failed to connect to shell command service"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v0

    .line 123
    :cond_1b
    invoke-direct {p0, p2}, Lcom/android/server/adservices/AdServicesShellCommand;->handleAdServicesArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 125
    new-instance v1, Landroid/adservices/shell/ShellCommandParam;

    iget-wide v2, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mTimeoutMillis:J

    .line 126
    invoke-direct {p0, v2, v3}, Lcom/android/server/adservices/AdServicesShellCommand;->getMaxCommandDurationMillis(J)J

    move-result-wide v2

    invoke-direct {v1, v2, v3, p2}, Landroid/adservices/shell/ShellCommandParam;-><init>(J[Ljava/lang/String;)V

    .line 127
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 128
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 130
    :try_start_35
    new-instance v4, Lcom/android/server/adservices/AdServicesShellCommand$1;

    invoke-direct {v4, p0, v3, v2}, Lcom/android/server/adservices/AdServicesShellCommand$1;-><init>(Lcom/android/server/adservices/AdServicesShellCommand;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/CountDownLatch;)V

    invoke-interface {p1, v1, v4}, Landroid/adservices/shell/IShellCommand;->runShellCommand(Landroid/adservices/shell/ShellCommandParam;Landroid/adservices/shell/IShellCommandCallback;)V
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3d} :catch_3e

    goto :goto_52

    .line 145
    :catch_3e
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    .line 148
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 146
    const-string v1, "Remote exception occurred while executing %s\n"

    invoke-virtual {p1, v1, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 150
    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 154
    :goto_52
    :try_start_52
    iget-wide p1, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mTimeoutMillis:J

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, p1, p2, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_70

    .line 155
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    const-string p2, "Elapsed time: %d Millisecond. Timeout occurred , failed to complete shell command\n"

    iget-wide v1, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mTimeoutMillis:J

    .line 159
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 156
    invoke-virtual {p1, p2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;
    :try_end_6f
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_6f} :catch_75

    return v0

    .line 167
    :cond_70
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0

    .line 163
    :catch_75
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string p1, "Thread interrupted, failed to complete shell command"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v0
.end method

.method private runIsSystemServiceEnabled()I
    .registers 5

    .line 207
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 211
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_37

    .line 212
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v3, "-v"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    const-string v3, "--verbose"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    .line 218
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 219
    const-string v0, "Invalid option: %s\n\n"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 220
    const-string v0, "Syntax: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 221
    invoke-static {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->showIsSystemServerEnabledHelpCommand(Ljava/io/PrintWriter;)V

    const/4 p0, -0x1

    return p0

    :cond_35
    const/4 v1, 0x1

    goto :goto_38

    :cond_37
    move v1, v2

    .line 226
    :goto_38
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mFlags:Lcom/android/server/adservices/Flags;

    invoke-interface {p0}, Lcom/android/server/adservices/Flags;->getAdServicesSystemServiceEnabled()Z

    move-result p0

    if-nez v1, :cond_44

    .line 230
    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Z)V

    return v2

    .line 237
    :cond_44
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    .line 238
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v3, "adservice_system_service_enabled"

    filled-new-array {p0, v1, v3}, [Ljava/lang/Object;

    move-result-object p0

    .line 235
    const-string v1, "Enabled: %b Default value: %b DeviceConfig key: %s\n"

    invoke-virtual {v0, v1, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return v2
.end method

.method private static showHelpCommand(Ljava/io/PrintWriter;)V
    .registers 2

    .line 260
    const-string v0, "help: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 261
    const-string v0, "    Prints this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 262
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method private static showIsSystemServerEnabledHelpCommand(Ljava/io/PrintWriter;)V
    .registers 2

    .line 251
    const-string v0, "is-system-service-enabled [-v || --verbose]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 252
    const-string v0, "    Returns a boolean indicating whether the AdServices System Service isenabled."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 255
    const-string v0, "    Use [-v || --verbose] to also show the default value"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 256
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method private static showValidCommands(Ljava/io/PrintWriter;)V
    .registers 1

    .line 266
    invoke-static {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->showHelpCommand(Ljava/io/PrintWriter;)V

    .line 267
    invoke-static {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->showIsSystemServerEnabledHelpCommand(Ljava/io/PrintWriter;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mInjector:Lcom/android/server/adservices/AdServicesShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/adservices/AdServicesShellCommand$Injector;->getCallingUid()I

    move-result v0

    if-eqz v0, :cond_25

    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_25

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_11

    goto :goto_25

    .line 95
    :cond_11
    new-instance p0, Ljava/lang/SecurityException;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "adservices_manager shell cmd is only callable by ADB (called by %d)"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 97
    :cond_25
    :goto_25
    const-string v0, "help"

    if-eqz p1, :cond_59

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_59

    const-string v1, "-h"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_59

    .line 102
    :cond_3e
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "is-system-service-enabled"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_54

    .line 110
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getAllArgs()[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/adservices/AdServicesShellCommand;->runAdServicesShellCommand(Landroid/content/Context;[Ljava/lang/String;)I

    move-result p0

    return p0

    .line 105
    :cond_54
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->runIsSystemServiceEnabled()I

    move-result p0

    return p0

    .line 98
    :cond_59
    :goto_59
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->onHelp()V

    .line 99
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesShellCommand;->mContext:Landroid/content/Context;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/adservices/AdServicesShellCommand;->runAdServicesShellCommand(Landroid/content/Context;[Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public onHelp()V
    .registers 2

    .line 245
    invoke-virtual {p0}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 246
    const-string v0, "AdServices (adservices_manager) commands: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 247
    invoke-static {p0}, Lcom/android/server/adservices/AdServicesShellCommand;->showValidCommands(Ljava/io/PrintWriter;)V

    return-void
.end method
