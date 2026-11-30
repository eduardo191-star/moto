.class public Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;
.super Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RequestInfoPerUidCounter"
.end annotation


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 9062
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;-><init>(I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized decrementCount(I)V
    .registers 3

    monitor-enter p0

    .line 9083
    :try_start_1
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->decrementCountOrThrow(I)V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_4} :catch_7
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    goto :goto_d

    :catchall_5
    move-exception p1

    goto :goto_f

    :catch_7
    move-exception p1

    .line 9085
    :try_start_8
    const-string v0, "Exception when decrement per uid request count: "

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogwtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_5

    .line 9087
    :goto_d
    monitor-exit p0

    return-void

    :goto_f
    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_5

    throw p1
.end method

.method public declared-synchronized decrementCountOrThrow(I)V
    .registers 3

    monitor-enter p0

    .line 9078
    :try_start_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Use decrementCount instead."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_9
    move-exception p1

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized incrementCountOrThrow(I)V
    .registers 5

    const-string v0, "Uid "

    monitor-enter p0

    .line 9068
    :try_start_3
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->incrementCountOrThrow(I)V
    :try_end_6
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_6} :catch_a
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 9074
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    goto :goto_22

    .line 9070
    :catch_a
    :try_start_a
    new-instance v1, Landroid/os/ServiceSpecificException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " exceeded its allotted requests limit"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {v1, v0, p1}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw v1

    :goto_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_8

    throw p1
.end method
