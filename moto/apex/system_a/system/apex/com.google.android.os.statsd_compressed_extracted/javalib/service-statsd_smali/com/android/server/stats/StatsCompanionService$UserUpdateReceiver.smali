.class final Lcom/android/server/stats/StatsCompanionService$UserUpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "StatsCompanionService.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 402
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/stats/StatsCompanionService-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService$UserUpdateReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 407
    invoke-static {p1}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sminformAllUids(Landroid/content/Context;)V

    return-void
.end method
