.class Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;
.super Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;
.source "NotificationAttentionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/notification/NotificationAttentionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StrategyAvalanche"
.end annotation


# static fields
.field private static final COMMON_KEY:Ljava/lang/String; = "cross_app_common_key"


# instance fields
.field private final mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

.field private mLastAvalancheTriggerTimestamp:J

.field private mLastNotificationTimestamp:J

.field private final mTimeoutAvalanche:I


# direct methods
.method constructor <init>(IIIIILcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;Lcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;)V
    .registers 14
    .param p1, "timeoutPolite"    # I
    .param p2, "timeoutMuted"    # I
    .param p3, "volumePolite"    # I
    .param p4, "volumeMuted"    # I
    .param p5, "timeoutAvalanche"    # I
    .param p6, "appStrategy"    # Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;
    .param p7, "exemptionProvider"    # Lcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;

    .line 1388
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;-><init>(IIIILcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;)V

    .line 1380
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastNotificationTimestamp:J

    .line 1383
    iput-wide v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastAvalancheTriggerTimestamp:J

    .line 1390
    iput p5, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mTimeoutAvalanche:I

    .line 1391
    iput-object p6, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    .line 1393
    sget-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v0, :cond_3b

    .line 1394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StrategyAvalanche: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NotifAttentionHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1397
    :cond_3b
    return-void
.end method

