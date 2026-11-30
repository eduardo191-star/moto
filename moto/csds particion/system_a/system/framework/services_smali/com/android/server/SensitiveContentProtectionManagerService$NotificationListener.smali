.class Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
.super Landroid/service/notification/NotificationListenerService;
.source "SensitiveContentProtectionManagerService.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/SensitiveContentProtectionManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NotificationListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/SensitiveContentProtectionManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/SensitiveContentProtectionManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/SensitiveContentProtectionManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 441
    iput-object p1, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method


# virtual methods
.method public onListenerConnected()V
    .registers 5

    .line 444
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerConnected()V

    .line 445
    const-string v0, "SensitiveContentProtectionManagerService.onListenerConnected"

    const-wide/32 v1, 0x80000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 449
    :try_start_b
    iget-object v0, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    iget-object v0, v0, Lcom/android/server/SensitiveContentProtectionManagerService;->mSensitiveContentProtectionLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_28

    .line 450
    :try_start_10
    iget-object v3, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v3}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmProjectionActive(Lcom/android/server/SensitiveContentProtectionManagerService;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 451
    iget-object v3, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v3}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$mupdateAppsThatShouldBlockScreenCapture(Lcom/android/server/SensitiveContentProtectionManagerService;)V

    goto :goto_20

    .line 453
    :catchall_1e
    move-exception v3

    goto :goto_26

    :cond_20
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_10 .. :try_end_21} :catchall_1e

    .line 455
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 456
    nop

    .line 457
    return-void

    .line 453
    :goto_26
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1e

    .end local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    :try_start_27
    throw v3
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    .line 455
    .restart local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    :catchall_28
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 456
    throw v0
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)V
    .registers 10
    .param p1, "sbn"    # Landroid/service/notification/StatusBarNotification;
    .param p2, "rankingMap"    # Landroid/service/notification/NotificationListenerService$RankingMap;

    .line 461
    invoke-super {p0, p1, p2}, Landroid/service/notification/NotificationListenerService;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)V

    .line 462
    const-string v0, "SensitiveContentProtectionManagerService.onNotificationPosted"

    const-wide/32 v1, 0x80000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 465
    if-nez p1, :cond_1a

    .line 466
    :try_start_d
    const-string v0, "SensitiveContentProtect"

    const-string v3, "Unable to parse null notification"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_18

    .line 497
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 467
    return-void

    .line 497
    :catchall_18
    move-exception v0

    goto :goto_86

    .line 470
    :cond_1a
    if-nez p2, :cond_27

    .line 471
    :try_start_1c
    const-string v0, "SensitiveContentProtect"

    const-string v3, "Ranking map not initialized."

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_18

    .line 497
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 472
    return-void

    .line 475
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    iget-object v0, v0, Lcom/android/server/SensitiveContentProtectionManagerService;->mSensitiveContentProtectionLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_18

    .line 476
    :try_start_2c
    iget-object v3, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v3}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmProjectionActive(Lcom/android/server/SensitiveContentProtectionManagerService;)Z

    move-result v3

    if-nez v3, :cond_3b

    .line 477
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_39

    .line 497
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 477
    return-void

    .line 495
    :catchall_39
    move-exception v3

    goto :goto_84

    .line 481
    :cond_3b
    :try_start_3b
    invoke-static {p1, p2}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$smgetSensitivePackageFromNotification(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)Lcom/android/server/wm/SensitiveContentPackages$PackageInfo;

    move-result-object v3

    .line 483
    .local v3, "packageInfo":Lcom/android/server/wm/SensitiveContentPackages$PackageInfo;
    if-eqz v3, :cond_53

    .line 484
    iget-object v4, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v4}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmWindowManager(Lcom/android/server/SensitiveContentProtectionManagerService;)Lcom/android/server/wm/WindowManagerInternal;

    move-result-object v4

    new-instance v5, Landroid/util/ArraySet;

    .line 485
    invoke-static {v3}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 484
    invoke-virtual {v4, v5}, Lcom/android/server/wm/WindowManagerInternal;->addBlockScreenCaptureForApps(Landroid/util/ArraySet;)V

    .line 488
    :cond_53
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/permission/flags/Flags;->sensitiveContentImprovements()Z

    move-result v4

    if-eqz v4, :cond_7e

    iget-object v4, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v4}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmMediaProjectionSession(Lcom/android/server/SensitiveContentProtectionManagerService;)Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;

    move-result-object v4

    if-eqz v4, :cond_7e

    .line 489
    if-eqz v3, :cond_71

    .line 490
    iget-object v4, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v4}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmMediaProjectionSession(Lcom/android/server/SensitiveContentProtectionManagerService;)Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;

    move-result-object v4

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;->-$$Nest$maddSeenOtpNotificationKey(Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;Ljava/lang/String;)V

    goto :goto_7e

    .line 492
    :cond_71
    iget-object v4, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v4}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmMediaProjectionSession(Lcom/android/server/SensitiveContentProtectionManagerService;)Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;

    move-result-object v4

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;->-$$Nest$maddSeenNotificationKey(Lcom/android/server/SensitiveContentProtectionManagerService$MediaProjectionSession;Ljava/lang/String;)V

    .line 495
    .end local v3    # "packageInfo":Lcom/android/server/wm/SensitiveContentPackages$PackageInfo;
    :cond_7e
    :goto_7e
    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_3b .. :try_end_7f} :catchall_39

    .line 497
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 498
    nop

    .line 499
    return-void

    .line 495
    :goto_84
    :try_start_84
    monitor-exit v0
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_39

    .end local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    .end local p1    # "sbn":Landroid/service/notification/StatusBarNotification;
    .end local p2    # "rankingMap":Landroid/service/notification/NotificationListenerService$RankingMap;
    :try_start_85
    throw v3
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_18

    .line 497
    .restart local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    .restart local p1    # "sbn":Landroid/service/notification/StatusBarNotification;
    .restart local p2    # "rankingMap":Landroid/service/notification/NotificationListenerService$RankingMap;
    :goto_86
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 498
    throw v0
