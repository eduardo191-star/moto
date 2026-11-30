.class public final Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final sPackageFilter:Landroid/content/IntentFilter;


# instance fields
.field public mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    const-string v1, "android.health.connect.action.ONBOARDING_NOTIFICATION_DISMISSED"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.health.connect.action.ONBOARDING_NOTIFICATION_CLICKED"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->sPackageFilter:Landroid/content/IntentFilter;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p0

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v0, "Failed to handle intent: "

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string p2, "HealthConnectOnboardingReceiver"

    .line 21
    .line 22
    invoke-static {p2, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_7e

    .line 8
    :cond_7
    const-string v1, "android.health.connect.extra.ONBOARDING_STATE"

    .line 9
    .line 10
    const/4 v2, 0x2

    .line 11
    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    const-string v1, "android.health.connect.action.ONBOARDING_NOTIFICATION_DISMISSED"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const/16 v3, 0x451

    .line 22
    .line 23
    const-string v4, "HealthConnectOnboardingReceiver"

    .line 24
    .line 25
    if-eqz v1, :cond_38

    .line 26
    .line 27
    new-instance p1, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v0, "Onboarding notification dismissed, onboarding state: "

    .line 30
    .line 31
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-static {v4, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 45
    .line 46
    iget-object p0, p0, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 47
    .line 48
    invoke-static {p2}, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->onboardingStateToNotificationId(I)I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    const/4 p2, 0x3

    .line 53
    invoke-virtual {p0, v3, p1, p2}, Landroid/health/HealthFitnessStatsLog;->write(III)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_38
    const-string v1, "android.health.connect.action.ONBOARDING_NOTIFICATION_CLICKED"

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_7e

    .line 64
    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v1, "Onboarding notification clicked, onboarding state: "

    .line 68
    .line 69
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-static {v4, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    new-instance v0, Landroid/content/Intent;

    .line 83
    .line 84
    const-string v1, "android.health.connect.action.SYNC_MORE_APPS"

    .line 85
    .line 86
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    const/high16 v1, 0x10000000

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    const/4 v4, 0x0

    .line 99
    invoke-virtual {v1, v0, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    if-eqz v1, :cond_69

    .line 104
    .line 105
    goto :goto_70

    .line 106
    :cond_69
    new-instance v0, Landroid/content/Intent;

    .line 107
    .line 108
    const-string v1, "android.health.connect.action.HEALTH_HOME_SETTINGS"

    .line 109
    .line 110
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    :goto_70
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 114
    .line 115
    .line 116
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 117
    .line 118
    iget-object p0, p0, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 119
    .line 120
    invoke-static {p2}, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->onboardingStateToNotificationId(I)I

    .line 121
    .line 122
    .line 123
    move-result p1

    .line 124
    invoke-virtual {p0, v3, p1, v2}, Landroid/health/HealthFitnessStatsLog;->write(III)V

    .line 125
    .line 126
    .line 127
    :cond_7e
    :goto_7e
    return-void
.end method