.method private isAvalancheExempted(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 8
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1563
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheExemptedFullVolume(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 1564
    return v1

    .line 1568
    :cond_8
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->isConversation()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1569
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification;->getWhen()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastAvalancheTriggerTimestamp:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_1d

    .line 1570
    return v1

    .line 1573
    :cond_1d
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_26

    .line 1574
    return v1

    .line 1577
    :cond_26
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification;->isColorized()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1578
    return v1

    .line 1581
    :cond_31
    const/4 v0, 0x0

    return v0
.end method

.method private isAvalancheExemptedFullVolume(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 5
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1543
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->isConversation()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getChannel()Landroid/app/NotificationChannel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->isImportantConversation()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1544
    return v1

    .line 1548
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    const-class v2, Landroid/app/Notification$CallStyle;

    invoke-virtual {v0, v2}, Landroid/app/Notification;->isStyle(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1549
    return v1

    .line 1553
    :cond_1f
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 1554
    .local v0, "category":Ljava/lang/String;
    const-string/jumbo v2, "reminder"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    nop

    if-nez v2, :cond_3f

    .line 1555
    const-string v2, "event"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_3f

    .line 1559
    :cond_38
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->mExemptionProvider:Lcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;

    invoke-interface {v1, p1}, Lcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;->isExempted(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v1

    return v1

    .line 1556
    :cond_3f
    :goto_3f
    return v1
.end method


# virtual methods
.method getChannelKey(Lcom/android/server/notification/NotificationRecord;)Ljava/lang/String;
    .registers 4
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1468
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheActive()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 1469
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotificationsAttnUpdate()Z

    .line 1480
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getChannel()Landroid/app/NotificationChannel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->hasUserSetSound()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1481
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getChannelKey(Lcom/android/server/notification/NotificationRecord;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1484
    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getNormalizedUserId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "cross_app_common_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1488
    :cond_37
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getChannelKey(Lcom/android/server/notification/NotificationRecord;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;)J
    .registers 4
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1501
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotificationsAttnUpdate()Z

    .line 1509
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getChannel()Landroid/app/NotificationChannel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->hasUserSetSound()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1510
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;)J

    move-result-wide v0

    return-wide v0

    .line 1512
    :cond_12
    iget-wide v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastNotificationTimestamp:J

    return-wide v0
.end method

.method getNextState(IJLcom/android/server/notification/NotificationRecord;)I
    .registers 6
    .param p1, "currState"    # I
    .param p2, "timeSinceLastNotif"    # J
    .param p4, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1434
    invoke-direct {p0, p4}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheExempted(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1435
    const/4 v0, 0x2

    return v0

    .line 1437
    :cond_8
    invoke-direct {p0, p4}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheExemptedFullVolume(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1438
    const/4 v0, 0x0

    return v0

    .line 1440
    :cond_10
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getNextState(IJ)I

    move-result v0

    return v0
.end method

.method public getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1444
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheActive()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1445
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v0

    return v0

    .line 1447
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v0

    return v0
.end method

.method public getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1453
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheActive()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1454
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F

    move-result v0

    return v0

    .line 1456
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F

    move-result v0

    return v0
.end method

.method isActive()Z
    .registers 2

    .line 1534
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheActive()Z

    move-result v0

    return v0
.end method

.method isAvalancheActive()Z
    .registers 5

    .line 1524
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastAvalancheTriggerTimestamp:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mTimeoutAvalanche:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->mIsActive:Z

    .line 1526
    sget-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v0, :cond_2f

    .line 1527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StrategyAvalanche: active "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->mIsActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NotifAttentionHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1529
    :cond_2f
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->mIsActive:Z

    return v0
.end method

.method onNotificationPosted(Lcom/android/server/notification/NotificationRecord;)V
    .registers 9
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1401
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->isAvalancheActive()Z

    move-result v0

    if-eqz v0, :cond_58

    .line 1402
    invoke-virtual {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->shouldIgnoreNotification(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1403
    return-void

    .line 1407
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->getLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 1409
    .local v0, "timeSinceLastNotif":J
    invoke-virtual {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->getChannelKey(Lcom/android/server/notification/NotificationRecord;)Ljava/lang/String;

    move-result-object v2

    .line 1410
    .local v2, "key":Ljava/lang/String;
    invoke-virtual {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v3

    .line 1412
    .local v3, "currState":I
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotificationsAttnUpdate()Z

    .line 1415
    invoke-virtual {p0, v3, v0, v1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getNextState(IJ)I

    move-result v4

    .line 1418
    .local v4, "nextState":I
    sget-boolean v5, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v5, :cond_4f

    .line 1419
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "StrategyAvalanche onNotificationPosted time delta: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " vol state: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " key: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "NotifAttentionHelper"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1425
    :cond_4f
    iget-object v5, p0, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->mVolumeStates:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1428
    .end local v0    # "timeSinceLastNotif":J
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "currState":I
    .end local v4    # "nextState":I
    :cond_58
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->onNotificationPosted(Lcom/android/server/notification/NotificationRecord;)V

    .line 1429
    return-void
.end method

.method public onUserInteraction(Lcom/android/server/notification/NotificationRecord;)V
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1462
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->onUserInteraction(Lcom/android/server/notification/NotificationRecord;)V

    .line 1463
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->onUserInteraction(Lcom/android/server/notification/NotificationRecord;)V

    .line 1464
    return-void
.end method

.method setApplyCooldownPerPackage(Z)V
    .registers 3
    .param p1, "applyPerPackage"    # Z

    .line 1519
    invoke-super {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->setApplyCooldownPerPackage(Z)V

    .line 1520
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->setApplyCooldownPerPackage(Z)V

    .line 1521
    return-void
.end method

.method public setLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;J)V
    .registers 5
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "timestampMillis"    # J

    .line 1495
    invoke-super {p0, p1, p2, p3}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->setLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;J)V

    .line 1496
    iput-wide p2, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastNotificationTimestamp:J

    .line 1497
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mAppStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->setLastNotificationUpdateTimeMs(Lcom/android/server/notification/NotificationRecord;J)V

    .line 1498
    return-void
.end method

.method setTriggerTimeMs(J)V
    .registers 3
    .param p1, "timestamp"    # J

    .line 1538
    iput-wide p1, p0, Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;->mLastAvalancheTriggerTimestamp:J

    .line 1539
    return-void
.end method
