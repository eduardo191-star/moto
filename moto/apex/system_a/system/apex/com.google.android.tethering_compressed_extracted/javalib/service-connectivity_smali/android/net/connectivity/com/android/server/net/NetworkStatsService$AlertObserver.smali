.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;
.super Landroid/net/connectivity/com/android/net/module/util/BaseNetdUnsolicitedEventListener;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AlertObserver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 2

    .line 1032
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/BaseNetdUnsolicitedEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onQuotaLimitReached(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1035
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 1037
    const-string p2, "globalAlert"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 1040
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/Handler;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_31

    .line 1041
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmSettings(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    move-result-object p0

    .line 1042
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getPollDelay()J

    move-result-wide v0

    .line 1041
    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_31
    return-void
.end method
