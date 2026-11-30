.class public final Landroid/net/DnsResolver;
.super Ljava/lang/Object;
.source "DnsResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/DnsResolver$Callback;,
        Landroid/net/DnsResolver$InetAddressAnswerAccumulator;,
        Landroid/net/DnsResolver$DnsResponse;,
        Landroid/net/DnsResolver$DnsException;,
        Landroid/net/DnsResolver$DnsAddressAnswer;,
        Landroid/net/DnsResolver$DnsError;,
        Landroid/net/DnsResolver$QueryFlag;,
        Landroid/net/DnsResolver$QueryType;,
        Landroid/net/DnsResolver$QueryClass;
    }
.end annotation


# static fields
.field public static final whitelist CLASS_IN:I = 0x1

.field public static final whitelist ERROR_PARSE:I = 0x0

.field public static final whitelist ERROR_SYSTEM:I = 0x1

.field private static final blacklist FD_EVENTS:I = 0x5

.field public static final whitelist FLAG_EMPTY:I = 0x0

.field public static final whitelist FLAG_NO_CACHE_LOOKUP:I = 0x4

.field public static final whitelist FLAG_NO_CACHE_STORE:I = 0x2

.field public static final whitelist FLAG_NO_RETRY:I = 0x1

.field public static final blacklist HTTPS_QUERY_WAIT_AUTO:I = -0x1

.field public static final blacklist HTTPS_QUERY_WAIT_NONE:I = 0x0

.field public static final blacklist HTTPS_QUERY_WAIT_UNTIL_TIMEOUT:I = -0x2

.field private static final blacklist MAXPACKET:I = 0x2000

.field private static final blacklist NETID_UNSET:I = 0x0

.field private static final blacklist SLEEP_TIME_MS:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "DnsResolver"

.field public static final whitelist TYPE_A:I = 0x1

.field public static final whitelist TYPE_AAAA:I = 0x1c

.field public static final blacklist TYPE_ANY:I = 0xff

.field public static final blacklist TYPE_HTTPS:I = 0x41

.field public static final blacklist TYPE_PTR:I = 0xc

.field public static final blacklist TYPE_SRV:I = 0x21

.field public static final blacklist TYPE_TXT:I = 0x10

.field private static final blacklist sInstance:Landroid/net/DnsResolver;


