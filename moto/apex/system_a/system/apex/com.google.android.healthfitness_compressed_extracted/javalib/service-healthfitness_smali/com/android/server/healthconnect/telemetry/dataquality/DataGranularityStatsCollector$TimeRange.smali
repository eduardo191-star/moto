.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "startTime",
        "endTime"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        J,
        J
    }
.end annotation


# instance fields
.field public final endTime:J

.field public final startTime:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J

    .line 5
    .line 6
    iput-wide p3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_53("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;, "startTime;endTime", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_54("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)I, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;, "startTime;endTime", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_55("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;, "startTime;endTime", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
