.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/MdnsRealtimeScheduler;
.super Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;
.source "MdnsRealtimeScheduler.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 56
    invoke-super {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->close()V

    return-void
.end method

.method public hasDelayedMessage(I)Z
    .registers 2

    .line 48
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->hasDelayedMessage(I)Z

    move-result p0

    return p0
.end method

.method public postDelayed(Ljava/lang/Runnable;J)Z
    .registers 4

    .line 52
    invoke-super {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p0

    return p0
.end method

.method public removeDelayedMessage(I)V
    .registers 2

    .line 44
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->removeDelayedMessage(I)V

    return-void
.end method

.method public sendDelayedMessage(IIILjava/lang/Object;J)Z
    .registers 7

    .line 40
    invoke-super/range {p0 .. p6}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->sendDelayedMessage(IIILjava/lang/Object;J)Z

    move-result p0

    return p0
.end method