# direct methods
.method public static synthetic blacklist $r8$lambda$1-_esrHD7IIx165iAj-F3itUr-M(Landroid/net/DnsResolver;Ljava/lang/Object;Ljava/io/FileDescriptor;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/DnsResolver;->lambda$addCancellationSignal$17(Ljava/lang/Object;Ljava/io/FileDescriptor;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$JKQhskAai_z3622KZbA0PmP0N7E(Landroid/net/DnsResolver;Ljava/lang/Object;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/DnsResolver;->lambda$query$14(Ljava/lang/Object;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$SOFEQnfUhmun0vSVmrdOqBklkZY(Landroid/net/DnsResolver;Ljava/lang/Object;ZLjava/io/FileDescriptor;ZLjava/io/FileDescriptor;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Landroid/net/DnsResolver;->lambda$query$6(Ljava/lang/Object;ZLjava/io/FileDescriptor;ZLjava/io/FileDescriptor;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$uxlCnEhXpK3HFI3QkzHHIkGNRLQ(Landroid/net/DnsResolver;Ljava/io/FileDescriptor;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/DnsResolver;->lambda$query$13(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 164
    new-instance v0, Landroid/net/DnsResolver;

    invoke-direct {v0}, Landroid/net/DnsResolver;-><init>()V

    sput-object v0, Landroid/net/DnsResolver;->sInstance:Landroid/net/DnsResolver;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist addCancellationSignal(Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Ljava/lang/Object;)V
    .registers 5
    .param p1, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p2, "queryfd"    # Ljava/io/FileDescriptor;
    .param p3, "lock"    # Ljava/lang/Object;

    .line 693
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p3, p2}, Landroid/net/DnsResolver$$ExternalSyntheticLambda1;-><init>(Landroid/net/DnsResolver;Ljava/lang/Object;Ljava/io/FileDescriptor;)V

    invoke-virtual {p1, v0}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 698
    return-void
.end method

.method private blacklist cancelQuery(Ljava/io/FileDescriptor;)V
    .registers 3
    .param p1, "queryfd"    # Ljava/io/FileDescriptor;

    .line 686
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 687
    :cond_7
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/MessageQueue;->removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V

    .line 688
    invoke-static {p1}, Landroid/net/NetworkUtils;->resNetworkCancel(Ljava/io/FileDescriptor;)V

    .line 689
    return-void
.end method

.method public static whitelist getInstance()Landroid/net/DnsResolver;
    .registers 1

    .line 170
    sget-object v0, Landroid/net/DnsResolver;->sInstance:Landroid/net/DnsResolver;

    return-object v0
.end method

.method private synthetic blacklist lambda$addCancellationSignal$17(Ljava/lang/Object;Ljava/io/FileDescriptor;)V
    .registers 4
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "queryfd"    # Ljava/io/FileDescriptor;

    .line 694
    monitor-enter p1

    .line 695
    :try_start_1
    invoke-direct {p0, p2}, Landroid/net/DnsResolver;->cancelQuery(Ljava/io/FileDescriptor;)V

    .line 696
    monitor-exit p1

    .line 697
    return-void

    .line 696
    :catchall_6
    move-exception v0

    monitor-exit p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_6

    throw v0
.end method

.method static synthetic blacklist lambda$query$10(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 581
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$11(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 590
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$12(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 601
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method private synthetic blacklist lambda$query$13(Ljava/io/FileDescriptor;)V
    .registers 2
    .param p1, "fd"    # Ljava/io/FileDescriptor;

    .line 619
    invoke-direct {p0, p1}, Landroid/net/DnsResolver;->cancelQuery(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method private synthetic blacklist lambda$query$14(Ljava/lang/Object;Ljava/util/List;)V
    .registers 4
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "allFds"    # Ljava/util/List;

    .line 618
    monitor-enter p1

    .line 619
    :try_start_1
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda0;-><init>(Landroid/net/DnsResolver;)V

    invoke-interface {p2, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 620
    monitor-exit p1

    .line 621
    return-void

    .line 620
    :catchall_b
    move-exception v0

    monitor-exit p1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_b

    throw v0
.end method

.method static synthetic blacklist lambda$query$2(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 401
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$3(Landroid/net/DnsResolver$Callback;)V
    .registers 5
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;

    .line 410
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    new-instance v1, Landroid/system/ErrnoException;

    const-string v2, "resNetworkQuery"

    sget v3, Landroid/system/OsConstants;->ENONET:I

    invoke-direct {v1, v2, v3}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$4(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 425
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$5(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 444
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method private synthetic blacklist lambda$query$6(Ljava/lang/Object;ZLjava/io/FileDescriptor;ZLjava/io/FileDescriptor;)V
    .registers 7
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "queryIpv4"    # Z
    .param p3, "v4fd"    # Ljava/io/FileDescriptor;
    .param p4, "queryIpv6"    # Z
    .param p5, "v6fd"    # Ljava/io/FileDescriptor;

    .line 462
    monitor-enter p1

    .line 463
    if-eqz p2, :cond_9

    :try_start_3
    invoke-direct {p0, p3}, Landroid/net/DnsResolver;->cancelQuery(Ljava/io/FileDescriptor;)V

    goto :goto_9

    .line 465
    :catchall_7
    move-exception v0

    goto :goto_10

    .line 464
    :cond_9
    :goto_9
    if-eqz p4, :cond_e

    invoke-direct {p0, p5}, Landroid/net/DnsResolver;->cancelQuery(Ljava/io/FileDescriptor;)V

    .line 465
    :cond_e
    monitor-exit p1

    .line 466
    return-void

    .line 465
    :goto_10
    monitor-exit p1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_7

    throw v0
.end method

.method static synthetic blacklist lambda$query$7(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 503
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$8(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 554
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$query$9(Landroid/net/DnsResolver$Callback;)V
    .registers 5
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;

    .line 564
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    new-instance v1, Landroid/system/ErrnoException;

    const-string v2, "resNetworkQuery"

    sget v3, Landroid/system/OsConstants;->ENONET:I

    invoke-direct {v1, v2, v3}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$rawQuery$0(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 251
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$rawQuery$1(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V
    .registers 4
    .param p0, "callback"    # Landroid/net/DnsResolver$Callback;
    .param p1, "e"    # Landroid/system/ErrnoException;

    .line 292
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p0, v0}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    return-void
.end method

.method static synthetic blacklist lambda$registerFDListener$15(Ljava/lang/Object;Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;)V
    .registers 10
    .param p0, "lock"    # Ljava/lang/Object;
    .param p1, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p2, "fd"    # Ljava/io/FileDescriptor;
    .param p3, "answerCallback"    # Landroid/net/DnsResolver$Callback;

    .line 657
    const/4 v0, 0x0

    .line 658
    .local v0, "resp":Landroid/net/DnsResolver$DnsResponse;
    const/4 v1, 0x0

    .line 659
    .local v1, "exception":Landroid/system/ErrnoException;
    monitor-enter p0

    .line 660
    if-eqz p1, :cond_d

    :try_start_5
    invoke-virtual {p1}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 661
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_13

    return-void

    .line 664
    :cond_d
    :try_start_d
    invoke-static {p2}, Landroid/net/NetworkUtils;->resNetworkResult(Ljava/io/FileDescriptor;)Landroid/net/DnsResolver$DnsResponse;

    move-result-object v2
    :try_end_11
    .catch Landroid/system/ErrnoException; {:try_start_d .. :try_end_11} :catch_15
    .catchall {:try_start_d .. :try_end_11} :catchall_13

    .line 668
    .end local v0    # "resp":Landroid/net/DnsResolver$DnsResponse;
    .local v2, "resp":Landroid/net/DnsResolver$DnsResponse;
    move-object v0, v2

    goto :goto_33

    .line 669
    .end local v2    # "resp":Landroid/net/DnsResolver$DnsResponse;
    .restart local v0    # "resp":Landroid/net/DnsResolver$DnsResponse;
    :catchall_13
    move-exception v2

    goto :goto_48

    .line 665
    :catch_15
    move-exception v2

    .line 666
    .local v2, "e":Landroid/system/ErrnoException;
    :try_start_16
    const-string v3, "DnsResolver"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "resNetworkResult:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    move-object v1, v2

    .line 669
    .end local v2    # "e":Landroid/system/ErrnoException;
    :goto_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_16 .. :try_end_34} :catchall_13

    .line 670
    if-eqz v1, :cond_40

    .line 671
    new-instance v2, Landroid/net/DnsResolver$DnsException;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    invoke-interface {p3, v2}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    .line 672
    return-void

    .line 674
    :cond_40
    iget-object v2, v0, Landroid/net/DnsResolver$DnsResponse;->answerbuf:[B

    iget v3, v0, Landroid/net/DnsResolver$DnsResponse;->rcode:I

    invoke-interface {p3, v2, v3}, Landroid/net/DnsResolver$Callback;->onAnswer(Ljava/lang/Object;I)V

    .line 675
    return-void

    .line 669
    :goto_48
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_13

    throw v2
.end method

.method static synthetic blacklist lambda$registerFDListener$16(Landroid/os/MessageQueue;Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;Ljava/io/FileDescriptor;I)I
    .registers 8
    .param p0, "mainThreadMessageQueue"    # Landroid/os/MessageQueue;
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "lock"    # Ljava/lang/Object;
    .param p3, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p4, "answerCallback"    # Landroid/net/DnsResolver$Callback;
    .param p5, "fd"    # Ljava/io/FileDescriptor;
    .param p6, "events"    # I

    .line 654
    invoke-virtual {p0, p5}, Landroid/os/MessageQueue;->removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V

    .line 656
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, p3, p5, p4}, Landroid/net/DnsResolver$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 681
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V
    .registers 13
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "queryfd"    # Ljava/io/FileDescriptor;
    .param p4, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p5, "lock"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/io/FileDescriptor;",
            "Landroid/net/DnsResolver$Callback<",
            "-[B>;",
            "Landroid/os/CancellationSignal;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 642
    .local p3, "answerCallback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v2

    .line 643
    .local v2, "mainThreadMessageQueue":Landroid/os/MessageQueue;
    new-instance v1, Landroid/net/DnsResolver$$ExternalSyntheticLambda2;

    move-object v3, p1

    move-object v6, p3

    move-object v5, p4

    move-object v4, p5

    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "answerCallback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .end local p4    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p5    # "lock":Ljava/lang/Object;
    .local v3, "executor":Ljava/util/concurrent/Executor;
    .local v4, "lock":Ljava/lang/Object;
    .local v5, "cancellationSignal":Landroid/os/CancellationSignal;
    .local v6, "answerCallback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    invoke-direct/range {v1 .. v6}, Landroid/net/DnsResolver$$ExternalSyntheticLambda2;-><init>(Landroid/os/MessageQueue;Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V

    const/4 p1, 0x5

    invoke-virtual {v2, p2, p1, v1}, Landroid/os/MessageQueue;->addOnFileDescriptorEventListener(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    .line 683
    return-void
.end method


# virtual methods
.method public whitelist query(Landroid/net/Network;Ljava/lang/String;IILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V
    .registers 16
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "domain"    # Ljava/lang/String;
    .param p3, "nsType"    # I
    .param p4, "flags"    # I
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .param p6, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/CancellationSignal;",
            "Landroid/net/DnsResolver$Callback<",
            "-",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;)V"
        }
    .end annotation

    .line 492
    .local p7, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-Ljava/util/List<Ljava/net/InetAddress;>;>;"
    if-eqz p6, :cond_9

    invoke-virtual {p6}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 493
    return-void

    .line 495
    :cond_9
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    .line 499
    .local v6, "lock":Ljava/lang/Object;
    if-eqz p1, :cond_13

    move-object v0, p1

    goto :goto_17

    :cond_13
    :try_start_13
    invoke-static {}, Landroid/net/NetworkUtils;->getDnsNetwork()Landroid/net/Network;

    move-result-object v0

    :goto_17
    move-object v7, v0

    .line 500
    .local v7, "queryNetwork":Landroid/net/Network;
    invoke-virtual {v7}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, p2, v1, p3, p4}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v3
    :try_end_21
    .catch Landroid/system/ErrnoException; {:try_start_13 .. :try_end_21} :catch_3b

    .line 505
    .local v3, "queryfd":Ljava/io/FileDescriptor;
    nop

    .line 506
    new-instance v4, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;

    invoke-direct {v4, p0, v7, v1, p7}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;-><init>(Landroid/net/DnsResolver;Landroid/net/Network;ILandroid/net/DnsResolver$Callback;)V

    .line 508
    .local v4, "accumulator":Landroid/net/DnsResolver$InetAddressAnswerAccumulator;
    monitor-enter v6

    .line 509
    move-object v1, p0

    move-object v2, p5

    move-object v5, p6

    .end local p5    # "executor":Ljava/util/concurrent/Executor;
    .end local p6    # "cancellationSignal":Landroid/os/CancellationSignal;
    .local v2, "executor":Ljava/util/concurrent/Executor;
    .local v5, "cancellationSignal":Landroid/os/CancellationSignal;
    :try_start_2b
    invoke-direct/range {v1 .. v6}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V

    .line 510
    if-nez v5, :cond_32

    monitor-exit v6

    return-void

    .line 511
    :cond_32
    invoke-direct {p0, v5, v3, v6}, Landroid/net/DnsResolver;->addCancellationSignal(Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Ljava/lang/Object;)V

    .line 512
    monitor-exit v6

    .line 513
    return-void

    .line 512
    :catchall_37
    move-exception v0

    move-object p5, v0

    monitor-exit v6
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_37

    throw p5

    .line 502
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "queryfd":Ljava/io/FileDescriptor;
    .end local v4    # "accumulator":Landroid/net/DnsResolver$InetAddressAnswerAccumulator;
    .end local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local v7    # "queryNetwork":Landroid/net/Network;
    .restart local p5    # "executor":Ljava/util/concurrent/Executor;
    .restart local p6    # "cancellationSignal":Landroid/os/CancellationSignal;
    :catch_3b
    move-exception v0

    move-object v2, p5

    move-object v5, p6

    move-object p5, v0

    .line 503
    .end local p6    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .local p5, "e":Landroid/system/ErrnoException;
    new-instance p6, Landroid/net/DnsResolver$$ExternalSyntheticLambda5;

    invoke-direct {p6, p7, p5}, Landroid/net/DnsResolver$$ExternalSyntheticLambda5;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v2, p6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 504
    return-void
.end method

.method public blacklist query(Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;ILandroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V
    .registers 27
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "domain"    # Ljava/lang/String;
    .param p3, "flags"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "httpsTimeoutMillis"    # I
    .param p6, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/concurrent/Executor;",
            "I",
            "Landroid/os/CancellationSignal;",
            "Landroid/net/DnsResolver$Callback<",
            "Landroid/net/dns/HttpsEndpoint;",
            ">;)V"
        }
    .end annotation

    .line 543
    .local p7, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<Landroid/net/dns/HttpsEndpoint;>;"
    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v4, p4

    move-object/from16 v7, p7

    if-eqz p6, :cond_11

    invoke-virtual/range {p6 .. p6}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 546
    return-void

    .line 549
    :cond_11
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    move-object v3, v8

    .line 552
    .local v3, "lock":Ljava/lang/Object;
    if-eqz p1, :cond_1c

    move-object/from16 v6, p1

    goto :goto_21

    :cond_1c
    :try_start_1c
    invoke-static {}, Landroid/net/NetworkUtils;->getDnsNetwork()Landroid/net/Network;

    move-result-object v0
    :try_end_20
    .catch Landroid/system/ErrnoException; {:try_start_1c .. :try_end_20} :catch_118

    move-object v6, v0

    .line 556
    .local v6, "queryNetwork":Landroid/net/Network;
    :goto_21
    nop

    .line 558
    invoke-static {v6}, Landroid/net/connectivity/android/net/util/DnsUtils;->haveIpv6(Landroid/net/Network;)Z

    move-result v11

    .line 559
    .local v11, "queryIpv6":Z
    invoke-static {v6}, Landroid/net/connectivity/android/net/util/DnsUtils;->haveIpv4(Landroid/net/Network;)Z

    move-result v10

    .line 563
    .local v10, "queryIpv4":Z
    if-nez v11, :cond_37

    if-nez v10, :cond_37

    .line 564
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda13;

    invoke-direct {v0, v7}, Landroid/net/DnsResolver$$ExternalSyntheticLambda13;-><init>(Landroid/net/DnsResolver$Callback;)V

    invoke-interface {v4, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 566
    return-void

    .line 570
    :cond_37
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    move-object v5, v0

    .line 571
    .local v5, "httpsfd":Ljava/io/FileDescriptor;
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    move-object v8, v0

    .line 572
    .local v8, "v4fd":Ljava/io/FileDescriptor;
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    move-object v9, v0

    .line 574
    .local v9, "v6fd":Ljava/io/FileDescriptor;
    invoke-virtual {v6}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v12

    .line 575
    .local v12, "netId":I
    new-instance v0, Ljava/util/ArrayList;

    const/4 v13, 0x3

    invoke-direct {v0, v13}, Ljava/util/ArrayList;-><init>(I)V

    move-object v13, v0

    .line 578
    .local v13, "allFds":Ljava/util/List;, "Ljava/util/List<Ljava/io/FileDescriptor;>;"
    const/16 v0, 0x41

    const/4 v14, 0x1

    :try_start_57
    invoke-static {v12, v1, v14, v0, v2}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_5b
    .catch Landroid/system/ErrnoException; {:try_start_57 .. :try_end_5b} :catch_106

    move-object v15, v0

    .line 579
    .end local v5    # "httpsfd":Ljava/io/FileDescriptor;
    .local v15, "httpsfd":Ljava/io/FileDescriptor;
    :try_start_5c
    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5f
    .catch Landroid/system/ErrnoException; {:try_start_5c .. :try_end_5f} :catch_f9

    .line 583
    nop

    .line 585
    if-eqz v11, :cond_82

    .line 587
    const/16 v0, 0x1c

    :try_start_64
    invoke-static {v12, v1, v14, v0, v2}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_68
    .catch Landroid/system/ErrnoException; {:try_start_64 .. :try_end_68} :catch_70

    move-object v9, v0

    .line 592
    nop

    .line 593
    invoke-interface {v13, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v16, v9

    goto :goto_84

    .line 588
    :catch_70
    move-exception v0

    .line 589
    .local v0, "e":Landroid/system/ErrnoException;
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda15;

    invoke-direct {v5}, Landroid/net/DnsResolver$$ExternalSyntheticLambda15;-><init>()V

    invoke-interface {v13, v5}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 590
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda16;

    invoke-direct {v5, v7, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda16;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 591
    return-void

    .line 585
    .end local v0    # "e":Landroid/system/ErrnoException;
    :cond_82
    move-object/from16 v16, v9

    .line 596
    .end local v9    # "v6fd":Ljava/io/FileDescriptor;
    .local v16, "v6fd":Ljava/io/FileDescriptor;
    :goto_84
    if-eqz v10, :cond_a3

    .line 598
    :try_start_86
    invoke-static {v12, v1, v14, v14, v2}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_8a
    .catch Landroid/system/ErrnoException; {:try_start_86 .. :try_end_8a} :catch_91

    move-object v8, v0

    .line 603
    nop

    .line 604
    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v14, v8

    goto :goto_a4

    .line 599
    :catch_91
    move-exception v0

    .line 600
    .restart local v0    # "e":Landroid/system/ErrnoException;
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda15;

    invoke-direct {v5}, Landroid/net/DnsResolver$$ExternalSyntheticLambda15;-><init>()V

    invoke-interface {v13, v5}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 601
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda17;

    invoke-direct {v5, v7, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda17;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 602
    return-void

    .line 596
    .end local v0    # "e":Landroid/system/ErrnoException;
    :cond_a3
    move-object v14, v8

    .line 607
    .end local v8    # "v4fd":Ljava/io/FileDescriptor;
    .local v14, "v4fd":Ljava/io/FileDescriptor;
    :goto_a4
    new-instance v5, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;

    .line 608
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v8

    move/from16 v9, p5

    invoke-direct/range {v5 .. v11}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;-><init>(Landroid/net/Network;Landroid/net/DnsResolver$Callback;IIZZ)V

    move/from16 v18, v10

    move/from16 v17, v11

    move-object v11, v6

    move-object v10, v7

    .end local v6    # "queryNetwork":Landroid/net/Network;
    .end local v10    # "queryIpv4":Z
    .local v11, "queryNetwork":Landroid/net/Network;
    .local v17, "queryIpv6":Z
    .local v18, "queryIpv4":Z
    move-object v6, v5

    .line 611
    .local v6, "accumulator":Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;
    monitor-enter v3

    .line 612
    :try_start_b7
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_bb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_bf
    .catchall {:try_start_b7 .. :try_end_bf} :catchall_f0

    if-eqz v5, :cond_dc

    :try_start_c1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/FileDescriptor;
    :try_end_c7
    .catchall {:try_start_c1 .. :try_end_c7} :catchall_d6

    .line 613
    .local v5, "fd":Ljava/io/FileDescriptor;
    move-object/from16 v7, p6

    move-object v8, v3

    move-object/from16 v3, p0

    .end local v3    # "lock":Ljava/lang/Object;
    .local v8, "lock":Ljava/lang/Object;
    :try_start_cc
    invoke-direct/range {v3 .. v8}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V
    :try_end_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_d1

    move-object v3, v8

    .line 614
    .end local v5    # "fd":Ljava/io/FileDescriptor;
    .end local v8    # "lock":Ljava/lang/Object;
    .restart local v3    # "lock":Ljava/lang/Object;
    goto :goto_bb

    .line 622
    .end local v3    # "lock":Ljava/lang/Object;
    .restart local v8    # "lock":Ljava/lang/Object;
    :catchall_d1
    move-exception v0

    move-object v3, v8

    move-object/from16 v5, p0

    .end local v8    # "lock":Ljava/lang/Object;
    .restart local v3    # "lock":Ljava/lang/Object;
    goto :goto_f5

    :catchall_d6
    move-exception v0

    move-object/from16 v7, p6

    :goto_d9
    move-object/from16 v5, p0

    goto :goto_f5

    .line 616
    :cond_dc
    move-object/from16 v7, p6

    if-nez v7, :cond_e2

    :try_start_e0
    monitor-exit v3

    return-void

    .line 617
    :cond_e2
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda18;
    :try_end_e4
    .catchall {:try_start_e0 .. :try_end_e4} :catchall_ee

    move-object/from16 v5, p0

    :try_start_e6
    invoke-direct {v0, v5, v3, v13}, Landroid/net/DnsResolver$$ExternalSyntheticLambda18;-><init>(Landroid/net/DnsResolver;Ljava/lang/Object;Ljava/util/List;)V

    invoke-virtual {v7, v0}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 622
    monitor-exit v3

    .line 623
    return-void

    .line 622
    :catchall_ee
    move-exception v0

    goto :goto_d9

    :catchall_f0
    move-exception v0

    move-object/from16 v5, p0

    move-object/from16 v7, p6

    :goto_f5
    monitor-exit v3
    :try_end_f6
    .catchall {:try_start_e6 .. :try_end_f6} :catchall_f7

    throw v0

    :catchall_f7
    move-exception v0

    goto :goto_f5

    .line 580
    .end local v14    # "v4fd":Ljava/io/FileDescriptor;
    .end local v16    # "v6fd":Ljava/io/FileDescriptor;
    .end local v17    # "queryIpv6":Z
    .end local v18    # "queryIpv4":Z
    .local v6, "queryNetwork":Landroid/net/Network;
    .local v8, "v4fd":Ljava/io/FileDescriptor;
    .restart local v9    # "v6fd":Ljava/io/FileDescriptor;
    .restart local v10    # "queryIpv4":Z
    .local v11, "queryIpv6":Z
    :catch_f9
    move-exception v0

    move-object/from16 v5, p0

    move-object v5, v15

    move/from16 v18, v10

    move/from16 v17, v11

    move-object v11, v6

    move-object v10, v7

    move-object/from16 v7, p6

    .end local v6    # "queryNetwork":Landroid/net/Network;
    .end local v10    # "queryIpv4":Z
    .local v11, "queryNetwork":Landroid/net/Network;
    .restart local v17    # "queryIpv6":Z
    .restart local v18    # "queryIpv4":Z
    goto :goto_10f

    .end local v15    # "httpsfd":Ljava/io/FileDescriptor;
    .end local v17    # "queryIpv6":Z
    .end local v18    # "queryIpv4":Z
    .local v5, "httpsfd":Ljava/io/FileDescriptor;
    .restart local v6    # "queryNetwork":Landroid/net/Network;
    .restart local v10    # "queryIpv4":Z
    .local v11, "queryIpv6":Z
    :catch_106
    move-exception v0

    move/from16 v18, v10

    move/from16 v17, v11

    move-object v11, v6

    move-object v10, v7

    move-object/from16 v7, p6

    .line 581
    .end local v6    # "queryNetwork":Landroid/net/Network;
    .end local v10    # "queryIpv4":Z
    .restart local v0    # "e":Landroid/system/ErrnoException;
    .local v11, "queryNetwork":Landroid/net/Network;
    .restart local v17    # "queryIpv6":Z
    .restart local v18    # "queryIpv4":Z
    :goto_10f
    new-instance v6, Landroid/net/DnsResolver$$ExternalSyntheticLambda14;

    invoke-direct {v6, v10, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda14;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 582
    return-void

    .line 553
    .end local v0    # "e":Landroid/system/ErrnoException;
    .end local v5    # "httpsfd":Ljava/io/FileDescriptor;
    .end local v8    # "v4fd":Ljava/io/FileDescriptor;
    .end local v9    # "v6fd":Ljava/io/FileDescriptor;
    .end local v11    # "queryNetwork":Landroid/net/Network;
    .end local v12    # "netId":I
    .end local v13    # "allFds":Ljava/util/List;, "Ljava/util/List<Ljava/io/FileDescriptor;>;"
    .end local v17    # "queryIpv6":Z
    .end local v18    # "queryIpv4":Z
    :catch_118
    move-exception v0

    move-object v10, v7

    move-object/from16 v7, p6

    .line 554
    .restart local v0    # "e":Landroid/system/ErrnoException;
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda12;

    invoke-direct {v5, v10, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda12;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 555
    return-void
.end method

.method public whitelist query(Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V
    .registers 24
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "domain"    # Ljava/lang/String;
    .param p3, "flags"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/CancellationSignal;",
            "Landroid/net/DnsResolver$Callback<",
            "-",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;)V"
        }
    .end annotation

    .line 393
    .local p6, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-Ljava/util/List<Ljava/net/InetAddress;>;>;"
    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v4, p4

    move-object/from16 v9, p6

    if-eqz p5, :cond_11

    invoke-virtual/range {p5 .. p5}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 394
    return-void

    .line 396
    :cond_11
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 399
    .local v8, "lock":Ljava/lang/Object;
    if-eqz p1, :cond_1b

    move-object/from16 v0, p1

    goto :goto_1f

    :cond_1b
    :try_start_1b
    invoke-static {}, Landroid/net/NetworkUtils;->getDnsNetwork()Landroid/net/Network;

    move-result-object v0
    :try_end_1f
    .catch Landroid/system/ErrnoException; {:try_start_1b .. :try_end_1f} :catch_d9

    :goto_1f
    move-object v10, v0

    .line 403
    .local v10, "queryNetwork":Landroid/net/Network;
    nop

    .line 404
    invoke-static {v10}, Landroid/net/connectivity/android/net/util/DnsUtils;->haveIpv6(Landroid/net/Network;)Z

    move-result v15

    .line 405
    .local v15, "queryIpv6":Z
    invoke-static {v10}, Landroid/net/connectivity/android/net/util/DnsUtils;->haveIpv4(Landroid/net/Network;)Z

    move-result v13

    .line 409
    .local v13, "queryIpv4":Z
    if-nez v15, :cond_36

    if-nez v13, :cond_36

    .line 410
    new-instance v0, Landroid/net/DnsResolver$$ExternalSyntheticLambda8;

    invoke-direct {v0, v9}, Landroid/net/DnsResolver$$ExternalSyntheticLambda8;-><init>(Landroid/net/DnsResolver$Callback;)V

    invoke-interface {v4, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 412
    return-void

    .line 418
    :cond_36
    const/4 v3, 0x0

    .line 420
    .local v3, "queryCount":I
    const/4 v5, 0x1

    if-eqz v15, :cond_54

    .line 422
    :try_start_3a
    invoke-virtual {v10}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0

    const/16 v6, 0x1c

    invoke-static {v0, v1, v5, v6, v2}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_44
    .catch Landroid/system/ErrnoException; {:try_start_3a .. :try_end_44} :catch_4a

    .line 427
    .local v0, "v6fd":Ljava/io/FileDescriptor;
    nop

    .line 428
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v16, v0

    goto :goto_57

    .line 424
    .end local v0    # "v6fd":Ljava/io/FileDescriptor;
    :catch_4a
    move-exception v0

    .line 425
    .local v0, "e":Landroid/system/ErrnoException;
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda9;

    invoke-direct {v5, v9, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda9;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 426
    return-void

    .line 429
    .end local v0    # "e":Landroid/system/ErrnoException;
    :cond_54
    const/4 v0, 0x0

    move-object/from16 v16, v0

    .line 433
    .local v16, "v6fd":Ljava/io/FileDescriptor;
    :goto_57
    const-wide/16 v6, 0x2

    :try_start_59
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5c
    .catch Ljava/lang/InterruptedException; {:try_start_59 .. :try_end_5c} :catch_5d

    .line 436
    goto :goto_65

    .line 434
    :catch_5d
    move-exception v0

    .line 435
    .local v0, "ex":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->interrupt()V

    .line 438
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :goto_65
    if-eqz v13, :cond_84

    .line 440
    :try_start_67
    invoke-virtual {v10}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0

    invoke-static {v0, v1, v5, v5, v2}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_6f
    .catch Landroid/system/ErrnoException; {:try_start_67 .. :try_end_6f} :catch_75

    .line 446
    .local v0, "v4fd":Ljava/io/FileDescriptor;
    nop

    .line 447
    add-int/lit8 v3, v3, 0x1

    move-object v14, v0

    move v11, v3

    goto :goto_87

    .line 442
    .end local v0    # "v4fd":Ljava/io/FileDescriptor;
    :catch_75
    move-exception v0

    .line 443
    .local v0, "e":Landroid/system/ErrnoException;
    if-eqz v15, :cond_7b

    invoke-static/range {v16 .. v16}, Landroid/net/NetworkUtils;->resNetworkCancel(Ljava/io/FileDescriptor;)V

    .line 444
    :cond_7b
    new-instance v5, Landroid/net/DnsResolver$$ExternalSyntheticLambda10;

    invoke-direct {v5, v9, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda10;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 445
    return-void

    .line 448
    .end local v0    # "e":Landroid/system/ErrnoException;
    :cond_84
    const/4 v0, 0x0

    move-object v14, v0

    move v11, v3

    .line 450
    .end local v3    # "queryCount":I
    .local v11, "queryCount":I
    .local v14, "v4fd":Ljava/io/FileDescriptor;
    :goto_87
    new-instance v6, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;

    move-object/from16 v3, p0

    invoke-direct {v6, v3, v10, v11, v9}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;-><init>(Landroid/net/DnsResolver;Landroid/net/Network;ILandroid/net/DnsResolver$Callback;)V

    .line 453
    .local v6, "accumulator":Landroid/net/DnsResolver$InetAddressAnswerAccumulator;
    monitor-enter v8

    .line 454
    if-eqz v15, :cond_a3

    .line 455
    move-object/from16 v7, p5

    move-object/from16 v5, v16

    .end local v16    # "v6fd":Ljava/io/FileDescriptor;
    .local v5, "v6fd":Ljava/io/FileDescriptor;
    :try_start_95
    invoke-direct/range {v3 .. v8}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_99

    .end local v5    # "v6fd":Ljava/io/FileDescriptor;
    .restart local v16    # "v6fd":Ljava/io/FileDescriptor;
    goto :goto_a3

    .line 467
    .end local v16    # "v6fd":Ljava/io/FileDescriptor;
    .restart local v5    # "v6fd":Ljava/io/FileDescriptor;
    :catchall_99
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v4, p4

    move-object/from16 v7, p5

    move-object v3, v10

    move v5, v11

    .end local v5    # "v6fd":Ljava/io/FileDescriptor;
    .restart local v16    # "v6fd":Ljava/io/FileDescriptor;
    goto :goto_d5

    .line 457
    :cond_a3
    :goto_a3
    if-eqz v13, :cond_b5

    .line 458
    move-object/from16 v3, p0

    move-object/from16 v4, p4

    move-object/from16 v7, p5

    move-object v5, v14

    .end local v14    # "v4fd":Ljava/io/FileDescriptor;
    .local v5, "v4fd":Ljava/io/FileDescriptor;
    :try_start_ac
    invoke-direct/range {v3 .. v8}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V
    :try_end_af
    .catchall {:try_start_ac .. :try_end_af} :catchall_b0

    .end local v5    # "v4fd":Ljava/io/FileDescriptor;
    .restart local v14    # "v4fd":Ljava/io/FileDescriptor;
    goto :goto_b9

    .line 467
    .end local v14    # "v4fd":Ljava/io/FileDescriptor;
    .restart local v5    # "v4fd":Ljava/io/FileDescriptor;
    :catchall_b0
    move-exception v0

    move-object v14, v5

    move-object v3, v10

    move v5, v11

    .end local v5    # "v4fd":Ljava/io/FileDescriptor;
    .restart local v14    # "v4fd":Ljava/io/FileDescriptor;
    goto :goto_d5

    .line 457
    :cond_b5
    move-object/from16 v4, p4

    move-object/from16 v7, p5

    .line 460
    :goto_b9
    if-nez v7, :cond_c1

    :try_start_bb
    monitor-exit v8
    :try_end_bc
    .catchall {:try_start_bb .. :try_end_bc} :catchall_bd

    return-void

    .line 467
    :catchall_bd
    move-exception v0

    move-object v3, v10

    move v5, v11

    goto :goto_d5

    .line 461
    :cond_c1
    move-object v3, v10

    .end local v10    # "queryNetwork":Landroid/net/Network;
    .local v3, "queryNetwork":Landroid/net/Network;
    :try_start_c2
    new-instance v10, Landroid/net/DnsResolver$$ExternalSyntheticLambda11;
    :try_end_c4
    .catchall {:try_start_c2 .. :try_end_c4} :catchall_d3

    move-object v12, v8

    move v5, v11

    move-object/from16 v11, p0

    .end local v8    # "lock":Ljava/lang/Object;
    .end local v11    # "queryCount":I
    .local v5, "queryCount":I
    .local v12, "lock":Ljava/lang/Object;
    :try_start_c8
    invoke-direct/range {v10 .. v16}, Landroid/net/DnsResolver$$ExternalSyntheticLambda11;-><init>(Landroid/net/DnsResolver;Ljava/lang/Object;ZLjava/io/FileDescriptor;ZLjava/io/FileDescriptor;)V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_d0

    .end local v12    # "lock":Ljava/lang/Object;
    .restart local v8    # "lock":Ljava/lang/Object;
    :try_start_cb
    invoke-virtual {v7, v10}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 467
    monitor-exit v8

    .line 468
    return-void

    .line 467
    .end local v8    # "lock":Ljava/lang/Object;
    .restart local v12    # "lock":Ljava/lang/Object;
    :catchall_d0
    move-exception v0

    move-object v8, v12

    .end local v12    # "lock":Ljava/lang/Object;
    .restart local v8    # "lock":Ljava/lang/Object;
    goto :goto_d5

    .end local v5    # "queryCount":I
    .restart local v11    # "queryCount":I
    :catchall_d3
    move-exception v0

    move v5, v11

    .end local v11    # "queryCount":I
    .restart local v5    # "queryCount":I
    :goto_d5
    monitor-exit v8
    :try_end_d6
    .catchall {:try_start_cb .. :try_end_d6} :catchall_d7

    throw v0

    :catchall_d7
    move-exception v0

    goto :goto_d5

    .line 400
    .end local v3    # "queryNetwork":Landroid/net/Network;
    .end local v5    # "queryCount":I
    .end local v6    # "accumulator":Landroid/net/DnsResolver$InetAddressAnswerAccumulator;
    .end local v13    # "queryIpv4":Z
    .end local v14    # "v4fd":Ljava/io/FileDescriptor;
    .end local v15    # "queryIpv6":Z
    .end local v16    # "v6fd":Ljava/io/FileDescriptor;
    :catch_d9
    move-exception v0

    move-object/from16 v7, p5

    .line 401
    .restart local v0    # "e":Landroid/system/ErrnoException;
    new-instance v3, Landroid/net/DnsResolver$$ExternalSyntheticLambda7;

    invoke-direct {v3, v9, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda7;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v4, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 402
    return-void
.end method

.method public whitelist rawQuery(Landroid/net/Network;Ljava/lang/String;IIILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V
    .registers 16
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "domain"    # Ljava/lang/String;
    .param p3, "nsClass"    # I
    .param p4, "nsType"    # I
    .param p5, "flags"    # I
    .param p6, "executor"    # Ljava/util/concurrent/Executor;
    .param p7, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Ljava/lang/String;",
            "III",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/CancellationSignal;",
            "Landroid/net/DnsResolver$Callback<",
            "-[B>;)V"
        }
    .end annotation

    .line 283
    .local p8, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    if-eqz p7, :cond_9

    invoke-virtual {p7}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 284
    return-void

    .line 286
    :cond_9
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    .line 289
    .local v6, "lock":Ljava/lang/Object;
    if-eqz p1, :cond_1b

    .line 290
    :try_start_11
    invoke-virtual {p1}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0
    :try_end_15
    .catch Landroid/system/ErrnoException; {:try_start_11 .. :try_end_15} :catch_16

    goto :goto_1c

    .line 291
    :catch_16
    move-exception v0

    move-object v2, p6

    move-object v5, p7

    move-object v4, p8

    goto :goto_3a

    .line 290
    :cond_1b
    const/4 v0, 0x0

    .line 289
    :goto_1c
    :try_start_1c
    invoke-static {v0, p2, p3, p4, p5}, Landroid/net/NetworkUtils;->resNetworkQuery(ILjava/lang/String;III)Ljava/io/FileDescriptor;

    move-result-object v3
    :try_end_20
    .catch Landroid/system/ErrnoException; {:try_start_1c .. :try_end_20} :catch_36

    .line 294
    .local v3, "queryfd":Ljava/io/FileDescriptor;
    nop

    .line 295
    monitor-enter v6

    .line 296
    move-object v1, p0

    move-object v2, p6

    move-object v5, p7

    move-object v4, p8

    .end local p6    # "executor":Ljava/util/concurrent/Executor;
    .end local p7    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p8    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v2, "executor":Ljava/util/concurrent/Executor;
    .local v4, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v5, "cancellationSignal":Landroid/os/CancellationSignal;
    :try_start_26
    invoke-direct/range {v1 .. v6}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V

    .line 297
    if-nez v5, :cond_2d

    monitor-exit v6

    return-void

    .line 298
    :cond_2d
    invoke-direct {p0, v5, v3, v6}, Landroid/net/DnsResolver;->addCancellationSignal(Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Ljava/lang/Object;)V

    .line 299
    monitor-exit v6

    .line 300
    return-void

    .line 299
    :catchall_32
    move-exception v0

    move-object p6, v0

    monitor-exit v6
    :try_end_35
    .catchall {:try_start_26 .. :try_end_35} :catchall_32

    throw p6

    .line 291
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "queryfd":Ljava/io/FileDescriptor;
    .end local v4    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .end local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p6    # "executor":Ljava/util/concurrent/Executor;
    .restart local p7    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p8    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    :catch_36
    move-exception v0

    move-object v2, p6

    move-object v5, p7

    move-object v4, p8

    .line 292
    .end local p6    # "executor":Ljava/util/concurrent/Executor;
    .end local p7    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p8    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v0, "e":Landroid/system/ErrnoException;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v4    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .restart local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    :goto_3a
    new-instance p6, Landroid/net/DnsResolver$$ExternalSyntheticLambda3;

    invoke-direct {p6, v4, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda3;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v2, p6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 293
    return-void
.end method

.method public whitelist rawQuery(Landroid/net/Network;[BILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V
    .registers 14
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "query"    # [B
    .param p3, "flags"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "[BI",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/CancellationSignal;",
            "Landroid/net/DnsResolver$Callback<",
            "-[B>;)V"
        }
    .end annotation

    .line 242
    .local p6, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    if-eqz p5, :cond_9

    invoke-virtual {p5}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 243
    return-void

    .line 245
    :cond_9
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    .line 248
    .local v6, "lock":Ljava/lang/Object;
    if-eqz p1, :cond_1b

    .line 249
    :try_start_11
    invoke-virtual {p1}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0
    :try_end_15
    .catch Landroid/system/ErrnoException; {:try_start_11 .. :try_end_15} :catch_16

    goto :goto_1c

    .line 250
    :catch_16
    move-exception v0

    move-object v2, p4

    move-object v5, p5

    move-object v4, p6

    goto :goto_3b

    .line 249
    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    :try_start_1c
    array-length v1, p2

    .line 248
    invoke-static {v0, p2, v1, p3}, Landroid/net/NetworkUtils;->resNetworkSend(I[BII)Ljava/io/FileDescriptor;

    move-result-object v3
    :try_end_21
    .catch Landroid/system/ErrnoException; {:try_start_1c .. :try_end_21} :catch_37

    .line 253
    .local v3, "queryfd":Ljava/io/FileDescriptor;
    nop

    .line 255
    monitor-enter v6

    .line 256
    move-object v1, p0

    move-object v2, p4

    move-object v5, p5

    move-object v4, p6

    .end local p4    # "executor":Ljava/util/concurrent/Executor;
    .end local p5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p6    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v2, "executor":Ljava/util/concurrent/Executor;
    .local v4, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v5, "cancellationSignal":Landroid/os/CancellationSignal;
    :try_start_27
    invoke-direct/range {v1 .. v6}, Landroid/net/DnsResolver;->registerFDListener(Ljava/util/concurrent/Executor;Ljava/io/FileDescriptor;Landroid/net/DnsResolver$Callback;Landroid/os/CancellationSignal;Ljava/lang/Object;)V

    .line 257
    if-nez v5, :cond_2e

    monitor-exit v6

    return-void

    .line 258
    :cond_2e
    invoke-direct {p0, v5, v3, v6}, Landroid/net/DnsResolver;->addCancellationSignal(Landroid/os/CancellationSignal;Ljava/io/FileDescriptor;Ljava/lang/Object;)V

    .line 259
    monitor-exit v6

    .line 260
    return-void

    .line 259
    :catchall_33
    move-exception v0

    move-object p4, v0

    monitor-exit v6
    :try_end_36
    .catchall {:try_start_27 .. :try_end_36} :catchall_33

    throw p4

    .line 250
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "queryfd":Ljava/io/FileDescriptor;
    .end local v4    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .end local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p4    # "executor":Ljava/util/concurrent/Executor;
    .restart local p5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p6    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    :catch_37
    move-exception v0

    move-object v2, p4

    move-object v5, p5

    move-object v4, p6

    .line 251
    .end local p4    # "executor":Ljava/util/concurrent/Executor;
    .end local p5    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p6    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .local v0, "e":Landroid/system/ErrnoException;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v4    # "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-[B>;"
    .restart local v5    # "cancellationSignal":Landroid/os/CancellationSignal;
    :goto_3b
    new-instance p4, Landroid/net/DnsResolver$$ExternalSyntheticLambda6;

    invoke-direct {p4, v4, v0}, Landroid/net/DnsResolver$$ExternalSyntheticLambda6;-><init>(Landroid/net/DnsResolver$Callback;Landroid/system/ErrnoException;)V

    invoke-interface {v2, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 252
    return-void
.end method
