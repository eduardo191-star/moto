.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$2;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"

# interfaces
.implements Landroid/net/TetheringManager$TetheringEventCallback;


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

    .line 2229
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$2;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpstreamChanged(Landroid/net/Network;)V
    .registers 3

    .line 2232
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$2;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    const/16 p1, 0x9

    .line 2233
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object p1

    const/4 v0, 0x1

    .line 2232
    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mperformPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    return-void
.end method
