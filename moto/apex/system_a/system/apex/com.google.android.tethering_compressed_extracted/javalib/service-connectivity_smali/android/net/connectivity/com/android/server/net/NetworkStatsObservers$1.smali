.class Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;
.super Ljava/lang/Object;
.source "NetworkStatsObservers.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;)V
    .registers 2

    .line 155
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 5

    .line 158
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_23

    const/4 v2, 0x2

    if-eq v0, v2, :cond_17

    const/4 v2, 0x3

    if-eq v0, v2, :cond_d

    const/4 p0, 0x0

    return p0

    .line 168
    :cond_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->-$$Nest$mhandleUpdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    return v1

    .line 164
    :cond_17
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/DataUsageRequest;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->-$$Nest$mhandleUnregister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;I)V

    return v1

    .line 160
    :cond_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->-$$Nest$mhandleRegister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V

    return v1
.end method
