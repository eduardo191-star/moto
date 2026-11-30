.class public final Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "packageName",
        "recordTypeId",
        "recordingMethod"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        Ljava/lang/String;,
        I,
        I
    }
.end annotation


# instance fields
.field public final packageName:Ljava/lang/String;

.field public final recordTypeId:I

.field public final recordingMethod:I


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->packageName:Ljava/lang/String;

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordTypeId:I

    .line 7
    .line 8
    iput p3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordingMethod:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_38("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;, "packageName;recordTypeId;recordingMethod", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordingMethod:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_39("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;)I, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;, "packageName;recordTypeId;recordingMethod", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordingMethod:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_40("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;, "packageName;recordTypeId;recordingMethod", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordingMethod:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
