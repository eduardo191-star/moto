.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;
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
        "recordIdentifier",
        "granularity"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        Ljava/lang/String;,
        I,
        J
    }
.end annotation


# instance fields
.field public final granularity:J

.field public final packageName:Ljava/lang/String;

.field public final recordIdentifier:I


# direct methods
.method public constructor <init>(IJLjava/lang/String;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;

    .line 5
    .line 6
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I

    .line 7
    .line 8
    iput-wide p2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_44("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;, "packageName;recordIdentifier;granularity", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_45("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;)I, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;, "packageName;recordIdentifier;granularity", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_46("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;, "packageName;recordIdentifier;granularity", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
