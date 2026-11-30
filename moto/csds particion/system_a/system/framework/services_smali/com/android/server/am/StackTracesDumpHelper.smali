.class public Lcom/android/server/am/StackTracesDumpHelper;
.super Ljava/lang/Object;
.source "StackTracesDumpHelper.java"


# static fields
.field private static final ANR_FILE_DATE_FORMAT:Ljava/text/SimpleDateFormat;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "StackTracesDumpHelper.class"
        }
    .end annotation
.end field

.field static final ANR_FILE_PREFIX:Ljava/lang/String; = "anr_"

.field static final ANR_TEMP_FILE_PREFIX:Ljava/lang/String; = "temp_anr_"

.field public static final ANR_TRACE_DIR:Ljava/lang/String; = "/data/anr"

.field private static final JAVA_DUMP_MINIMUM_SIZE:I = 0x64

.field private static final NATIVE_DUMP_TIMEOUT_MS:I

.field static final TAG:Ljava/lang/String; = "ActivityManager"

.field private static final TEMP_DUMP_TIME_LIMIT:I


# direct methods
.method public static synthetic $r8$lambda$2_q5NUHgU36R91F13viImtf0R_c(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/util/ArrayList;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/am/StackTracesDumpHelper;->lambda$dumpStackTraces$0(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 67
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd-HH-mm-ss-SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/am/StackTracesDumpHelper;->ANR_FILE_DATE_FORMAT:Ljava/text/SimpleDateFormat;

    .line 74
    sget v0, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I

    mul-int/lit16 v0, v0, 0x7d0

    sput v0, Lcom/android/server/am/StackTracesDumpHelper;->NATIVE_DUMP_TIMEOUT_MS:I

    .line 78
    sget v0, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I

    mul-int/lit16 v0, v0, 0x2710

    sput v0, Lcom/android/server/am/StackTracesDumpHelper;->TEMP_DUMP_TIME_LIMIT:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "text"    # Ljava/lang/String;

    .line 584
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_14

    .line 585
    .local v0, "fos":Ljava/io/FileOutputStream;
    :try_start_6
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 586
    .local v1, "header":[B
    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 587
    array-length v2, v1
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_16

    .line 588
    :try_start_10
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_14

    .line 587
    return v2

    .line 588
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .end local v1    # "header":[B
    :catch_14
    move-exception v0

    goto :goto_20

    .line 584
    .restart local v0    # "fos":Ljava/io/FileOutputStream;
    :catchall_16
    move-exception v1

    :try_start_17
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception v2

    :try_start_1c
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "fileName":Ljava/lang/String;
    .end local p1    # "text":Ljava/lang/String;
    :goto_1f
    throw v1
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_20} :catch_14

    .line 588
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .restart local p0    # "fileName":Ljava/lang/String;
    .restart local p1    # "text":Ljava/lang/String;
    :goto_20
    nop

    .line 589
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "ActivityManager"

    const-string v2, "Exception writing to ANR dump file:"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 590
    const/4 v1, 0x0

    return v1
.end method

.method private static collectPids(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 7
    .param p1, "logName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 605
    .local p0, "pidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    const-string v0, "ActivityManager"

    const/4 v1, 0x0

    .line 607
    .local v1, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p0, :cond_6

    .line 608
    return-object v1

    .line 611
    :cond_6
    :try_start_6
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;
    :try_end_c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_c} :catch_10
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_c} :catch_e

    move-object v1, v2

    .line 616
    :goto_d
    goto :goto_42

    .line 614
    :catch_e
    move-exception v2

    goto :goto_12

    .line 612
    :catch_10
    move-exception v2

    goto :goto_28

    .line 614
    :goto_12
    nop

    .line 615
    .local v2, "e":Ljava/lang/InterruptedException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Interrupted while collecting "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_42

    .line 612
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_28
    nop

    .line 613
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to collect "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    invoke-static {v0, v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    goto :goto_d

    .line 617
    :goto_42
    return-object v1
.end method

.method private static copyFirstPidTempDump(Ljava/lang/String;Ljava/util/concurrent/Future;JLcom/android/internal/os/anr/AnrLatencyTracker;)Z
    .registers 11
    .param p0, "tracesFile"    # Ljava/lang/String;
    .param p2, "timeLimitMs"    # J
    .param p4, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;J",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")Z"
        }
    .end annotation

    .line 414
    .local p1, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    const-string v0, "ActivityManager"

    const/4 v1, 0x0

    .line 415
    .local v1, "copySucceeded":Z
    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Ljava/io/FileOutputStream;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_a} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_a} :catch_37
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_a} :catch_35
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_a} :catch_33
    .catchall {:try_start_4 .. :try_end_a} :catchall_31

    .line 416
    .local v3, "fos":Ljava/io/FileOutputStream;
    if-eqz p4, :cond_12

    .line 417
    :try_start_c
    invoke-virtual {p4}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidStarted()V

    goto :goto_12

    .line 415
    :catchall_10
    move-exception v4

    goto :goto_45

    .line 419
    :cond_12
    :goto_12
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, p2, p3, v4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 420
    .local v4, "tempfile":Ljava/io/File;
    if-eqz v4, :cond_3b

    .line 421
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5, v3}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/io/OutputStream;)J

    .line 423
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_10

    .line 424
    const/4 v1, 0x1

    .line 425
    nop

    .line 428
    :try_start_28
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_28 .. :try_end_2b} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2b} :catch_37
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2b} :catch_35
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_28 .. :try_end_2b} :catch_33
    .catchall {:try_start_28 .. :try_end_2b} :catchall_31

    .line 443
    if-eqz p4, :cond_30

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 425
    :cond_30
    return v1

    .line 443
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .end local v4    # "tempfile":Ljava/io/File;
    :catchall_31
    move-exception v0

    goto :goto_86

    .line 439
    :catch_33
    move-exception v3

    goto :goto_4e

    .line 436
    :catch_35
    move-exception v3

    goto :goto_5b

    .line 432
    :catch_37
    move-exception v3

    goto :goto_68

    .line 428
    :catch_39
    move-exception v3

    goto :goto_75

    .line 427
    .restart local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v4    # "tempfile":Ljava/io/File;
    :cond_3b
    nop

    .line 428
    :try_start_3c
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3c .. :try_end_3f} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_3f} :catch_37
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3f} :catch_35
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3c .. :try_end_3f} :catch_33
    .catchall {:try_start_3c .. :try_end_3f} :catchall_31

    .line 443
    if-eqz p4, :cond_44

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 427
    :cond_44
    return v2

    .line 415
    .end local v4    # "tempfile":Ljava/io/File;
    :goto_45
    :try_start_45
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception v5

    :try_start_4a
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "copySucceeded":Z
    .end local p0    # "tracesFile":Ljava/lang/String;
    .end local p1    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    .end local p2    # "timeLimitMs":J
    .end local p4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    :goto_4d
    throw v4
    :try_end_4e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4a .. :try_end_4e} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_4a .. :try_end_4e} :catch_37
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4e} :catch_35
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4a .. :try_end_4e} :catch_33
    .catchall {:try_start_4a .. :try_end_4e} :catchall_31

    .line 439
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "copySucceeded":Z
    .restart local p0    # "tracesFile":Ljava/lang/String;
    .restart local p1    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    .restart local p2    # "timeLimitMs":J
    .restart local p4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    :goto_4e
    nop

    .line 440
    .local v3, "e":Ljava/util/concurrent/TimeoutException;
    :try_start_4f
    const-string v4, "Copying the first pid timed out"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_54
    .catchall {:try_start_4f .. :try_end_54} :catchall_31

    .line 441
    nop

    .line 443
    if-eqz p4, :cond_5a

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 441
    :cond_5a
    return v2

    .line 436
    .end local v3    # "e":Ljava/util/concurrent/TimeoutException;
    :goto_5b
    nop

    .line 437
    .local v3, "e":Ljava/io/IOException;
    :try_start_5c
    const-string v4, "Failed to read the first pid\'s predump file"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_61
    .catchall {:try_start_5c .. :try_end_61} :catchall_31

    .line 438
    nop

    .line 443
    if-eqz p4, :cond_67

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 438
    :cond_67
    return v2

    .line 432
    .end local v3    # "e":Ljava/io/IOException;
    :goto_68
    nop

    .line 433
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_69
    const-string v4, "Interrupted while collecting the first pid\'s predump to the main ANR file"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_31

    .line 435
    nop

    .line 443
    if-eqz p4, :cond_74

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 435
    :cond_74
    return v2

    .line 428
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_75
    nop

    .line 429
    .local v3, "e":Ljava/util/concurrent/ExecutionException;
    :try_start_76
    const-string v4, "Failed to collect the first pid\'s predump to the main ANR file"

    .line 430
    invoke-virtual {v3}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    .line 429
    invoke-static {v0, v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7f
    .catchall {:try_start_76 .. :try_end_7f} :catchall_31

    .line 431
    nop

    .line 443
    if-eqz p4, :cond_85

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 431
    :cond_85
    return v2

    .line 443
    .end local v3    # "e":Ljava/util/concurrent/ExecutionException;
    :goto_86
    if-eqz p4, :cond_8b

    .line 444
    invoke-virtual {p4, v1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->copyingFirstPidEnded(Z)V

    .line 446
    :cond_8b
    throw v0
.end method

.method private static declared-synchronized createAnrDumpFile(Ljava/io/File;)Ljava/io/File;
    .registers 7
    .param p0, "tracesDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/android/server/am/StackTracesDumpHelper;

    monitor-enter v0

    .line 450
    :try_start_3
    sget-object v1, Lcom/android/server/am/StackTracesDumpHelper;->ANR_FILE_DATE_FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 451
    .local v1, "formattedDate":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "anr_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 453
    .local v2, "anrFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v3

    if-eqz v3, :cond_38

    .line 454
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x180

    const/4 v5, -0x1

    invoke-static {v3, v4, v5, v5}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_36

    .line 455
    monitor-exit v0

    return-object v2

    .line 449
    .end local v1    # "formattedDate":Ljava/lang/String;
    .end local v2    # "anrFile":Ljava/io/File;
    .end local p0    # "tracesDir":Ljava/io/File;
    :catchall_36
    move-exception p0

    goto :goto_40

    .line 457
    .restart local v1    # "formattedDate":Ljava/lang/String;
    .restart local v2    # "anrFile":Ljava/io/File;
    .restart local p0    # "tracesDir":Ljava/io/File;
    :cond_38
    :try_start_38
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Unable to create ANR dump file: createNewFile failed"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_36

    .line 449
    .end local v1    # "formattedDate":Ljava/lang/String;
    .end local v2    # "anrFile":Ljava/io/File;
    .end local p0    # "tracesDir":Ljava/io/File;
    :goto_40
    monitor-exit v0

    throw p0
.end method

.method private static dumpJavaTracesTombstoned(ILjava/lang/String;J)J
    .registers 15
    .param p0, "pid"    # I
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "timeoutMs"    # J

    .line 554
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 555
    .local v0, "timeStart":J
    invoke-static {p0, p1}, Lcom/android/server/am/StackTracesDumpHelper;->writeUptimeStartHeaderForPid(ILjava/lang/String;)I

    move-result v2

    .line 556
    .local v2, "headerSize":I
    const-wide/16 v3, 0x3e8

    div-long v3, p2, v3

    long-to-int v3, v3

    invoke-static {p0, p1, v3}, Landroid/os/Debug;->dumpJavaBacktraceToFileTimeout(ILjava/lang/String;I)Z

    move-result v3

    .line 558
    .local v3, "javaSuccess":Z
    const-string v4, "ActivityManager"

    if-eqz v3, :cond_38

    .line 562
    :try_start_15
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 563
    .local v5, "size":J
    int-to-long v7, v2

    sub-long v7, v5, v7

    const-wide/16 v9, 0x64

    cmp-long v7, v7, v9

    if-gez v7, :cond_30

    .line 564
    const-string v7, "Successfully created Java ANR file is empty!"

    invoke-static {v4, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_2c} :catch_2e

    .line 565
    const/4 v3, 0x0

    goto :goto_30

    .line 567
    .end local v5    # "size":J
    :catch_2e
    move-exception v5

    goto :goto_31

    .line 570
    :cond_30
    :goto_30
    goto :goto_38

    .line 567
    :goto_31
    nop

    .line 568
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "Unable to get ANR file size"

    invoke-static {v4, v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 569
    const/4 v3, 0x0

    .line 572
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_38
    :goto_38
    if-nez v3, :cond_4e

    .line 573
    const-string v5, "Dumping Java threads failed, initiating native stack dump."

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    sget v5, Lcom/android/server/am/StackTracesDumpHelper;->NATIVE_DUMP_TIMEOUT_MS:I

    div-int/lit16 v5, v5, 0x3e8

    invoke-static {p0, p1, v5}, Landroid/os/Debug;->dumpNativeBacktraceToFileTimeout(ILjava/lang/String;I)Z

    move-result v5

    if-nez v5, :cond_4e

    .line 576
    const-string v5, "Native stack dump failed!"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :cond_4e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    return-wide v4
.end method

.method private static dumpJavaTracesTombstoned(ILjava/lang/String;JLcom/android/internal/os/anr/AnrLatencyTracker;)J
    .registers 7
    .param p0, "pid"    # I
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "timeoutMs"    # J
    .param p4, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;

    .line 535
    if-eqz p4, :cond_8

    .line 536
    :try_start_2
    invoke-virtual {p4, p0}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidStarted(I)V

    goto :goto_8

    .line 540
    :catchall_6
    move-exception v0

    goto :goto_12

    .line 538
    :cond_8
    :goto_8
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/am/StackTracesDumpHelper;->dumpJavaTracesTombstoned(ILjava/lang/String;J)J

    move-result-wide v0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_6

    .line 540
    if-eqz p4, :cond_11

    .line 541
    invoke-virtual {p4}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidEnded()V

    .line 538
    :cond_11
    return-wide v0

    .line 540
    :goto_12
    if-eqz p4, :cond_17

    .line 541
    invoke-virtual {p4}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidEnded()V

    .line 543
    :cond_17
    throw v0
.end method

.method public static dumpStackTraces(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/concurrent/Future;Ljava/util/concurrent/Future;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)J
    .registers 31
    .param p0, "tracesFile"    # Ljava/lang/String;
    .param p5, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")J"
        }
    .end annotation

    .line 196
    .local p1, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p2, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .local p3, "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .local p4, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Dumping to "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "ActivityManager"

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    sget v0, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I

    mul-int/lit16 v0, v0, 0x4e20

    int-to-long v7, v0

    .line 208
    .local v7, "remainingTime":J
    const-wide/16 v9, -0x1

    .line 211
    .local v9, "firstPidEnd":J
    const/4 v0, 0x0

    .line 215
    .local v0, "firstPidTempDumpCopied":Z
    const/4 v11, 0x0

    const-string v12, "); deadline exceeded."

    const-wide/16 v13, 0x0

    if-eqz v4, :cond_88

    if-eqz v2, :cond_88

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-lez v15, :cond_88

    .line 216
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 217
    .local v15, "primaryPid":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 218
    .local v16, "start":J
    invoke-static {v1, v4, v7, v8, v5}, Lcom/android/server/am/StackTracesDumpHelper;->copyFirstPidTempDump(Ljava/lang/String;Ljava/util/concurrent/Future;JLcom/android/internal/os/anr/AnrLatencyTracker;)Z

    move-result v0

    .line 220
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    sub-long v18, v18, v16

    .line 221
    .local v18, "timeTaken":J
    sub-long v7, v7, v18

    .line 222
    cmp-long v20, v7, v13

    if-gtz v20, :cond_6d

    .line 223
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Aborting stack trace dump (currently copying primary pid"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return-wide v9

    .line 228
    :cond_6d
    if-eqz v0, :cond_7c

    sget v11, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v15, v11, :cond_7c

    .line 229
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 232
    :cond_7c
    if-eqz v0, :cond_88

    if-eqz v5, :cond_88

    .line 233
    nop

    .line 234
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpAsCommaSeparatedArrayWithHeader()Ljava/lang/String;

    move-result-object v11

    .line 233
    invoke-static {v1, v11}, Lcom/android/server/am/StackTracesDumpHelper;->appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    .end local v15    # "primaryPid":I
    .end local v16    # "start":J
    .end local v18    # "timeTaken":J
    :cond_88
    move-wide v10, v9

    move-wide v8, v7

    move v7, v0

    .end local v0    # "firstPidTempDumpCopied":Z
    .end local v9    # "firstPidEnd":J
    .local v7, "firstPidTempDumpCopied":Z
    .local v8, "remainingTime":J
    .local v10, "firstPidEnd":J
    const-string/jumbo v15, "ms"

    const-string v13, " in "

    if-eqz v2, :cond_14b

    .line 239
    if-eqz v5, :cond_97

    .line 240
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingFirstPidsStarted()V

    .line 243
    :cond_97
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 244
    .local v0, "num":I
    move v14, v7

    .local v14, "i":I
    :goto_9c
    if-ge v14, v0, :cond_141

    .line 245
    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    move/from16 v19, v0

    .end local v0    # "num":I
    .local v19, "num":I
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 247
    .local v0, "pid":I
    if-nez v14, :cond_b2

    sget v4, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v4, v0, :cond_b2

    const/4 v4, 0x1

    goto :goto_b3

    :cond_b2
    const/4 v4, 0x0

    .line 248
    .local v4, "firstPid":Z
    :goto_b3
    move/from16 v18, v7

    .end local v7    # "firstPidTempDumpCopied":Z
    .local v18, "firstPidTempDumpCopied":Z
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Collecting stacks for pid "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-static {v0, v1, v8, v9, v5}, Lcom/android/server/am/StackTracesDumpHelper;->dumpJavaTracesTombstoned(ILjava/lang/String;JLcom/android/internal/os/anr/AnrLatencyTracker;)J

    move-result-wide v2

    .line 251
    .local v2, "timeTaken":J
    sub-long/2addr v8, v2

    .line 252
    const-wide/16 v16, 0x0

    cmp-long v7, v8, v16

    if-gtz v7, :cond_ec

    .line 253
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Aborting stack trace dump (current firstPid="

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    return-wide v10

    .line 258
    :cond_ec
    if-eqz v4, :cond_101

    .line 259
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v10

    .line 261
    if-eqz v5, :cond_101

    .line 262
    nop

    .line 263
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpAsCommaSeparatedArrayWithHeader()Ljava/lang/String;

    move-result-object v7

    .line 262
    invoke-static {v1, v7}, Lcom/android/server/am/StackTracesDumpHelper;->appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    :cond_101
    sget-boolean v7, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v7, :cond_12e

    .line 267
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v0

    .end local v0    # "pid":I
    .local v21, "pid":I
    const-string v0, "Done with pid "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v22, v4

    move-wide v3, v2

    move-object/from16 v2, p1

    .end local v2    # "timeTaken":J
    .end local v4    # "firstPid":Z
    .local v3, "timeTaken":J
    .local v22, "firstPid":Z
    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_135

    .line 266
    .end local v3    # "timeTaken":J
    .end local v21    # "pid":I
    .end local v22    # "firstPid":Z
    .restart local v0    # "pid":I
    .restart local v2    # "timeTaken":J
    .restart local v4    # "firstPid":Z
    :cond_12e
    move/from16 v21, v0

    move/from16 v22, v4

    move-wide v3, v2

    move-object/from16 v2, p1

    .line 244
    .end local v0    # "pid":I
    .end local v2    # "timeTaken":J
    .end local v4    # "firstPid":Z
    :goto_135
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v7, v18

    move/from16 v0, v19

    goto/16 :goto_9c

    .end local v18    # "firstPidTempDumpCopied":Z
    .end local v19    # "num":I
    .local v0, "num":I
    .restart local v7    # "firstPidTempDumpCopied":Z
    :cond_141
    move/from16 v19, v0

    move/from16 v18, v7

    .line 270
    .end local v0    # "num":I
    .end local v7    # "firstPidTempDumpCopied":Z
    .end local v14    # "i":I
    .restart local v18    # "firstPidTempDumpCopied":Z
    .restart local v19    # "num":I
    if-eqz v5, :cond_14d

    .line 271
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingFirstPidsEnded()V

    goto :goto_14d

    .line 238
    .end local v18    # "firstPidTempDumpCopied":Z
    .end local v19    # "num":I
    .restart local v7    # "firstPidTempDumpCopied":Z
    :cond_14b
    move/from16 v18, v7

    .line 276
    .end local v7    # "firstPidTempDumpCopied":Z
    .restart local v18    # "firstPidTempDumpCopied":Z
    :cond_14d
    :goto_14d
    const-string/jumbo v0, "native pids"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lcom/android/server/am/StackTracesDumpHelper;->collectPids(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    .line 278
    .local v4, "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dumpStackTraces nativepids="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    if-eqz v4, :cond_219

    .line 281
    if-eqz v5, :cond_171

    .line 282
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingNativePidsStarted()V

    .line 284
    :cond_171
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_175
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_212

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 285
    .local v7, "pid":I
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v0

    const-string v0, "Collecting stacks for native pid "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    sget v0, Lcom/android/server/am/StackTracesDumpHelper;->NATIVE_DUMP_TIMEOUT_MS:I

    int-to-long v2, v0

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 288
    .local v2, "nativeDumpTimeoutMs":J
    if-eqz v5, :cond_1a7

    .line 289
    invoke-virtual {v5, v7}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidStarted(I)V

    .line 291
    :cond_1a7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v20

    .line 292
    .local v20, "start":J
    const-wide/16 v22, 0x3e8

    move-object/from16 v24, v15

    div-long v14, v2, v22

    long-to-int v0, v14

    invoke-static {v7, v1, v0}, Landroid/os/Debug;->dumpNativeBacktraceToFileTimeout(ILjava/lang/String;I)Z

    .line 294
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    sub-long v14, v14, v20

    .line 295
    .local v14, "timeTaken":J
    if-eqz v5, :cond_1c0

    .line 296
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidEnded()V

    .line 298
    :cond_1c0
    sub-long/2addr v8, v14

    .line 299
    const-wide/16 v16, 0x0

    cmp-long v0, v8, v16

    if-gtz v0, :cond_1df

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Aborting stack trace dump (current native pid="

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return-wide v10

    .line 305
    :cond_1df
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v0, :cond_205

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v22, v2

    .end local v2    # "nativeDumpTimeoutMs":J
    .local v22, "nativeDumpTimeoutMs":J
    const-string v2, "Done with native pid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v2, v24

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_209

    .line 305
    .end local v22    # "nativeDumpTimeoutMs":J
    .restart local v2    # "nativeDumpTimeoutMs":J
    :cond_205
    move-wide/from16 v22, v2

    move-object/from16 v2, v24

    .line 308
    .end local v2    # "nativeDumpTimeoutMs":J
    .end local v7    # "pid":I
    .end local v14    # "timeTaken":J
    .end local v20    # "start":J
    :goto_209
    move-object/from16 v3, p2

    move-object v15, v2

    move-object/from16 v0, v19

    move-object/from16 v2, p1

    goto/16 :goto_175

    .line 309
    :cond_212
    move-object v2, v15

    if-eqz v5, :cond_21a

    .line 310
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingNativePidsEnded()V

    goto :goto_21a

    .line 280
    :cond_219
    move-object v2, v15

    .line 315
    :cond_21a
    :goto_21a
    const-string v0, "extra pids"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lcom/android/server/am/StackTracesDumpHelper;->collectPids(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 317
    .local v7, "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-eqz v3, :cond_242

    .line 319
    :try_start_224
    invoke-interface/range {p3 .. p3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;
    :try_end_22a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_224 .. :try_end_22a} :catch_22e
    .catch Ljava/lang/InterruptedException; {:try_start_224 .. :try_end_22a} :catch_22c

    move-object v7, v0

    .line 324
    :goto_22b
    goto :goto_242

    .line 322
    :catch_22c
    move-exception v0

    goto :goto_230

    .line 320
    :catch_22e
    move-exception v0

    goto :goto_237

    .line 322
    :goto_230
    nop

    .line 323
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v14, "Interrupted while collecting extra pids"

    invoke-static {v6, v14, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_242

    .line 320
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_237
    nop

    .line 321
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    const-string v14, "Failed to collect extra pids"

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v15

    invoke-static {v6, v14, v15}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    goto :goto_22b

    .line 326
    :cond_242
    :goto_242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "dumpStackTraces extraPids="

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    if-eqz v7, :cond_2e2

    .line 329
    if-eqz v5, :cond_25d

    .line 330
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingExtraPidsStarted()V

    .line 332
    :cond_25d
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_261
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2d9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 333
    .local v14, "pid":I
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v0

    const-string v0, "Collecting stacks for extra pid "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    move-object v15, v4

    .end local v4    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v15, "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {v14, v1, v8, v9, v5}, Lcom/android/server/am/StackTracesDumpHelper;->dumpJavaTracesTombstoned(ILjava/lang/String;JLcom/android/internal/os/anr/AnrLatencyTracker;)J

    move-result-wide v3

    .line 336
    .restart local v3    # "timeTaken":J
    sub-long/2addr v8, v3

    .line 337
    const-wide/16 v16, 0x0

    cmp-long v0, v8, v16

    if-gtz v0, :cond_2ab

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Aborting stack trace dump (current extra pid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return-wide v10

    .line 343
    :cond_2ab
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v0, :cond_2cf

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v7

    .end local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v20, "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const-string v7, "Done with extra pid "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2d1

    .line 343
    .end local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_2cf
    move-object/from16 v20, v7

    .line 346
    .end local v3    # "timeTaken":J
    .end local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v14    # "pid":I
    .restart local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :goto_2d1
    move-object/from16 v3, p3

    move-object v4, v15

    move-object/from16 v0, v19

    move-object/from16 v7, v20

    goto :goto_261

    .line 347
    .end local v15    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v4    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_2d9
    move-object v15, v4

    move-object/from16 v20, v7

    .end local v4    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v15    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-eqz v5, :cond_2e5

    .line 348
    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingExtraPidsEnded()V

    goto :goto_2e5

    .line 328
    .end local v15    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v4    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_2e2
    move-object v15, v4

    move-object/from16 v20, v7

    .line 352
    .end local v4    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v7    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v15    # "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v20    # "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_2e5
    :goto_2e5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "----- dumping ended at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/server/am/StackTracesDumpHelper;->appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    const-string v0, "Done dumping"

    invoke-static {v6, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    return-wide v10
.end method

.method public static dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;
    .registers 21
    .param p1, "processCpuTracker"    # Lcom/android/internal/os/ProcessCpuTracker;
    .param p2, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p4, "logExceptionCreatingFile"    # Ljava/io/StringWriter;
    .param p5, "subject"    # Ljava/lang/String;
    .param p6, "criticalEventSection"    # Ljava/lang/String;
    .param p7, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/android/internal/os/ProcessCpuTracker;",
            "Landroid/util/SparseBooleanArray;",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/io/StringWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")",
            "Ljava/io/File;"
        }
    .end annotation

    .line 109
    .local p0, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p3, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    move-object/from16 v11, p8

    invoke-static/range {v0 .. v11}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/Executor;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;
    .registers 19
    .param p1, "processCpuTracker"    # Lcom/android/internal/os/ProcessCpuTracker;
    .param p2, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p4, "logExceptionCreatingFile"    # Ljava/io/StringWriter;
    .param p5, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/android/internal/os/ProcessCpuTracker;",
            "Landroid/util/SparseBooleanArray;",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/io/StringWriter;",
            "Ljava/util/concurrent/Executor;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")",
            "Ljava/io/File;"
        }
    .end annotation

    .line 95
    .local p0, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p3, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v9, p5

    move-object/from16 v11, p6

    invoke-static/range {v0 .. v11}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;
    .registers 30
    .param p1, "processCpuTracker"    # Lcom/android/internal/os/ProcessCpuTracker;
    .param p2, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p4, "logExceptionCreatingFile"    # Ljava/io/StringWriter;
    .param p5, "firstPidEndOffset"    # Ljava/util/concurrent/atomic/AtomicLong;
    .param p6, "subject"    # Ljava/lang/String;
    .param p7, "criticalEventSection"    # Ljava/lang/String;
    .param p8, "memoryHeaders"    # Ljava/lang/String;
    .param p9, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p11, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/android/internal/os/ProcessCpuTracker;",
            "Landroid/util/SparseBooleanArray;",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/io/StringWriter;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")",
            "Ljava/io/File;"
        }
    .end annotation

    .line 126
    .local p0, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p3, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .local p10, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p8

    move-object/from16 v13, p11

    const-string v7, "ActivityManager"

    if-eqz v13, :cond_1b

    .line 127
    :try_start_12
    invoke-virtual/range {p11 .. p11}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesStarted()V

    goto :goto_1b

    .line 182
    :catchall_16
    move-exception v0

    move-object/from16 v15, p9

    goto/16 :goto_f6

    .line 130
    :cond_1b
    :goto_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dumpStackTraces pids="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    const/4 v8, 0x0

    if-eqz v1, :cond_38

    .line 135
    new-instance v0, Lcom/android/server/am/StackTracesDumpHelper$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1, v2, v13}, Lcom/android/server/am/StackTracesDumpHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)V
    :try_end_37
    .catchall {:try_start_12 .. :try_end_37} :catchall_16

    goto :goto_39

    :cond_38
    move-object v0, v8

    :goto_39
    move-object v14, v0

    .line 136
    .local v14, "extraPidsSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    const/4 v0, 0x0

    .line 137
    .local v0, "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    if-eqz v14, :cond_4b

    .line 138
    nop

    .line 139
    move-object/from16 v15, p9

    :try_start_40
    invoke-static {v14, v15}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v9

    move-object v0, v9

    move-object/from16 v16, v0

    goto :goto_4f

    .line 182
    .end local v0    # "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v14    # "extraPidsSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    :catchall_48
    move-exception v0

    goto/16 :goto_f6

    .line 137
    .restart local v0    # "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .restart local v14    # "extraPidsSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    :cond_4b
    move-object/from16 v15, p9

    move-object/from16 v16, v0

    .line 142
    .end local v0    # "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .local v16, "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    :goto_4f
    new-instance v0, Ljava/io/File;

    const-string v9, "/data/anr"

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_56
    .catchall {:try_start_40 .. :try_end_56} :catchall_48

    move-object/from16 v17, v0

    .line 149
    .local v17, "tracesDir":Ljava/io/File;
    :try_start_58
    invoke-static/range {v17 .. v17}, Lcom/android/server/am/StackTracesDumpHelper;->createAnrDumpFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5c} :catch_d3
    .catchall {:try_start_58 .. :try_end_5c} :catchall_48

    .line 161
    .local v0, "tracesFile":Ljava/io/File;
    nop

    .line 163
    if-nez v5, :cond_63

    if-nez p7, :cond_63

    if-eqz v6, :cond_b1

    .line 164
    :cond_63
    :try_start_63
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6c
    .catchall {:try_start_63 .. :try_end_6c} :catchall_48

    .line 165
    const-string v9, ""

    if-eqz v5, :cond_87

    :try_start_70
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Subject: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_88

    :cond_87
    move-object v10, v9

    :goto_88
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    if-eqz v6, :cond_9f

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\n\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_a0

    :cond_9f
    move-object v10, v9

    :goto_a0
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    if-eqz p7, :cond_a7

    move-object/from16 v9, p7

    :cond_a7
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 164
    invoke-static {v7, v8}, Lcom/android/server/am/StackTracesDumpHelper;->appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    :cond_b1
    nop

    .line 171
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 170
    move-object/from16 v8, p0

    move-object/from16 v9, p3

    move-object/from16 v10, v16

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    invoke-static/range {v7 .. v12}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/concurrent/Future;Ljava/util/concurrent/Future;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)J

    move-result-wide v7

    .line 173
    .local v7, "firstPidEndPos":J
    if-eqz v4, :cond_c9

    .line 174
    invoke-virtual {v4, v7, v8}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 178
    :cond_c9
    invoke-static/range {v17 .. v17}, Lcom/android/server/am/StackTracesDumpHelper;->maybePruneOldTraces(Ljava/io/File;)V
    :try_end_cc
    .catchall {:try_start_70 .. :try_end_cc} :catchall_48

    .line 180
    nop

    .line 182
    if-eqz v13, :cond_d2

    .line 183
    invoke-virtual/range {p11 .. p11}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesEnded()V

    .line 180
    :cond_d2
    return-object v0

    .line 150
    .end local v0    # "tracesFile":Ljava/io/File;
    .end local v7    # "firstPidEndPos":J
    :catch_d3
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 151
    .local v0, "e":Ljava/io/IOException;
    :try_start_d6
    const-string v9, "Exception creating ANR dump file:"

    invoke-static {v7, v9, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    if-eqz v3, :cond_ea

    .line 153
    const-string v7, "----- Exception creating ANR dump file -----\n"

    invoke-virtual {v3, v7}, Ljava/io/StringWriter;->append(Ljava/lang/CharSequence;)Ljava/io/StringWriter;

    .line 155
    new-instance v7, Ljava/io/PrintWriter;

    invoke-direct {v7, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v7}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 157
    :cond_ea
    if-eqz v13, :cond_ef

    .line 158
    invoke-virtual/range {p11 .. p11}, Lcom/android/internal/os/anr/AnrLatencyTracker;->anrSkippedDumpStackTraces()V
    :try_end_ef
    .catchall {:try_start_d6 .. :try_end_ef} :catchall_48

    .line 160
    :cond_ef
    nop

    .line 182
    if-eqz v13, :cond_f5

    .line 183
    invoke-virtual/range {p11 .. p11}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesEnded()V

    .line 160
    :cond_f5
    return-object v8

    .line 182
    .end local v0    # "e":Ljava/io/IOException;
    .end local v14    # "extraPidsSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v16    # "extraPidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v17    # "tracesDir":Ljava/io/File;
    :goto_f6
    if-eqz v13, :cond_fb

    .line 183
    invoke-virtual/range {p11 .. p11}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesEnded()V

    .line 185
    :cond_fb
    throw v0
.end method

.method public static dumpStackTracesTempFile(ILcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;
    .registers 8
    .param p0, "pid"    # I
    .param p1, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;

    .line 365
    const-string v0, "ActivityManager"

    if-eqz p1, :cond_b

    .line 366
    :try_start_4
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileStarted()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_b

    .line 405
    :catchall_8
    move-exception v0

    goto/16 :goto_d6

    .line 371
    :cond_b
    :goto_b
    :try_start_b
    const-string/jumbo v1, "temp_anr_"

    const-string v2, ".txt"

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/anr"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2, v3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 373
    .local v1, "tmpTracesFile":Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "created ANR temporary file:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_33} :catch_c2
    .catchall {:try_start_b .. :try_end_33} :catchall_8

    .line 380
    nop

    .line 382
    :try_start_34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Collecting stacks for pid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " into temporary file "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    if-eqz p1, :cond_59

    .line 385
    invoke-virtual {p1, p0}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidStarted(I)V

    .line 387
    :cond_59
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/server/am/StackTracesDumpHelper;->TEMP_DUMP_TIME_LIMIT:I

    int-to-long v3, v3

    invoke-static {p0, v2, v3, v4}, Lcom/android/server/am/StackTracesDumpHelper;->dumpJavaTracesTombstoned(ILjava/lang/String;J)J

    move-result-wide v2

    .line 389
    .local v2, "timeTaken":J
    if-eqz p1, :cond_69

    .line 390
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpingPidEnded()V

    .line 392
    :cond_69
    sget v4, Lcom/android/server/am/StackTracesDumpHelper;->TEMP_DUMP_TIME_LIMIT:I

    int-to-long v4, v4

    cmp-long v4, v4, v2

    if-gtz v4, :cond_8e

    .line 393
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Aborted stack trace dump (current primary pid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "); deadline exceeded."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    if-eqz p1, :cond_8e

    .line 396
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileTimedOut()V

    .line 399
    :cond_8e
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v4, :cond_bb

    .line 400
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Done with primary pid "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "ms dumped into temporary file "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 400
    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bb
    .catchall {:try_start_34 .. :try_end_bb} :catchall_8

    .line 403
    :cond_bb
    nop

    .line 405
    if-eqz p1, :cond_c1

    .line 406
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileEnded()V

    .line 403
    :cond_c1
    return-object v1

    .line 374
    .end local v1    # "tmpTracesFile":Ljava/io/File;
    .end local v2    # "timeTaken":J
    :catch_c2
    move-exception v1

    nop

    .line 375
    .local v1, "e":Ljava/io/IOException;
    :try_start_c4
    const-string v2, "Exception creating temporary ANR dump file:"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 376
    if-eqz p1, :cond_ce

    .line 377
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileCreationFailed()V
    :try_end_ce
    .catchall {:try_start_c4 .. :try_end_ce} :catchall_8

    .line 379
    :cond_ce
    nop

    .line 405
    if-eqz p1, :cond_d4

    .line 406
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileEnded()V

    .line 379
    :cond_d4
    const/4 v0, 0x0

    return-object v0

    .line 405
    .end local v1    # "e":Ljava/io/IOException;
    :goto_d6
    if-eqz p1, :cond_db

    .line 406
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->dumpStackTracesTempFileEnded()V

    .line 408
    :cond_db
    throw v0
.end method

.method private static getExtraPids(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/util/ArrayList;
    .registers 10
    .param p0, "processCpuTracker"    # Lcom/android/internal/os/ProcessCpuTracker;
    .param p1, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p2, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/os/ProcessCpuTracker;",
            "Landroid/util/SparseBooleanArray;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 463
    if-eqz p2, :cond_5

    .line 464
    invoke-virtual {p2}, Lcom/android/internal/os/anr/AnrLatencyTracker;->processCpuTrackerMethodsCalled()V

    .line 466
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 467
    .local v0, "extraPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    monitor-enter p0

    .line 468
    :try_start_b
    invoke-virtual {p0}, Lcom/android/internal/os/ProcessCpuTracker;->init()V

    .line 469
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_81

    .line 471
    const-wide/16 v1, 0xc8

    :try_start_11
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_14} :catch_15

    .line 473
    goto :goto_16

    .line 472
    :catch_15
    move-exception v1

    .line 475
    :goto_16
    monitor-enter p0

    .line 476
    :try_start_17
    invoke-virtual {p0}, Lcom/android/internal/os/ProcessCpuTracker;->update()V

    .line 478
    invoke-virtual {p0}, Lcom/android/internal/os/ProcessCpuTracker;->countWorkingStats()I

    move-result v1

    .line 479
    .local v1, "workingStatsNumber":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1f
    if-ge v2, v1, :cond_78

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_78

    .line 480
    invoke-virtual {p0, v2}, Lcom/android/internal/os/ProcessCpuTracker;->getWorkingStats(I)Lcom/android/internal/os/ProcessCpuTracker$Stats;

    move-result-object v3

    .line 481
    .local v3, "stats":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    iget v4, v3, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {p1, v4}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v4

    if-ltz v4, :cond_5d

    .line 482
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v4, :cond_53

    .line 483
    const-string v4, "ActivityManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Collecting stacks for extra pid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_53

    .line 493
    .end local v1    # "workingStatsNumber":I
    .end local v2    # "i":I
    .end local v3    # "stats":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    :catchall_51
    move-exception v1

    goto :goto_7f

    .line 486
    .restart local v1    # "workingStatsNumber":I
    .restart local v2    # "i":I
    .restart local v3    # "stats":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    :cond_53
    :goto_53
    iget v4, v3, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_75

    .line 488
    :cond_5d
    const-string v4, "ActivityManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Skipping next CPU consuming process, not a java proc: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    .end local v3    # "stats":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    :goto_75
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 493
    .end local v1    # "workingStatsNumber":I
    .end local v2    # "i":I
    :cond_78
    monitor-exit p0
    :try_end_79
    .catchall {:try_start_17 .. :try_end_79} :catchall_51

    .line 494
    if-eqz p2, :cond_7e

    .line 495
    invoke-virtual {p2}, Lcom/android/internal/os/anr/AnrLatencyTracker;->processCpuTrackerMethodsReturned()V

    .line 497
    :cond_7e
    return-object v0

    .line 493
    :goto_7f
    :try_start_7f
    monitor-exit p0
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_51

    throw v1

    .line 469
    :catchall_81
    move-exception v1

    :try_start_82
    monitor-exit p0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    throw v1
.end method

.method private static synthetic lambda$dumpStackTraces$0(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/util/ArrayList;
    .registers 4
    .param p0, "processCpuTracker"    # Lcom/android/internal/os/ProcessCpuTracker;
    .param p1, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p2, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;

    .line 135
    invoke-static {p0, p1, p2}, Lcom/android/server/am/StackTracesDumpHelper;->getExtraPids(Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method private static maybePruneOldTraces(Ljava/io/File;)V
    .registers 14
    .param p0, "tracesDir"    # Ljava/io/File;

    .line 508
    const-string v0, "ActivityManager"

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 509
    .local v1, "files":[Ljava/io/File;
    if-nez v1, :cond_9

    return-void

    .line 511
    :cond_9
    const-string/jumbo v2, "tombstoned.max_anr_count"

    const/16 v3, 0x40

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 512
    .local v2, "max":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 514
    .local v3, "now":J
    :try_start_16
    new-instance v5, Lcom/android/server/am/StackTracesDumpHelper$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/am/StackTracesDumpHelper$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v5}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v5

    invoke-static {v1, v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 516
    const-string/jumbo v5, "ro.boot.journey.customer"

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_32

    const/4 v5, 0x1

    goto :goto_33

    :cond_32
    const/4 v5, 0x7

    .line 517
    .local v5, "n":I
    :goto_33
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_34
    array-length v7, v1

    if-ge v6, v7, :cond_70

    .line 518
    mul-int v7, v2, v5

    if-gt v6, v7, :cond_4c

    aget-object v7, v1, v6

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    sub-long v7, v3, v7

    const-wide/32 v9, 0x5265c00

    int-to-long v11, v5

    mul-long/2addr v11, v9

    cmp-long v7, v7, v11

    if-lez v7, :cond_6d

    :cond_4c
    goto :goto_4f

    .line 525
    .end local v5    # "n":I
    .end local v6    # "i":I
    :catch_4d
    move-exception v5

    goto :goto_72

    .line 519
    .restart local v5    # "n":I
    .restart local v6    # "i":I
    :goto_4f
    aget-object v7, v1, v6

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v7

    if-nez v7, :cond_6d

    .line 520
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unable to prune stale trace file: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v1, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_6d} :catch_4d

    .line 517
    :cond_6d
    add-int/lit8 v6, v6, 0x1

    goto :goto_34

    :cond_70
    nop

    .line 529
    .end local v5    # "n":I
    .end local v6    # "i":I
    goto :goto_79

    .line 525
    :goto_72
    nop

    .line 528
    .local v5, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v6, "tombstone modification times changed while sorting; not pruning"

    invoke-static {v0, v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 530
    .end local v5    # "e":Ljava/lang/IllegalArgumentException;
    :goto_79
    return-void
.end method

.method private static writeUptimeStartHeaderForPid(ILjava/lang/String;)I
    .registers 5
    .param p0, "pid"    # I
    .param p1, "fileName"    # Ljava/lang/String;

    .line 598
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----- dumping pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 599
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 598
    invoke-static {p1, v0}, Lcom/android/server/am/StackTracesDumpHelper;->appendtoANRFile(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method
