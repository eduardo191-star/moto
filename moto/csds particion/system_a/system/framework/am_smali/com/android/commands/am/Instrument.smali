.class public Lcom/android/commands/am/Instrument;
.super Ljava/lang/Object;
.source "Instrument.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/commands/am/Instrument$ProtoStatusReporter;,
        Lcom/android/commands/am/Instrument$TextStatusReporter;,
        Lcom/android/commands/am/Instrument$InstrumentationWatcher;,
        Lcom/android/commands/am/Instrument$StatusReporter;
    }
.end annotation


# static fields
.field public static final DEFAULT_LOG_DIR:Ljava/lang/String; = "instrument-logs"

.field private static final STATUS_TEST_FAILED_ASSERTION:I = -0x1

.field private static final STATUS_TEST_FAILED_OTHER:I = -0x2

.field private static final STATUS_TEST_PASSED:I = 0x0

.field private static final STATUS_TEST_STARTED:I = 0x1

.field private static final TAG:Ljava/lang/String; = "am"


# instance fields
.field public abi:Ljava/lang/String;

.field public alwaysCheckSignature:Z

.field public args:Landroid/os/Bundle;

.field public captureLogcat:Z

.field public componentNameArg:Ljava/lang/String;

.field public disableHiddenApiChecks:Z

.field public disableIsolatedStorage:Z

.field public disableTestApiChecks:Z

.field public instrumentSdkInSandbox:Z

.field public instrumentSdkSandbox:Z

.field logPath:Ljava/lang/String;

.field private final mAm:Landroid/app/IActivityManager;

.field private final mPm:Landroid/content/pm/IPackageManager;

.field private final mWm:Landroid/view/IWindowManager;

.field public noRestart:Z

.field public noWindowAnimation:Z

.field public profileFile:Ljava/lang/String;

.field protoFile:Z

.field protoStd:Z

.field public rawMode:Z

.field public userId:I

