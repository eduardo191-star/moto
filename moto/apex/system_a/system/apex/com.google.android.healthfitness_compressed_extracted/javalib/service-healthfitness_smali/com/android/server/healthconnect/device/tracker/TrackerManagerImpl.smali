.class public final Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mContext:Landroid/content/Context;

.field public final mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

.field public final mNativeStepsNotificationSender:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;

.field public final mNativeStepsNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

.field public final mPackageManager:Landroid/content/pm/PackageManager;

.field public mPermissionListenerOptional:Ljava/util/Optional;

.field public final mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mSubscribed:Z

.field public final mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public final mUserHandle:Landroid/os/UserHandle;

.field public final mUserManager:Landroid/os/UserManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/healthconnect/HealthConnectThreadScheduler;Lcom/android/server/healthconnect/device/DeviceRecordHelper;Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Landroid/os/UserManager;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Landroid/os/UserHandle;Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;)V
    .registers 12

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 6
    .line 7
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 14
    .line 15
    iput-object p5, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 16
    .line 17
    new-instance p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 18
    .line 19
    invoke-direct {p5}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    iput-object v0, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 24
    .line 25
    iput-object v0, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 26
    .line 27
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iput-object v0, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 32
    .line 33
    iput-object p1, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mContext:Landroid/content/Context;

    .line 34
    .line 35
    iput-object p2, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 36
    .line 37
    iput-object p3, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mDeviceRecordHelper:Lcom/android/server/healthconnect/device/DeviceRecordHelper;

    .line 38
    .line 39
    iput-object p4, p5, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    iput-object p5, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 45
    .line 46
    iput-object p6, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mUserManager:Landroid/os/UserManager;

    .line 47
    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    iput-object p1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 53
    .line 54
    iput-object p7, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 55
    .line 56
    iput-object p10, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mNativeStepsNotificationSender:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;

    .line 57
    .line 58
    iput-object p9, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mNativeStepsNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

    .line 59
    .line 60
    iput-object p8, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mUserHandle:Landroid/os/UserHandle;

    .line 61
    .line 62
    iput-object p2, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 63
    .line 64
    return-void
.end method

