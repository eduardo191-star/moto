.class public final Lcom/android/server/healthconnect/HealthConnectDailyService;
.super Landroid/app/job/JobService;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I

.field private static volatile sUserHandle:Landroid/os/UserHandle;


# direct methods
.method public static $r8$lambda$aKKpib_4StaEH2TjWIsJsaxq9qU(Lcom/android/server/healthconnect/HealthConnectDailyService;Landroid/content/Context;Lcom/android/server/healthconnect/injector/HealthConnectInjector;Landroid/app/job/JobParameters;)V
    .registers 10

    .line 1
    check-cast p2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 2
    .line 3
    iget-object v0, p2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 4
    .line 5
    iget-object v1, p2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingNotificationSender:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;

    .line 6
    .line 7
    iget-object p2, p2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

    .line 8
    .line 9
    sget-object v2, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    sget v3, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationJob;->MIN_JOB_ID:I

    .line 15
    .line 16
    invoke-virtual {p2}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->getOnboardingNotificationState()I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    const-string v3, "OnboardingNotificationJob"

    .line 21
    .line 22
    if-nez p2, :cond_30

    .line 23
    .line 24
    const-string v4, "All onboarding notifications were seen. Cancelling the job."

    .line 25
    .line 26
    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    const-class v4, Landroid/app/job/JobScheduler;

    .line 30
    .line 31
    invoke-virtual {p1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    check-cast p1, Landroid/app/job/JobScheduler;

    .line 36
    .line 37
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    const-string v4, "HEALTH_CONNECT_ONBOARDING_NOTIFICATION_JOB"

    .line 41
    .line 42
    invoke-virtual {p1, v4}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {p1}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 47
    .line 48
    .line 49
    :cond_30
    const/4 p1, 0x0

    .line 50
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->updateAndGetOnboardingState(Z)I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    const/4 v4, 0x1

    .line 55
    if-eqz v0, :cond_5b

    .line 56
    .line 57
    if-eq v0, v4, :cond_3b

    .line 58
    .line 59
    goto :goto_79

    .line 60
    :cond_3b
    const/4 v0, 0x2

    .line 61
    and-int/2addr p2, v0

    .line 62
    if-eqz p2, :cond_55

    .line 63
    .line 64
    iget-object p2, v1, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 65
    .line 66
    const-string v3, "one_app_onboarding_notification_title"

    .line 67
    .line 68
    invoke-virtual {p2, v3}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    const-string v5, "one_app_onboarding_notification_summary"

    .line 73
    .line 74
    invoke-virtual {p2, v5}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p2

    .line 78
    invoke-virtual {v1, v4, v3, p2}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->createNotification(ILjava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    invoke-virtual {v1, v2, p2, v0, v4}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->sendNotification(Landroid/os/UserHandle;Landroid/app/Notification;II)V

    .line 83
    .line 84
    .line 85
    goto :goto_79

    .line 86
    :cond_55
    const-string p2, "User has seen one app connected notification"

    .line 87
    .line 88
    invoke-static {v3, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    goto :goto_79

    .line 92
    :cond_5b
    and-int/2addr p2, v4

    .line 93
    if-eqz p2, :cond_74

    .line 94
    .line 95
    iget-object p2, v1, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 96
    .line 97
    const-string v0, "zero_apps_onboarding_notification_title"

    .line 98
    .line 99
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v3, "zero_apps_onboarding_notification_summary"

    .line 104
    .line 105
    invoke-virtual {p2, v3}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    invoke-virtual {v1, p1, v0, p2}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->createNotification(ILjava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    .line 110
    .line 111
    .line 112
    move-result-object p2

    .line 113
    invoke-virtual {v1, v2, p2, v4, p1}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->sendNotification(Landroid/os/UserHandle;Landroid/app/Notification;II)V

    .line 114
    .line 115
    .line 116
    goto :goto_79

    .line 117
    :cond_74
    const-string p2, "User has seen zero app connected notification"

    .line 118
    .line 119
    invoke-static {v3, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    :goto_79
    invoke-virtual {p0, p3, p1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 123
    .line 124
    .line 125
    return-void
.end method

.method public static $r8$lambda$br15GBBHnNFdP4ByD6jXCocrZE4(Lcom/android/server/healthconnect/HealthConnectDailyService;Landroid/content/Context;Landroid/app/job/JobParameters;Lcom/android/server/healthconnect/exportimport/ExportManager;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;)V
    .registers 11

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    sget v2, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->MIN_JOB_ID:I

    .line 11
    .line 12
    iget-object v2, p4, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 13
    .line 14
    const-string v3, "export_period_key"

    .line 15
    .line 16
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const/4 v3, 0x0

    .line 21
    if-nez v2, :cond_18

    .line 22
    .line 23
    move v2, v3

    .line 24
    goto :goto_1c

    .line 25
    :cond_18
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    :goto_1c
    const/4 v4, 0x1

    .line 30
    if-gtz v2, :cond_21

    .line 31
    .line 32
    move v2, v4

    .line 33
    goto :goto_32

    .line 34
    :cond_21
    invoke-virtual {p3, v0}, Lcom/android/server/healthconnect/exportimport/ExportManager;->runExport(Landroid/os/UserHandle;)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    const-string v5, "is_first_export"

    .line 39
    .line 40
    invoke-virtual {v1, v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v2, :cond_32

    .line 45
    .line 46
    if-eqz v1, :cond_32

    .line 47
    .line 48
    invoke-static {v0, p1, p4, p3}, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->schedulePeriodicExportJob(Landroid/os/UserHandle;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/exportimport/ExportManager;)V

    .line 49
    .line 50
    .line 51
    :cond_32
    :goto_32
    xor-int/lit8 p1, v2, 0x1

    .line 52
    .line 53
    invoke-virtual {p0, p2, p1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static schedule(Landroid/app/job/JobScheduler;Landroid/os/UserHandle;Landroid/app/job/JobInfo;)V
    .registers 3

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    sput-object p1, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 5
    .line 6
    invoke-virtual {p0, p2}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 p1, 0x1

    .line 11
    if-eq p0, p1, :cond_29

    .line 12
    .line 13
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string p1, "Failed to schedule the job: "

    .line 16
    .line 17
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string p2, "job_name"

    .line 25
    .line 26
    invoke-virtual {p1, p2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    const-string p1, "HealthConnectDailyService"

    .line 38
    .line 39
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    :cond_29
    return-void
.end method


# virtual methods
.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    const-string v3, "user_id"

    .line 10
    .line 11
    const/4 v4, -0x1

    .line 12
    invoke-virtual {v2, v3, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-virtual {v1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    const-string v5, "job_name"

    .line 21
    .line 22
    invoke-virtual {v3, v5}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v0}, Landroid/app/job/JobService;->getApplicationContext()Landroid/content/Context;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    const/4 v6, 0x0

    .line 31
    if-eq v2, v4, :cond_2c

    .line 32
    .line 33
    sget-object v7, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 34
    .line 35
    if-eqz v7, :cond_2c

    .line 36
    .line 37
    sget-object v7, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 38
    .line 39
    invoke-virtual {v7}, Landroid/os/UserHandle;->getIdentifier()I

    .line 40
    .line 41
    .line 42
    move-result v7

    .line 43
    if-eq v2, v7, :cond_2f

    .line 44
    .line 45
    :cond_2c
    :goto_2c
    move v3, v6

    .line 46
    goto/16 :goto_1eb

    .line 47
    .line 48
    :cond_2f
    if-nez v3, :cond_32

    .line 49
    .line 50
    goto :goto_2c

    .line 51
    :cond_32
    sget-object v2, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 52
    .line 53
    if-eqz v2, :cond_1e5

    .line 54
    .line 55
    move-object v7, v2

    .line 56
    check-cast v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 57
    .line 58
    iget-object v8, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 59
    .line 60
    iget-object v9, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 61
    .line 62
    iget-object v10, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 63
    .line 64
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 68
    .line 69
    .line 70
    move-result v11

    .line 71
    const/4 v12, 0x2

    .line 72
    const/4 v13, 0x1

    .line 73
    sparse-switch v11, :sswitch_data_1ec

    .line 74
    .line 75
    .line 76
    goto :goto_82

    .line 77
    :sswitch_4c
    const-string v11, "migration_pause_job"

    .line 78
    .line 79
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v11

    .line 83
    if-nez v11, :cond_55

    .line 84
    .line 85
    goto :goto_82

    .line 86
    :cond_55
    const/4 v4, 0x4

    .line 87
    goto :goto_82

    .line 88
    :sswitch_57
    const-string v11, "periodic_export_job"

    .line 89
    .line 90
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v11

    .line 94
    if-nez v11, :cond_60

    .line 95
    .line 96
    goto :goto_82

    .line 97
    :cond_60
    const/4 v4, 0x3

    .line 98
    goto :goto_82

    .line 99
    :sswitch_62
    const-string v11, "onboarding_notification_job"

    .line 100
    .line 101
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v11

    .line 105
    if-nez v11, :cond_6b

    .line 106
    .line 107
    goto :goto_82

    .line 108
    :cond_6b
    move v4, v12

    .line 109
    goto :goto_82

    .line 110
    :sswitch_6d
    const-string v11, "hc_daily_job"

    .line 111
    .line 112
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v11

    .line 116
    if-nez v11, :cond_76

    .line 117
    .line 118
    goto :goto_82

    .line 119
    :cond_76
    move v4, v13

    .line 120
    goto :goto_82

    .line 121
    :sswitch_78
    const-string v11, "migration_completion_job"

    .line 122
    .line 123
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v11

    .line 127
    if-nez v11, :cond_81

    .line 128
    .line 129
    goto :goto_82

    .line 130
    :cond_81
    move v4, v6

    .line 131
    :goto_82
    packed-switch v4, :pswitch_data_202

    .line 132
    .line 133
    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    .line 135
    .line 136
    const-string v1, "Job name "

    .line 137
    .line 138
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    const-string v1, " is not supported."

    .line 145
    .line 146
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    const-string v1, "HealthConnectDailyService"

    .line 154
    .line 155
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    .line 157
    .line 158
    return v6

    .line 159
    :pswitch_9e
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;

    .line 160
    .line 161
    invoke-direct {v2, v13}, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;-><init>(I)V

    .line 162
    .line 163
    .line 164
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 165
    .line 166
    iput-object v5, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 167
    .line 168
    iput-object v9, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 169
    .line 170
    iput-object v10, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 171
    .line 172
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 173
    .line 174
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v8, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 178
    .line 179
    .line 180
    return v13

    .line 181
    :pswitch_b4
    iget-object v2, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 182
    .line 183
    iget-object v3, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 184
    .line 185
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;

    .line 186
    .line 187
    invoke-direct {v4, v12}, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;-><init>(I)V

    .line 188
    .line 189
    .line 190
    iput-object v0, v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 191
    .line 192
    iput-object v5, v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 193
    .line 194
    iput-object v1, v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 195
    .line 196
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 197
    .line 198
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 199
    .line 200
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v8, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 204
    .line 205
    .line 206
    return v13

    .line 207
    :pswitch_ce
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda4;

    .line 208
    .line 209
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 210
    .line 211
    .line 212
    iput-object v0, v3, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 213
    .line 214
    iput-object v5, v3, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda4;->f$1:Landroid/content/Context;

    .line 215
    .line 216
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 217
    .line 218
    iput-object v1, v3, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda4;->f$3:Landroid/app/job/JobParameters;

    .line 219
    .line 220
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v8, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 224
    .line 225
    .line 226
    return v13

    .line 227
    :pswitch_e2
    new-instance v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;

    .line 228
    .line 229
    iget-object v4, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 230
    .line 231
    iget-object v9, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 232
    .line 233
    iget-object v10, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 234
    .line 235
    iget-object v11, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 236
    .line 237
    iget-object v12, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 238
    .line 239
    iget-object v14, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 240
    .line 241
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 242
    .line 243
    .line 244
    iput-object v4, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 245
    .line 246
    iput-object v9, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 247
    .line 248
    iput-object v10, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 249
    .line 250
    iput-object v11, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 251
    .line 252
    iput-object v12, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 253
    .line 254
    iput-object v14, v3, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mActivityDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 255
    .line 256
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 257
    .line 258
    .line 259
    sget-object v4, Lcom/android/server/healthconnect/HealthConnectDailyService;->sUserHandle:Landroid/os/UserHandle;

    .line 260
    .line 261
    const/4 v9, 0x0

    .line 262
    iget-object v10, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 263
    .line 264
    invoke-static {v5, v4, v9, v10}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 265
    .line 266
    .line 267
    move-result-object v4

    .line 268
    new-instance v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;

    .line 269
    .line 270
    iget-object v10, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 271
    .line 272
    iget-object v11, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 273
    .line 274
    iget-object v12, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 275
    .line 276
    iget-object v14, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 277
    .line 278
    iget-object v15, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 279
    .line 280
    move/from16 v16, v13

    .line 281
    .line 282
    iget-object v13, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 283
    .line 284
    iget-object v6, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 285
    .line 286
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 287
    .line 288
    .line 289
    iput-object v4, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mHcContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 290
    .line 291
    iput-object v10, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 292
    .line 293
    iput-object v11, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 294
    .line 295
    iput-object v12, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 296
    .line 297
    iput-object v14, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 298
    .line 299
    iput-object v13, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 300
    .line 301
    iput-object v15, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 302
    .line 303
    iput-object v6, v9, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 304
    .line 305
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 306
    .line 307
    .line 308
    new-instance v4, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;

    .line 309
    .line 310
    iget-object v6, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 311
    .line 312
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 313
    .line 314
    .line 315
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 316
    .line 317
    .line 318
    move-result-object v10

    .line 319
    iput-object v10, v4, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 320
    .line 321
    iput-object v6, v4, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 322
    .line 323
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 324
    .line 325
    .line 326
    new-instance v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;

    .line 327
    .line 328
    iget-object v10, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 329
    .line 330
    iget-object v11, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 331
    .line 332
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 333
    .line 334
    .line 335
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 336
    .line 337
    iput-object v11, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 338
    .line 339
    new-instance v10, Ljava/util/HashMap;

    .line 340
    .line 341
    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 342
    .line 343
    .line 344
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackagesPerDataType:Ljava/util/Map;

    .line 345
    .line 346
    new-instance v10, Ljava/util/HashSet;

    .line 347
    .line 348
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 349
    .line 350
    .line 351
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesReadOrWritten:Ljava/util/Set;

    .line 352
    .line 353
    new-instance v10, Ljava/util/HashSet;

    .line 354
    .line 355
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 356
    .line 357
    .line 358
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesRead:Ljava/util/Set;

    .line 359
    .line 360
    new-instance v10, Ljava/util/HashSet;

    .line 361
    .line 362
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 363
    .line 364
    .line 365
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesWritten:Ljava/util/Set;

    .line 366
    .line 367
    new-instance v10, Ljava/util/HashSet;

    .line 368
    .line 369
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 370
    .line 371
    .line 372
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypeShared:Ljava/util/Set;

    .line 373
    .line 374
    new-instance v10, Ljava/util/HashMap;

    .line 375
    .line 376
    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 377
    .line 378
    .line 379
    iput-object v10, v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackages:Ljava/util/Map;

    .line 380
    .line 381
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 382
    .line 383
    .line 384
    new-instance v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;

    .line 385
    .line 386
    iget-object v11, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 387
    .line 388
    invoke-virtual {v0}, Landroid/app/job/JobService;->getUser()Landroid/os/UserHandle;

    .line 389
    .line 390
    .line 391
    move-result-object v12

    .line 392
    iget-object v13, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 393
    .line 394
    iget-object v14, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 395
    .line 396
    iget-object v15, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 397
    .line 398
    iget-object v7, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 399
    .line 400
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 401
    .line 402
    .line 403
    iput-object v11, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 404
    .line 405
    iput-object v5, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mContext:Landroid/content/Context;

    .line 406
    .line 407
    iput-object v13, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 408
    .line 409
    iput-object v14, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 410
    .line 411
    iput-object v12, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mUser:Landroid/os/UserHandle;

    .line 412
    .line 413
    iput-object v15, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 414
    .line 415
    iput-object v7, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 416
    .line 417
    const/4 v5, 0x0

    .line 418
    new-array v7, v5, [I

    .line 419
    .line 420
    iput-object v7, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesActive:[I

    .line 421
    .line 422
    new-array v7, v5, [I

    .line 423
    .line 424
    iput-object v7, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesDisabled:[I

    .line 425
    .line 426
    iput v5, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsReadersCount:I

    .line 427
    .line 428
    iput v5, v10, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsWritersCount:I

    .line 429
    .line 430
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 431
    .line 432
    .line 433
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;

    .line 434
    .line 435
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 436
    .line 437
    .line 438
    iput-object v0, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 439
    .line 440
    iput-object v9, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;

    .line 441
    .line 442
    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;

    .line 443
    .line 444
    iput-object v3, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;

    .line 445
    .line 446
    iput-object v6, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;

    .line 447
    .line 448
    iput-object v10, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;

    .line 449
    .line 450
    iput-object v2, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$6:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 451
    .line 452
    iput-object v1, v5, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$7:Landroid/app/job/JobParameters;

    .line 453
    .line 454
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 455
    .line 456
    .line 457
    invoke-virtual {v8, v5}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 458
    .line 459
    .line 460
    return v16

    .line 461
    :pswitch_1cc
    move/from16 v16, v13

    .line 462
    .line 463
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;

    .line 464
    .line 465
    const/4 v3, 0x0

    .line 466
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;-><init>(I)V

    .line 467
    .line 468
    .line 469
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 470
    .line 471
    iput-object v5, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 472
    .line 473
    iput-object v9, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 474
    .line 475
    iput-object v10, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 476
    .line 477
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 478
    .line 479
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 480
    .line 481
    .line 482
    invoke-virtual {v8, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 483
    .line 484
    .line 485
    return v16

    .line 486
    :cond_1e5
    move v3, v6

    .line 487
    const-string v0, "Please initialize an instance of injector and call setInstance."

    .line 488
    .line 489
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    :goto_1eb
    return v3

    .line 493
    :sswitch_data_1ec
    .sparse-switch
        -0x70983a95 -> :sswitch_78
        0x147a3e53 -> :sswitch_6d
        0x3b2fac0d -> :sswitch_62
        0x442384d6 -> :sswitch_57
        0x7a104ac3 -> :sswitch_4c
    .end sparse-switch

    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    :pswitch_data_202
    .packed-switch 0x0
        :pswitch_1cc
        :pswitch_e2
        :pswitch_ce
        :pswitch_b4
        :pswitch_9e
    .end packed-switch
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
