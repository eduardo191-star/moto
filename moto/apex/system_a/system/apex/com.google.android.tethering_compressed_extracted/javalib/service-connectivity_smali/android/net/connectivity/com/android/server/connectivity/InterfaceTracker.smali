.class public Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;
.super Ljava/lang/Object;
.source "InterfaceTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;
    }
.end annotation


# instance fields
.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;

.field private final mInterfaceMap:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 39
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 48
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    .line 54
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;

    return-void
.end method


# virtual methods
.method public addInterface(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_a

    .line 66
    :cond_4
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;->getIfIndex(Ljava/lang/String;)I

    move-result v0

    :goto_a
    if-nez v0, :cond_20

    .line 69
    const-string p0, "InterfaceTracker"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get interface index for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 72
    :cond_20
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    monitor-enter v1

    .line 73
    :try_start_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    monitor-exit v1

    return-void

    :catchall_2e
    move-exception p0

    monitor-exit v1
    :try_end_30
    .catchall {:try_start_23 .. :try_end_30} :catchall_2e

    throw p0
.end method

.method public getInterfaceIndex(Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1b

    .line 97
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    monitor-enter v1

    .line 98
    :try_start_6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 99
    monitor-exit v1

    return p0

    :catchall_18
    move-exception p0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_6 .. :try_end_1a} :catchall_18

    throw p0

    :cond_1b
    return v0
.end method

.method public removeInterface(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 84
    :cond_4
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    monitor-enter v1

    .line 85
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->mInterfaceMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    :cond_10
    monitor-exit v1

    return v0

    :catchall_12
    move-exception p0

    .line 86
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_12

    throw p0
.end method
