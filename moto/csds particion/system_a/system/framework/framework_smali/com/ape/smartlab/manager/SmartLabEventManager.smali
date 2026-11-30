.class public Lcom/ape/smartlab/manager/SmartLabEventManager;
.super Ljava/lang/Object;
.source "SmartLabEventManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ape/smartlab/manager/SmartLabEventManager$FlushListener;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>(Lcom/ape/smartlab/manager/SmartLabEventManager$FlushListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/ape/smartlab/manager/SmartLabEventManager$FlushListener;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method public static blacklist shutdownTrackPhoneUsageTime(Landroid/content/Context;)V
    .registers 1
    .param p0, "context"    # Landroid/content/Context;

    .line 51
    return-void
.end method


# virtual methods
.method public blacklist dropboxReady(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 57
    return-void
.end method

.method public blacklist flushCache()V
    .registers 1

    .line 44
    return-void
.end method

.method public declared-synchronized blacklist saveEventData(Ljava/lang/String;[B)Z
    .registers 4
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "srcData"    # [B

    monitor-enter p0

    .line 37
    monitor-exit p0

    const/4 v0, 0x0

    return v0
.end method
