.class public Lcom/android/server/biometrics/BiometricNotificationLogger;
.super Landroid/service/notification/NotificationListenerService;
.source "BiometricNotificationLogger.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FRRNotificationListener"


# instance fields
.field private mLogger:Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 36
    invoke-static {}, Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;->getInstance()Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/biometrics/BiometricNotificationLogger;-><init>(Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;)V

    .line 37
    return-void
.end method

.method constructor <init>(Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;)V
    .registers 2
    .param p1, "logger"    # Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 40
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/biometrics/BiometricNotificationLogger;->mLogger:Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;

    .line 42
    return-void
.end method


# virtual methods
.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;)V
    .registers 7
    .param p1, "sbn"    # Landroid/service/notification/StatusBarNotification;
    .param p2, "map"    # Landroid/service/notification/NotificationListenerService$RankingMap;

    .line 46
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    :cond_8
    goto :goto_60

    .line 49
    :cond_9
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "FaceEnroll"

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_62

    :cond_17
    goto :goto_2a

    :sswitch_18
    const-string v1, "FingerprintEnroll"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    move v0, v3

    goto :goto_2b

    :sswitch_22
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    goto :goto_2b

    :goto_2a
    const/4 v0, -0x1

    :goto_2b
    packed-switch v0, :pswitch_data_6c

    goto :goto_5f

    .line 53
    :pswitch_2f
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    if-ne v0, v2, :cond_37

    .line 54
    const/4 v0, 0x4

    goto :goto_38

    .line 55
    :cond_37
    move v0, v3

    :goto_38
    nop

    .line 56
    .local v0, "modality":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onNotificationPosted, tag=("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FRRNotificationListener"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v1, p0, Lcom/android/server/biometrics/BiometricNotificationLogger;->mLogger:Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;

    invoke-virtual {v1, v3, v0}, Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;->logFrameworkNotification(II)V

    .line 61
    nop

    .line 65
    .end local v0    # "modality":I
    :goto_5f
    return-void

    .line 47
    :goto_60
    return-void

    nop

    :sswitch_data_62
    .sparse-switch
        -0x7f114a7d -> :sswitch_22
        0x6a81ea8a -> :sswitch_18
    .end sparse-switch

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2f
    .end packed-switch
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/NotificationListenerService$RankingMap;I)V
    .registers 8
    .param p1, "sbn"    # Landroid/service/notification/StatusBarNotification;
    .param p2, "rankingMap"    # Landroid/service/notification/NotificationListenerService$RankingMap;
    .param p3, "reason"    # I

    .line 70
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    :cond_8
    goto/16 :goto_7b

    .line 73
    :cond_a
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "FaceEnroll"

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_7c

    :cond_18
    goto :goto_2b

    :sswitch_19
    const-string v1, "FingerprintEnroll"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    move v0, v3

    goto :goto_2c

    :sswitch_23
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    goto :goto_2c

    :goto_2b
    const/4 v0, -0x1

    :goto_2c
    packed-switch v0, :pswitch_data_86

    goto :goto_7a

    .line 76
    :pswitch_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onNotificationRemoved, tag=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), reason=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 76
    const-string v1, "FRRNotificationListener"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v0

    if-ne v0, v2, :cond_60

    .line 80
    const/4 v3, 0x4

    goto :goto_61

    .line 81
    :cond_60
    nop

    :goto_61
    move v0, v3

    .line 82
    .local v0, "modality":I
    packed-switch p3, :pswitch_data_8e

    .line 96
    const-string/jumbo v2, "unhandled reason, ignoring logging"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    goto :goto_7a

    .line 91
    :pswitch_6c
    iget-object v1, p0, Lcom/android/server/biometrics/BiometricNotificationLogger;->mLogger:Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v0}, Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;->logFrameworkNotification(II)V

    .line 94
    goto :goto_7a

    .line 85
    :pswitch_73
    iget-object v1, p0, Lcom/android/server/biometrics/BiometricNotificationLogger;->mLogger:Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Lcom/android/server/biometrics/log/BiometricFrameworkStatsLogger;->logFrameworkNotification(II)V

    .line 88
    nop

    .line 103
    .end local v0    # "modality":I
    :goto_7a
    return-void

    .line 71
    :goto_7b
    return-void

    :sswitch_data_7c
    .sparse-switch
        -0x7f114a7d -> :sswitch_23
        0x6a81ea8a -> :sswitch_19
    .end sparse-switch

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_30
        :pswitch_30
    .end packed-switch

    :pswitch_data_8e
    .packed-switch 0x1
        :pswitch_73
        :pswitch_6c
    .end packed-switch
.end method
