.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;
.super Landroid/content/BroadcastReceiver;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 2

    .line 2237
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 2242
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object p2

    const/4 v0, 0x3

    invoke-static {p1, v0, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mperformPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 2245
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mregisterGlobalAlert(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    return-void
.end method
