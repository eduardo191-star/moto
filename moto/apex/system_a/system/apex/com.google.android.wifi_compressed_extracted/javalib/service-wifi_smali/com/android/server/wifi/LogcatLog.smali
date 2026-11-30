.class Lcom/android/server/wifi/LogcatLog;
.super Ljava/lang/Object;
.source "LogcatLog.java"

# interfaces
.implements Lcom/android/server/wifi/WifiLog;


# static fields
.field private static final NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

.field private static final TRACE_FRAMES_TO_IGNORE:[Ljava/lang/String;

.field private static volatile sVerboseLogging:Z = false


# instance fields
.field private final mTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    new-instance v0, Lcom/android/server/wifi/NoLogMessage;

    invoke-direct {v0}, Lcom/android/server/wifi/NoLogMessage;-><init>()V

    sput-object v0, Lcom/android/server/wifi/LogcatLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    .line 237
    const-string v0, "getNameOfCallingMethod()"

    const-string v1, "trace()"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/LogcatLog;->TRACE_FRAMES_TO_IGNORE:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    return-void
.end method

.method public static enableVerboseLogging(Z)V
    .registers 1

    .line 45
    sput-boolean p0, Lcom/android/server/wifi/LogcatLog;->sVerboseLogging:Z

    return-void
.end method

.method private getNameOfCallingMethod(I)Ljava/lang/String;
    .registers 2

    .line 241
    sget-object p0, Lcom/android/server/wifi/LogcatLog;->TRACE_FRAMES_TO_IGNORE:[Ljava/lang/String;

    array-length p0, p0

    add-int/2addr p1, p0

    .line 251
    new-instance p0, Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    .line 253
    :try_start_d
    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_d .. :try_end_13} :catch_14

    return-object p0

    .line 255
    :catch_14
    const-string p0, "<unknown>"

    return-object p0
.end method


# virtual methods
.method public d(Ljava/lang/String;)V
    .registers 3

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public dump(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 86
    sget-boolean v0, Lcom/android/server/wifi/LogcatLog;->sVerboseLogging:Z

    if-eqz v0, :cond_d

    .line 87
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    const/4 v1, 0x2

    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p1}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 89
    :cond_d
    sget-object p0, Lcom/android/server/wifi/LogcatLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public e(Ljava/lang/String;)V
    .registers 3

    .line 116
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 51
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    const/4 v1, 0x6

    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p1}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 3

    .line 126
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 61
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    const/4 v1, 0x4

    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p1}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 5

    .line 66
    sget-boolean v0, Lcom/android/server/wifi/LogcatLog;->sVerboseLogging:Z

    if-eqz v0, :cond_12

    .line 67
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v2, 0x0

    .line 68
    invoke-direct {p0, v2}, Lcom/android/server/wifi/LogcatLog;->getNameOfCallingMethod(I)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x3

    invoke-direct {v0, v2, v1, p1, p0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 70
    :cond_12
    sget-object p0, Lcom/android/server/wifi/LogcatLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public trace(Ljava/lang/String;I)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 5

    .line 76
    sget-boolean v0, Lcom/android/server/wifi/LogcatLog;->sVerboseLogging:Z

    if-eqz v0, :cond_11

    .line 77
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    .line 78
    invoke-direct {p0, p2}, Lcom/android/server/wifi/LogcatLog;->getNameOfCallingMethod(I)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x3

    invoke-direct {v0, p2, v1, p1, p0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 80
    :cond_11
    sget-object p0, Lcom/android/server/wifi/LogcatLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public w(Ljava/lang/String;)V
    .registers 3

    .line 121
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public wC(Ljava/lang/String;)V
    .registers 3

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 56
    new-instance v0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;

    const/4 v1, 0x5

    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p1}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