.method public static packagesEligibleForStepTracking(Landroid/content/Context;Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v0, "android.permission.health.READ_STEPS"

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-wide/16 v1, 0x0

    .line 8
    .line 9
    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->getPackagesHoldingPermissions([Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    new-instance v1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda0;

    .line 22
    .line 23
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    new-instance v1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;

    .line 31
    .line 32
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object p0, v1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    .line 36
    .line 37
    iput-object p1, v1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;->f$1:Landroid/content/pm/PackageManager;

    .line 38
    .line 39
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 40
    .line 41
    .line 42
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    check-cast p0, Ljava/util/List;

    .line 55
    .line 56
    return-object p0
.end method


# virtual methods
.method public final initializeOrRefresh()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    const-string v1, "android.hardware.type.watch"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mUserManager:Landroid/os/UserManager;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const-string v1, "HealthConnectTrackerManagerImpl"

    .line 19
    .line 20
    if-nez v0, :cond_1b

    .line 21
    .line 22
    const-string p0, "User was expected to be unlocked but is not. Aborting initialization."

    .line 23
    .line 24
    invoke-static {v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1b
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 29
    .line 30
    const-class v2, Landroid/hardware/SensorManager;

    .line 31
    .line 32
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Landroid/hardware/SensorManager;

    .line 37
    .line 38
    if-nez v0, :cond_28

    .line 39
    .line 40
    goto :goto_34

    .line 41
    :cond_28
    const/16 v2, 0x13

    .line 42
    .line 43
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    if-eqz v0, :cond_34

    .line 48
    .line 49
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->refreshTrackerStatus()V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_34
    :goto_34
    const-string p0, "No step sensor found. Aborting initialization."

    .line 54
    .line 55
    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    return-void
.end method

.method public final refreshTrackerStatus()V
    .registers 12

    .line 1
    const-string v0, "TRACKING_PREF_1"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v2, "HealthConnectTrackerManagerImpl"

    .line 10
    .line 11
    if-eqz v0, :cond_35

    .line 12
    .line 13
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_35

    .line 18
    .line 19
    const-string v0, "Tracking disabled, aborting initialization."

    .line 20
    .line 21
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 25
    .line 26
    iget-object v1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 27
    .line 28
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    new-instance v2, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;

    .line 32
    .line 33
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v1, v2, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;->f$0:Landroid/content/pm/PackageManager;

    .line 37
    .line 38
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 42
    .line 43
    .line 44
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    iput-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 49
    .line 50
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->unsubscribeFromSensorManager()V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_35
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_58

    .line 61
    .line 62
    new-instance v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda2;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    iput-object p0, v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 68
    .line 69
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 70
    .line 71
    .line 72
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    iput-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 77
    .line 78
    iget-object v3, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 79
    .line 80
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Landroid/content/pm/PackageManager$OnPermissionsChangedListener;

    .line 85
    .line 86
    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->addOnPermissionsChangeListener(Landroid/content/pm/PackageManager$OnPermissionsChangedListener;)V

    .line 87
    .line 88
    .line 89
    :cond_58
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 90
    .line 91
    iget-object v3, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 92
    .line 93
    invoke-static {v0, v3}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->packagesEligibleForStepTracking(Landroid/content/Context;Landroid/content/pm/PackageManager;)Ljava/util/List;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    iget-object v3, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mNativeStepsNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

    .line 102
    .line 103
    const/4 v4, 0x1

    .line 104
    if-eqz v0, :cond_75

    .line 105
    .line 106
    const-string v0, "No packages eligible for step tracking. Aborting initialization."

    .line 107
    .line 108
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->unsubscribeFromSensorManager()V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->updateNotificationWasSeen(Z)V

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :cond_75
    const-string v0, "has_device_package_been_appended_to_priority_list_key"

    .line 119
    .line 120
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 125
    .line 126
    .line 127
    move-result v5

    .line 128
    if-nez v5, :cond_9a

    .line 129
    .line 130
    const-string v5, "Adding device data provider package to app priority list."

    .line 131
    .line 132
    invoke-static {v2, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    .line 134
    .line 135
    iget-object v5, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 136
    .line 137
    invoke-virtual {v5}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 138
    .line 139
    .line 140
    move-result-object v5

    .line 141
    iget-object v6, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 142
    .line 143
    const-string v7, "android"

    .line 144
    .line 145
    invoke-virtual {v6, v7, v4, v5}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appendToPriorityList(Ljava/lang/String;ILandroid/os/UserHandle;)V

    .line 146
    .line 147
    .line 148
    invoke-static {v4}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v5

    .line 152
    invoke-virtual {v1, v0, v5}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    .line 154
    .line 155
    :cond_9a
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mUserHandle:Landroid/os/UserHandle;

    .line 156
    .line 157
    if-eqz v0, :cond_119

    .line 158
    .line 159
    invoke-virtual {v3}, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->getWasSeen()Z

    .line 160
    .line 161
    .line 162
    move-result v0

    .line 163
    if-nez v0, :cond_119

    .line 164
    .line 165
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mUserHandle:Landroid/os/UserHandle;

    .line 166
    .line 167
    iget-object v1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mNativeStepsNotificationSender:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;

    .line 168
    .line 169
    iget-object v3, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 170
    .line 171
    iget-object v5, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 172
    .line 173
    const-string v6, "native_steps_notification_title"

    .line 174
    .line 175
    invoke-virtual {v5, v6}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v6

    .line 179
    const-string v7, "native_steps_notification_content"

    .line 180
    .line 181
    invoke-virtual {v5, v7}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v7

    .line 185
    iget-object v8, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 186
    .line 187
    invoke-virtual {v8}, Ljava/util/Optional;->isEmpty()Z

    .line 188
    .line 189
    .line 190
    move-result v8

    .line 191
    if-eqz v8, :cond_d1

    .line 192
    .line 193
    invoke-virtual {v5}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getIconByDrawableName()Landroid/graphics/drawable/Icon;

    .line 194
    .line 195
    .line 196
    move-result-object v5

    .line 197
    if-nez v5, :cond_cb

    .line 198
    .line 199
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 200
    .line 201
    .line 202
    move-result-object v5

    .line 203
    goto :goto_cf

    .line 204
    :cond_cb
    invoke-static {v5}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 205
    .line 206
    .line 207
    move-result-object v5

    .line 208
    :goto_cf
    iput-object v5, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 209
    .line 210
    :cond_d1
    iget-object v5, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 211
    .line 212
    const/4 v8, 0x0

    .line 213
    invoke-virtual {v5, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    check-cast v5, Landroid/graphics/drawable/Icon;

    .line 218
    .line 219
    invoke-virtual {v3, v6, v7, v5}, Lcom/android/server/healthconnect/notifications/NotificationUtils;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 220
    .line 221
    .line 222
    move-result-object v3

    .line 223
    new-instance v5, Landroid/content/Intent;

    .line 224
    .line 225
    const-string v6, "android.health.connect.action.HEALTH_HOME_SETTINGS"

    .line 226
    .line 227
    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    const/high16 v6, 0x10000000

    .line 231
    .line 232
    invoke-virtual {v5, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 233
    .line 234
    .line 235
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 236
    .line 237
    .line 238
    move-result-wide v6

    .line 239
    :try_start_ee
    iget-object v8, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mContext:Landroid/content/Context;

    .line 240
    .line 241
    const/4 v9, 0x0

    .line 242
    const/high16 v10, 0xc000000

    .line 243
    .line 244
    invoke-static {v8, v9, v5, v10}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 245
    .line 246
    .line 247
    move-result-object v5
    :try_end_f7
    .catchall {:try_start_ee .. :try_end_f7} :catchall_114

    .line 248
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 252
    .line 253
    .line 254
    move-result-object v3

    .line 255
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 260
    .line 261
    .line 262
    move-result-object v3

    .line 263
    iget-object v5, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 264
    .line 265
    invoke-virtual {v5, v3, v0}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z

    .line 266
    .line 267
    .line 268
    move-result v0

    .line 269
    if-eqz v0, :cond_119

    .line 270
    .line 271
    iget-object v0, v1, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

    .line 272
    .line 273
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->updateNotificationWasSeen(Z)V

    .line 274
    .line 275
    .line 276
    goto :goto_119

    .line 277
    :catchall_114
    move-exception p0

    .line 278
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 279
    .line 280
    .line 281
    throw p0

    .line 282
    :cond_119
    :goto_119
    iget-boolean v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 283
    .line 284
    if-eqz v0, :cond_11e

    .line 285
    .line 286
    return-void

    .line 287
    :cond_11e
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 288
    .line 289
    const-class v1, Landroid/hardware/SensorManager;

    .line 290
    .line 291
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    check-cast v0, Landroid/hardware/SensorManager;

    .line 296
    .line 297
    if-nez v0, :cond_130

    .line 298
    .line 299
    const-string p0, "SensorManager is null"

    .line 300
    .line 301
    invoke-static {v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    return-void

    .line 305
    :cond_130
    const/16 v1, 0x13

    .line 306
    .line 307
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 308
    .line 309
    .line 310
    move-result-object v1

    .line 311
    if-nez v1, :cond_13e

    .line 312
    .line 313
    const-string p0, "No step sensor found."

    .line 314
    .line 315
    invoke-static {v2, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    .line 317
    .line 318
    return-void

    .line 319
    :cond_13e
    iget-object v3, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 320
    .line 321
    const v4, 0x3938700

    .line 322
    .line 323
    .line 324
    invoke-virtual {v0, v3, v1, v4, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;II)Z

    .line 325
    .line 326
    .line 327
    move-result v1

    .line 328
    iget-object v3, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 329
    .line 330
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->flush(Landroid/hardware/SensorEventListener;)Z

    .line 331
    .line 332
    .line 333
    if-nez v1, :cond_153

    .line 334
    .line 335
    const-string v0, "Failed to subscribe to step sensor"

    .line 336
    .line 337
    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    .line 339
    .line 340
    :cond_153
    iput-boolean v1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 341
    .line 342
    return-void
.end method

.method public unsubscribeFromSensorManager()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mContext:Landroid/content/Context;

    .line 7
    .line 8
    const-class v1, Landroid/hardware/SensorManager;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Landroid/hardware/SensorManager;

    .line 15
    .line 16
    if-nez v0, :cond_19

    .line 17
    .line 18
    const-string p0, "HealthConnectTrackerManagerImpl"

    .line 19
    .line 20
    const-string v0, "SensorManager is null"

    .line 21
    .line 22
    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    iget-object v1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mListener:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 32
    .line 33
    const/4 v1, 0x0

    .line 34
    iput-object v1, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 35
    .line 36
    iput-object v1, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 37
    .line 38
    iget-object v1, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const/4 v2, 0x0

    .line 45
    if-eqz v1, :cond_3f

    .line 46
    .line 47
    iget-object v1, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 48
    .line 49
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    .line 54
    .line 55
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 56
    .line 57
    .line 58
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    iput-object v1, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 63
    .line 64
    :cond_3f
    iput-boolean v2, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 65
    .line 66
    return-void
.end method
