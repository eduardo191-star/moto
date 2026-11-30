.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/content/AttributionSource;

.field public synthetic f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$5:Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;


# virtual methods
.method public final execute()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$2:I

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$3:Landroid/content/AttributionSource;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$5:Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;

    .line 12
    .line 13
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    if-eqz v5, :cond_9d

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 26
    .line 27
    .line 28
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 29
    .line 30
    invoke-interface {v1, v2}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    const/4 v5, 0x2

    .line 35
    invoke-virtual {v0, v2, v5, v1, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 36
    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-static {v2}, Ljava/util/stream/Stream;->of(Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 48
    .line 49
    invoke-virtual {v6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    invoke-virtual {v6}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    invoke-interface {v6}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    new-instance v7, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;

    .line 62
    .line 63
    invoke-direct {v7, v1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 64
    .line 65
    .line 66
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    check-cast v6, Ljava/util/Set;

    .line 79
    .line 80
    invoke-interface {v6}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    invoke-static {v6, v2}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    invoke-interface {v2, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    check-cast v2, Ljava/util/Set;

    .line 97
    .line 98
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;

    .line 103
    .line 104
    invoke-direct {v6, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v0, v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 108
    .line 109
    iput-object v3, v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$1:Landroid/content/AttributionSource;

    .line 110
    .line 111
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 112
    .line 113
    .line 114
    invoke-interface {v2, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    check-cast v0, Ljava/util/Set;

    .line 127
    .line 128
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda110;

    .line 133
    .line 134
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 135
    .line 136
    .line 137
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    new-instance v2, Landroid/health/connect/aidl/DeviceDataSourceCapabilities;

    .line 146
    .line 147
    invoke-direct {v2}, Landroid/health/connect/aidl/DeviceDataSourceCapabilities;-><init>()V

    .line 148
    .line 149
    .line 150
    iput-object v0, v2, Landroid/health/connect/aidl/DeviceDataSourceCapabilities;->recordTypeIds:[I

    .line 151
    .line 152
    invoke-interface {p0, v2}, Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;->onResult(Landroid/health/connect/aidl/DeviceDataSourceCapabilities;)V

    .line 153
    .line 154
    .line 155
    iput v1, v4, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 156
    .line 157
    return-void

    .line 158
    :cond_9d
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 159
    .line 160
    const-string v0, "getDeviceDataSourceCapabilities is not supported"

    .line 161
    .line 162
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    throw p0
.end method
