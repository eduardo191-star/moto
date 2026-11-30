.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;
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
        "appId",
        "session"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        J,
        Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;
    }
.end annotation


# instance fields
.field public final appId:J

.field public final session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;


# direct methods
.method public constructor <init>(JLcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->appId:J

    .line 5
    .line 6
    iput-object p3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_47("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;, "appId;session", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_48("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;)I, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;, "appId;session", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_49("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;, "appId;session", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
