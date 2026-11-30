.class Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocalPriorityDump"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$Rm_n01muQwOy8Nq6HVsYTFuiKQM(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->lambda$dumpNormal$1(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r2Dqf5wG04aA1XNOj6r3JJ52EC4(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->lambda$dumpHigh$0(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 1507
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private dumpHigh(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 5

    .line 1510
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    const-wide/16 p0, 0x2710

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    move-result p0

    if-nez p0, :cond_18

    .line 1514
    const-string p0, "dumpHigh timeout"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method private dumpNormal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1519
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    const-wide/16 p0, 0x2710

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    move-result p0

    if-nez p0, :cond_18

    .line 1521
    const-string p0, "dumpNormal timeout"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method private synthetic lambda$dumpHigh$0(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 5

    .line 1511
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const-string v1, "--diag"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdoDump(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1512
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const-string v0, "--short"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdoDump(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$dumpNormal$1(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1519
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdoDump(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    if-nez p3, :cond_6

    .line 1527
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->dumpNormal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    :cond_6
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1532
    :goto_8
    array-length v2, p3

    if-ge v1, v2, :cond_20

    .line 1533
    aget-object v2, p3, v1

    const-string v3, "--dump-priority"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    add-int/lit8 v2, v1, 0x1

    array-length v3, p3

    if-ge v2, v3, :cond_1d

    .line 1535
    aget-object v0, p3, v2

    move v1, v2

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 1539
    :cond_20
    const-string v1, "HIGH"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 1540
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->dumpHigh(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    return-void

    .line 1541
    :cond_2c
    const-string v1, "NORMAL"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1542
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->dumpNormal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    .line 1549
    :cond_38
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->dumpNormal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method
