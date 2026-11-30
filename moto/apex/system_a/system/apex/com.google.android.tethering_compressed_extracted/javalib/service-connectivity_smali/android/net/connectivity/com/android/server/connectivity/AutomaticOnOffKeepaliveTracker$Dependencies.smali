.class public Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;
.super Ljava/lang/Object;
.source "AutomaticOnOffKeepaliveTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 874
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 875
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public createConnectedNetlinkSocket()Ljava/io/FileDescriptor;
    .registers 5

    .line 885
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->createNetLinkInetDiagSocket()Ljava/io/FileDescriptor;

    move-result-object p0

    .line 886
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 887
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_SNDTIMEO:I

    .line 888
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object v2

    .line 887
    invoke-static {p0, v0, v1, v2}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    return-object p0
.end method

.method public getAlarmManager(Landroid/content/Context;)Landroid/app/AlarmManager;
    .registers 2

    .line 919
    const-class p0, Landroid/app/AlarmManager;

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    return-object p0
.end method

.method public getElapsedRealtime()J
    .registers 3

    .line 973
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNetd()Landroid/net/connectivity/android/net/INetd;
    .registers 2

    .line 911
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->mContext:Landroid/content/Context;

    const-string v0, "netd"

    .line 912
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 911
    invoke-static {p0}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    move-result-object p0

    return-object p0
.end method

.method public isTetheringFeatureNotChickenedOut(Ljava/lang/String;)Z
    .registers 2

    .line 964
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public newKeepaliveStatsTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
    .registers 3

    .line 954
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    return-object p0
.end method

.method public newKeepaliveTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;
    .registers 3

    .line 946
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    return-object p1
.end method

.method public recvSockDiagResponse(Ljava/io/FileDescriptor;)Ljava/nio/ByteBuffer;
    .registers 4

    const/16 p0, 0x2000

    .line 938
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v0

    .line 937
    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public sendRequest(Ljava/io/FileDescriptor;[B)V
    .registers 4

    const/4 p0, 0x0

    .line 904
    array-length v0, p2

    invoke-static {p1, p2, p0, v0}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I

    return-void
.end method
