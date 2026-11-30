.class public Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;
.super Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.source "SkDestroyListener.java"


# instance fields
.field private final mSkDestroyCallback:Ljava/util/function/Consumer;


# direct methods
.method private constructor <init>(Ljava/util/function/Consumer;ILandroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V
    .registers 12

    .line 93
    sget v4, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    const/high16 v6, 0x80000

    const-string v3, "SkDestroyListener"

    move-object v0, p0

    move v5, p2

    move-object v1, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;III)V

    .line 95
    iput-object p1, v0, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->mSkDestroyCallback:Ljava/util/function/Consumer;

    return-void
.end method

.method public static makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;
    .registers 4

    const/4 v0, 0x1

    .line 58
    invoke-static {p0, v0, v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->makeSkDestroyListener(Ljava/util/function/Consumer;ZZLandroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    move-result-object p0

    return-object p0
.end method

.method public static makeSkDestroyListener(Ljava/util/function/Consumer;ZZLandroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;
    .registers 5

    if-nez p1, :cond_c

    if-eqz p2, :cond_5

    goto :goto_c

    .line 76
    :cond_5
    const-string p0, "Both monitorTcpSocket and monitorUdpSocket can not be false"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_c
    :goto_c
    if-eqz p1, :cond_10

    const/4 p1, 0x5

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    if-eqz p2, :cond_15

    or-int/lit8 p1, p1, 0xa

    .line 88
    :cond_15
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    invoke-direct {p2, p0, p1, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;-><init>(Ljava/util/function/Consumer;ILandroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V

    return-object p2
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 2

    .line 111
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->reverseDump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
    .registers 4

    .line 100
    instance-of p2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    if-nez p2, :cond_c

    .line 101
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p1, "Received non InetDiagMessage"

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 104
    :cond_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->mSkDestroyCallback:Ljava/util/function/Consumer;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
