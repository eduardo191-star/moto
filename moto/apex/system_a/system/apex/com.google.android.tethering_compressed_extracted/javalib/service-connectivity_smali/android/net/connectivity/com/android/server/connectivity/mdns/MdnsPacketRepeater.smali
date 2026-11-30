.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;
.super Ljava/lang/Object;
.source "MdnsPacketRepeater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;
    }
.end annotation


# static fields
.field private static final ALL_ADDRS:[Ljava/net/InetSocketAddress;


# instance fields
.field private final mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

.field private final mEnableDebugLog:Z

.field protected final mHandler:Landroid/os/Handler;

.field private final mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnableDebugLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mEnableDebugLog:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmReplySender(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetALL_ADDRS()[Ljava/net/InetSocketAddress;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->ALL_ADDRS:[Ljava/net/InetSocketAddress;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x2

    .line 42
    new-array v0, v0, [Ljava/net/InetSocketAddress;

    const/4 v1, 0x0

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    aput-object v2, v0, v1

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->ALL_ADDRS:[Ljava/net/InetSocketAddress;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Z)V
    .registers 7

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mHandler:Landroid/os/Handler;

    .line 152
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mReplySender:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    .line 153
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    .line 154
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 155
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mEnableDebugLog:Z

    return-void
.end method


# virtual methods
.method protected startSending(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;J)V
    .registers 8

    .line 159
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mEnableDebugLog:Z

    if-eqz v0, :cond_2f

    .line 160
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Starting send with id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", request "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", delay "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 160
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 163
    :cond_2f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public stop(I)Z
    .registers 5

    .line 171
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 176
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mEnableDebugLog:Z

    if-eqz v0, :cond_24

    .line 177
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping send on id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 179
    :cond_24
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 p0, 0x1

    return p0

    :cond_2b
    const/4 p0, 0x0

    return p0
.end method
