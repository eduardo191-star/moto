.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;
.source "MdnsProber.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V
    .registers 11

    .line 44
    sget-boolean v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Z)V

    return-void
.end method

.method private startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;J)V
    .registers 5

    .line 137
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->startSending(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;J)V

    return-void
.end method


# virtual methods
.method protected getInitialDelay()J
    .registers 5

    .line 126
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x406f400000000000L    # 250.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public restartForConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 4

    .line 144
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->stop(I)Z

    const-wide/16 v0, 0x1388

    .line 151
    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;J)V

    return-void
.end method

.method public startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 4

    .line 133
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->getInitialDelay()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;->startProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;J)V

    return-void
.end method
