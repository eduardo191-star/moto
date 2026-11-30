.class public final Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;


# instance fields
.field public mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final logDeviceInfoStats(Ljava/util/Set;)V
    .registers 10

    .line 1
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_2b

    .line 10
    .line 11
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;

    .line 16
    .line 17
    iget-object v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->packageName:Ljava/lang/String;

    .line 18
    .line 19
    iget v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->recordTypeId:I

    .line 20
    .line 21
    iget-boolean v5, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasManufacturer:Z

    .line 22
    .line 23
    iget-boolean v6, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasModel:Z

    .line 24
    .line 25
    iget-boolean v7, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasType:Z

    .line 26
    .line 27
    move v0, v1

    .line 28
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 29
    .line 30
    sget-object v2, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 31
    .line 32
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iget v4, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 37
    .line 38
    const/16 v2, 0x488

    .line 39
    .line 40
    invoke-virtual/range {v1 .. v7}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;IZZZ)V

    .line 41
    .line 42
    .line 43
    goto :goto_4

    .line 44
    :cond_2b
    return-void
.end method
