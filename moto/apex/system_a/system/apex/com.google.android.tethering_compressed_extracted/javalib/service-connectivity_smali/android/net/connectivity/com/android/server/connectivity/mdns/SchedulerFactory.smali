.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/SchedulerFactory;
.super Ljava/lang/Object;
.source "SchedulerFactory.java"


# direct methods
.method public static createScheduler(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;
    .registers 2

    .line 33
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/MdnsRealtimeScheduler;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/MdnsRealtimeScheduler;-><init>(Landroid/os/Handler;)V

    return-object v0
.end method