.end method

.method public onNotificationRankingUpdate(Landroid/service/notification/NotificationListenerService$RankingMap;)V
    .registers 6
    .param p1, "rankingMap"    # Landroid/service/notification/NotificationListenerService$RankingMap;

    .line 503
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->onNotificationRankingUpdate(Landroid/service/notification/NotificationListenerService$RankingMap;)V

    .line 504
    const-string v0, "SensitiveContentProtectionManagerService.onNotificationRankingUpdate"

    const-wide/32 v1, 0x80000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 507
    if-nez p1, :cond_1a

    .line 508
    :try_start_d
    const-string v0, "SensitiveContentProtect"

    const-string v3, "Ranking map not initialized."

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_18

    .line 518
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 509
    return-void

    .line 518
    :catchall_18
    move-exception v0

    goto :goto_37

    .line 512
    :cond_1a
    :try_start_1a
    iget-object v0, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    iget-object v0, v0, Lcom/android/server/SensitiveContentProtectionManagerService;->mSensitiveContentProtectionLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1f
    .catchall {:try_start_1a .. :try_end_1f} :catchall_18

    .line 513
    :try_start_1f
    iget-object v3, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v3}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$fgetmProjectionActive(Lcom/android/server/SensitiveContentProtectionManagerService;)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 514
    iget-object v3, p0, Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;->this$0:Lcom/android/server/SensitiveContentProtectionManagerService;

    invoke-static {v3, p1}, Lcom/android/server/SensitiveContentProtectionManagerService;->-$$Nest$mupdateAppsThatShouldBlockScreenCapture(Lcom/android/server/SensitiveContentProtectionManagerService;Landroid/service/notification/NotificationListenerService$RankingMap;)V

    goto :goto_2f

    .line 516
    :catchall_2d
    move-exception v3

    goto :goto_35

    :cond_2f
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_2d

    .line 518
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 519
    nop

    .line 520
    return-void

    .line 516
    :goto_35
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_2d

    .end local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    .end local p1    # "rankingMap":Landroid/service/notification/NotificationListenerService$RankingMap;
    :try_start_36
    throw v3
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_18

    .line 518
    .restart local p0    # "this":Lcom/android/server/SensitiveContentProtectionManagerService$NotificationListener;
    .restart local p1    # "rankingMap":Landroid/service/notification/NotificationListenerService$RankingMap;
    :goto_37
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 519
    throw v0
.end method
