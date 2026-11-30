.class public abstract Lcom/android/server/wifi/WifiLocalServices;
.super Ljava/lang/Object;
.source "WifiLocalServices.java"


# static fields
.field private static final sLocalServiceObjects:Landroid/util/ArrayMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiLocalServices;->sLocalServiceObjects:Landroid/util/ArrayMap;

    return-void
.end method

.method public static addService(Ljava/lang/Class;Ljava/lang/Object;)V
    .registers 4

    .line 54
    sget-object v0, Lcom/android/server/wifi/WifiLocalServices;->sLocalServiceObjects:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 55
    :try_start_3
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 58
    invoke-virtual {v0, p0, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_18

    .line 56
    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Overriding service registration"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 59
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_e

    throw p0
.end method

.method public static getService(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 2

    .line 45
    sget-object v0, Lcom/android/server/wifi/WifiLocalServices;->sLocalServiceObjects:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 46
    :try_start_3
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 47
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public static removeServiceForTest(Ljava/lang/Class;)V
    .registers 2

    .line 67
    sget-object v0, Lcom/android/server/wifi/WifiLocalServices;->sLocalServiceObjects:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 68
    :try_start_3
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw p0
.end method