.field public wait:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmAm(Lcom/android/commands/am/Instrument;)Landroid/app/IActivityManager;
    .registers 1

    iget-object p0, p0, Lcom/android/commands/am/Instrument;->mAm:Landroid/app/IActivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smreadLogcat(J)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/commands/am/Instrument;->readLogcat(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smsorted(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 1

    invoke-static {p0}, Lcom/android/commands/am/Instrument;->sorted(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/app/IActivityManager;Landroid/content/pm/IPackageManager;)V
    .registers 6
    .param p1, "am"    # Landroid/app/IActivityManager;
    .param p2, "pm"    # Landroid/content/pm/IPackageManager;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/commands/am/Instrument;->profileFile:Ljava/lang/String;

    .line 86
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->wait:Z

    .line 87
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->rawMode:Z

    .line 88
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/commands/am/Instrument;->captureLogcat:Z

    .line 89
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->protoStd:Z

    .line 90
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->protoFile:Z

    .line 91
    iput-object v0, p0, Lcom/android/commands/am/Instrument;->logPath:Ljava/lang/String;

    .line 92
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->noWindowAnimation:Z

    .line 93
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->disableHiddenApiChecks:Z

    .line 94
    iput-boolean v2, p0, Lcom/android/commands/am/Instrument;->disableTestApiChecks:Z

    .line 95
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->disableIsolatedStorage:Z

    .line 96
    iput-object v0, p0, Lcom/android/commands/am/Instrument;->abi:Ljava/lang/String;

    .line 97
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->noRestart:Z

    .line 98
    const/4 v0, -0x2

    iput v0, p0, Lcom/android/commands/am/Instrument;->userId:I

    .line 99
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/android/commands/am/Instrument;->args:Landroid/os/Bundle;

    .line 102
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->alwaysCheckSignature:Z

    .line 103
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->instrumentSdkSandbox:Z

    .line 104
    iput-boolean v1, p0, Lcom/android/commands/am/Instrument;->instrumentSdkInSandbox:Z

    .line 110
    iput-object p1, p0, Lcom/android/commands/am/Instrument;->mAm:Landroid/app/IActivityManager;

    .line 111
    iput-object p2, p0, Lcom/android/commands/am/Instrument;->mPm:Landroid/content/pm/IPackageManager;

    .line 112
    const-string v0, "window"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IWindowManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindowManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    .line 113
    return-void
.end method

.method private parseComponentName(Ljava/lang/String;)Landroid/content/ComponentName;
    .registers 11
    .param p1, "cnArg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 428
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 429
    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 430
    .local v0, "cn":Landroid/content/ComponentName;
    if-eqz v0, :cond_f

    .line 431
    return-object v0

    .line 430
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bad component name: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 433
    .end local v0    # "cn":Landroid/content/ComponentName;
    :cond_28
    iget-object v0, p0, Lcom/android/commands/am/Instrument;->mPm:Landroid/content/pm/IPackageManager;

    const/4 v1, 0x0

    iget v2, p0, Lcom/android/commands/am/Instrument;->userId:I

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3, v2}, Landroid/content/pm/IPackageManager;->queryInstrumentationAsUser(Ljava/lang/String;II)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    .line 434
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 436
    .local v0, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/InstrumentationInfo;>;"
    if-nez v0, :cond_3a

    move v1, v3

    goto :goto_3e

    :cond_3a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 437
    .local v1, "numInfos":I
    :goto_3e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 438
    .local v2, "cns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ComponentName;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_44
    if-ge v4, v1, :cond_63

    .line 439
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/InstrumentationInfo;

    .line 441
    .local v5, "info":Landroid/content/pm/InstrumentationInfo;
    new-instance v6, Landroid/content/ComponentName;

    iget-object v7, v5, Landroid/content/pm/InstrumentationInfo;->packageName:Ljava/lang/String;

    iget-object v8, v5, Landroid/content/pm/InstrumentationInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    .local v6, "c":Landroid/content/ComponentName;
    iget-object v7, v5, Landroid/content/pm/InstrumentationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_60

    .line 443
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 438
    .end local v5    # "info":Landroid/content/pm/InstrumentationInfo;
    .end local v6    # "c":Landroid/content/ComponentName;
    :cond_60
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    .line 447
    .end local v4    # "i":I
    :cond_63
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eqz v4, :cond_be

    .line 449
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_77

    .line 450
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    return-object v3

    .line 452
    :cond_77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 453
    .local v3, "cnsStr":Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 454
    .local v4, "numCns":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_81
    if-ge v5, v4, :cond_98

    .line 455
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    const-string v6, ", "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    add-int/lit8 v5, v5, 0x1

    goto :goto_81

    .line 460
    .end local v5    # "i":I
    :cond_98
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 462
    new-instance v5, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Found multiple instrumentations: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 463
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 448
    .end local v3    # "cnsStr":Ljava/lang/StringBuilder;
    .end local v4    # "numCns":I
    :cond_be
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No instrumentation found for: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static readLogcat(J)Ljava/lang/String;
    .registers 11
    .param p0, "startTimeMs"    # J

    .line 577
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 578
    .local v0, "format":Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 581
    .local v7, "timestamp":Ljava/lang/String;
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v8, 0x0

    new-array v2, v8, [Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const-string v2, "logcat"

    const-string v3, "-d"

    const-string v4, "-v"

    const-string v5, "threadtime,uid"

    const-string v6, "-T"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v2

    .line 582
    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->command([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 583
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 586
    .local v1, "process":Ljava/lang/Process;
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 589
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 590
    .local v2, "str":Ljava/lang/StringBuilder;
    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 591
    .local v3, "reader":Ljava/io/InputStreamReader;
    const/16 v4, 0x1000

    new-array v4, v4, [C

    .line 593
    .local v4, "buffer":[C
    :cond_47
    :goto_47
    array-length v5, v4

    invoke-virtual {v3, v4, v8, v5}, Ljava/io/InputStreamReader;->read([CII)I

    move-result v5

    move v6, v5

    .local v6, "amt":I
    if-ltz v5, :cond_55

    .line 594
    if-lez v6, :cond_47

    .line 595
    invoke-virtual {v2, v4, v8, v6}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_54} :catch_5f

    goto :goto_47

    .line 600
    :cond_55
    :try_start_55
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_58
    .catch Ljava/lang/InterruptedException; {:try_start_55 .. :try_end_58} :catch_59
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_5f

    .line 603
    goto :goto_5a

    .line 601
    :catch_59
    move-exception v5

    .line 605
    :goto_5a
    :try_start_5a
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5e} :catch_5f

    return-object v5

    .line 607
    .end local v0    # "format":Ljava/text/SimpleDateFormat;
    .end local v1    # "process":Ljava/lang/Process;
    .end local v2    # "str":Ljava/lang/StringBuilder;
    .end local v3    # "reader":Ljava/io/InputStreamReader;
    .end local v4    # "buffer":[C
    .end local v6    # "amt":I
    .end local v7    # "timestamp":Ljava/lang/String;
    :catch_5f
    move-exception v0

    .line 608
    .local v0, "ex":Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error reading logcat command:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static sorted(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 145
    .local p0, "list":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 146
    .local v0, "copy":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 147
    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 472
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 473
    .local v2, "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    const/4 v3, 0x0

    .line 477
    .local v3, "oldAnims":[F
    const/4 v4, 0x1

    :try_start_5
    iget-boolean v0, v1, Lcom/android/commands/am/Instrument;->protoFile:Z

    if-nez v0, :cond_1b

    iget-boolean v0, v1, Lcom/android/commands/am/Instrument;->protoStd:Z

    if-eqz v0, :cond_e

    goto :goto_1b

    .line 479
    :cond_e
    iget-boolean v0, v1, Lcom/android/commands/am/Instrument;->wait:Z

    if-eqz v0, :cond_21

    .line 480
    new-instance v0, Lcom/android/commands/am/Instrument$TextStatusReporter;

    iget-boolean v5, v1, Lcom/android/commands/am/Instrument;->rawMode:Z

    invoke-direct {v0, v1, v5}, Lcom/android/commands/am/Instrument$TextStatusReporter;-><init>(Lcom/android/commands/am/Instrument;Z)V

    move-object v2, v0

    goto :goto_21

    .line 478
    :cond_1b
    :goto_1b
    new-instance v0, Lcom/android/commands/am/Instrument$ProtoStatusReporter;

    invoke-direct {v0, v1}, Lcom/android/commands/am/Instrument$ProtoStatusReporter;-><init>(Lcom/android/commands/am/Instrument;)V

    move-object v2, v0

    .line 484
    :cond_21
    :goto_21
    const/4 v0, 0x0

    .line 485
    .local v0, "watcher":Lcom/android/commands/am/Instrument$InstrumentationWatcher;
    const/4 v5, 0x0

    .line 486
    .local v5, "connection":Landroid/app/UiAutomationConnection;
    if-eqz v2, :cond_31

    .line 487
    new-instance v6, Lcom/android/commands/am/Instrument$InstrumentationWatcher;

    invoke-direct {v6, v1, v2}, Lcom/android/commands/am/Instrument$InstrumentationWatcher;-><init>(Lcom/android/commands/am/Instrument;Lcom/android/commands/am/Instrument$StatusReporter;)V

    move-object v0, v6

    .line 488
    new-instance v6, Landroid/app/UiAutomationConnection;

    invoke-direct {v6}, Landroid/app/UiAutomationConnection;-><init>()V

    move-object v5, v6

    .line 492
    :cond_31
    iget-boolean v6, v1, Lcom/android/commands/am/Instrument;->noWindowAnimation:Z

    const/4 v15, 0x0

    if-eqz v6, :cond_4e

    .line 493
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    invoke-interface {v6}, Landroid/view/IWindowManager;->getAnimationScales()[F

    move-result-object v6

    move-object v3, v6

    .line 494
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    const/4 v7, 0x0

    invoke-interface {v6, v15, v7}, Landroid/view/IWindowManager;->setAnimationScale(IF)V

    .line 495
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    invoke-interface {v6, v4, v7}, Landroid/view/IWindowManager;->setAnimationScale(IF)V

    .line 496
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    const/4 v8, 0x2

    invoke-interface {v6, v8, v7}, Landroid/view/IWindowManager;->setAnimationScale(IF)V

    .line 500
    :cond_4e
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->componentNameArg:Ljava/lang/String;

    invoke-direct {v1, v6}, Lcom/android/commands/am/Instrument;->parseComponentName(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7

    .line 503
    .local v7, "cn":Landroid/content/ComponentName;
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->abi:Ljava/lang/String;

    if-eqz v6, :cond_95

    .line 505
    sget-object v6, Landroid/os/Build;->MTK_HBT_SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v6, v6

    if-lez v6, :cond_60

    .line 506
    sget-object v6, Landroid/os/Build;->MTK_HBT_SUPPORTED_ABIS:[Ljava/lang/String;

    goto :goto_62

    .line 507
    :cond_60
    sget-object v6, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    :goto_62
    nop

    .line 508
    .local v6, "supportedAbis":[Ljava/lang/String;
    const/4 v8, 0x0

    .line 509
    .local v8, "matched":Z
    array-length v9, v6

    move v10, v15

    :goto_66
    if-ge v10, v9, :cond_77

    aget-object v11, v6, v10

    .line 510
    .local v11, "supportedAbi":Ljava/lang/String;
    iget-object v12, v1, Lcom/android/commands/am/Instrument;->abi:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_74

    .line 511
    const/4 v8, 0x1

    .line 512
    goto :goto_77

    .line 509
    .end local v11    # "supportedAbi":Ljava/lang/String;
    :cond_74
    add-int/lit8 v10, v10, 0x1

    goto :goto_66

    .line 515
    :cond_77
    :goto_77
    if-eqz v8, :cond_7a

    goto :goto_95

    .line 516
    :cond_7a
    new-instance v9, Landroid/util/AndroidException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "INSTRUMENTATION_FAILED: Unsupported instruction set "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v1, Lcom/android/commands/am/Instrument;->abi:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/util/AndroidException;-><init>(Ljava/lang/String;)V

    .end local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .end local v3    # "oldAnims":[F
    .end local p0    # "this":Lcom/android/commands/am/Instrument;
    throw v9

    .line 522
    .end local v6    # "supportedAbis":[Ljava/lang/String;
    .end local v8    # "matched":Z
    .restart local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .restart local v3    # "oldAnims":[F
    .restart local p0    # "this":Lcom/android/commands/am/Instrument;
    :cond_95
    :goto_95
    const/4 v6, 0x0

    .line 523
    .local v6, "flags":I
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->disableHiddenApiChecks:Z

    if-eqz v8, :cond_9c

    .line 524
    or-int/lit8 v6, v6, 0x1

    .line 526
    :cond_9c
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->disableTestApiChecks:Z

    if-eqz v8, :cond_a2

    .line 527
    or-int/lit8 v6, v6, 0x4

    .line 529
    :cond_a2
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->disableIsolatedStorage:Z

    if-eqz v8, :cond_a8

    .line 530
    or-int/lit8 v6, v6, 0x2

    .line 532
    :cond_a8
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->noRestart:Z

    if-eqz v8, :cond_ae

    .line 533
    or-int/lit8 v6, v6, 0x8

    .line 535
    :cond_ae
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->alwaysCheckSignature:Z

    if-eqz v8, :cond_b4

    .line 536
    or-int/lit8 v6, v6, 0x10

    .line 538
    :cond_b4
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->instrumentSdkSandbox:Z

    if-eqz v8, :cond_ba

    .line 539
    or-int/lit8 v6, v6, 0x20

    .line 541
    :cond_ba
    iget-boolean v8, v1, Lcom/android/commands/am/Instrument;->instrumentSdkInSandbox:Z

    if-eqz v8, :cond_c3

    .line 542
    or-int/lit8 v6, v6, 0x40

    move/from16 v16, v6

    goto :goto_c5

    .line 541
    :cond_c3
    move/from16 v16, v6

    .line 544
    .end local v6    # "flags":I
    .local v16, "flags":I
    :goto_c5
    iget-object v6, v1, Lcom/android/commands/am/Instrument;->mAm:Landroid/app/IActivityManager;

    iget-object v8, v1, Lcom/android/commands/am/Instrument;->profileFile:Ljava/lang/String;

    iget-object v10, v1, Lcom/android/commands/am/Instrument;->args:Landroid/os/Bundle;

    iget v13, v1, Lcom/android/commands/am/Instrument;->userId:I

    iget-object v14, v1, Lcom/android/commands/am/Instrument;->abi:Ljava/lang/String;

    move/from16 v9, v16

    move-object v11, v0

    move-object v12, v5

    invoke-interface/range {v6 .. v14}, Landroid/app/IActivityManager;->startInstrumentation(Landroid/content/ComponentName;Ljava/lang/String;ILandroid/os/Bundle;Landroid/app/IInstrumentationWatcher;Landroid/app/IUiAutomationConnection;ILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f9

    .line 550
    if-eqz v0, :cond_ee

    .line 551
    invoke-virtual {v0}, Lcom/android/commands/am/Instrument$InstrumentationWatcher;->waitForFinish()Z

    move-result v6

    if-nez v6, :cond_ee

    .line 552
    const-string v6, "INSTRUMENTATION_ABORTED: System has crashed."

    invoke-interface {v2, v6, v15}, Lcom/android/commands/am/Instrument$StatusReporter;->onError(Ljava/lang/String;Z)V
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e6} :catch_118
    .catchall {:try_start_5 .. :try_end_e6} :catchall_116

    .line 566
    if-eqz v3, :cond_ed

    .line 567
    iget-object v4, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    invoke-interface {v4, v3}, Landroid/view/IWindowManager;->setAnimationScales([F)V

    .line 553
    :cond_ed
    return-void

    .line 566
    .end local v0    # "watcher":Lcom/android/commands/am/Instrument$InstrumentationWatcher;
    .end local v5    # "connection":Landroid/app/UiAutomationConnection;
    .end local v7    # "cn":Landroid/content/ComponentName;
    .end local v16    # "flags":I
    :cond_ee
    if-eqz v3, :cond_f5

    .line 567
    iget-object v0, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    invoke-interface {v0, v3}, Landroid/view/IWindowManager;->setAnimationScales([F)V

    .line 571
    :cond_f5
    invoke-static {v15}, Ljava/lang/System;->exit(I)V

    .line 572
    return-void

    .line 546
    .restart local v0    # "watcher":Lcom/android/commands/am/Instrument$InstrumentationWatcher;
    .restart local v5    # "connection":Landroid/app/UiAutomationConnection;
    .restart local v7    # "cn":Landroid/content/ComponentName;
    .restart local v16    # "flags":I
    :cond_f9
    :try_start_f9
    new-instance v6, Landroid/util/AndroidException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "INSTRUMENTATION_FAILED: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/util/AndroidException;-><init>(Ljava/lang/String;)V

    .end local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .end local v3    # "oldAnims":[F
    .end local p0    # "this":Lcom/android/commands/am/Instrument;
    throw v6
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_f9 .. :try_end_116} :catch_118
    .catchall {:try_start_f9 .. :try_end_116} :catchall_116

    .line 566
    .end local v0    # "watcher":Lcom/android/commands/am/Instrument$InstrumentationWatcher;
    .end local v5    # "connection":Landroid/app/UiAutomationConnection;
    .end local v7    # "cn":Landroid/content/ComponentName;
    .end local v16    # "flags":I
    .restart local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .restart local v3    # "oldAnims":[F
    .restart local p0    # "this":Lcom/android/commands/am/Instrument;
    :catchall_116
    move-exception v0

    goto :goto_124

    .line 556
    :catch_118
    move-exception v0

    .line 558
    .local v0, "ex":Ljava/lang/Exception;
    if-eqz v2, :cond_122

    .line 559
    :try_start_11b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v4}, Lcom/android/commands/am/Instrument$StatusReporter;->onError(Ljava/lang/String;Z)V

    .line 563
    :cond_122
    nop

    .end local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .end local v3    # "oldAnims":[F
    .end local p0    # "this":Lcom/android/commands/am/Instrument;
    throw v0
    :try_end_124
    .catchall {:try_start_11b .. :try_end_124} :catchall_116

    .line 566
    .end local v0    # "ex":Ljava/lang/Exception;
    .restart local v2    # "reporter":Lcom/android/commands/am/Instrument$StatusReporter;
    .restart local v3    # "oldAnims":[F
    .restart local p0    # "this":Lcom/android/commands/am/Instrument;
    :goto_124
    if-eqz v3, :cond_12b

    .line 567
    iget-object v4, v1, Lcom/android/commands/am/Instrument;->mWm:Landroid/view/IWindowManager;

    invoke-interface {v4, v3}, Landroid/view/IWindowManager;->setAnimationScales([F)V

    .line 569
    :cond_12b
    throw v0
.end method
