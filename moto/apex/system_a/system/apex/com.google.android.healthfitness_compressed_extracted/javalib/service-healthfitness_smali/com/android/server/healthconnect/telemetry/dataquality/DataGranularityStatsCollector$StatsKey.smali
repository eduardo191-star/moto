.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;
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
        "isActive"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        J,
        Z
    }
.end annotation


# instance fields
.field public final appId:J

.field public final isActive:Z


# direct methods
.method public constructor <init>(JZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->appId:J

    .line 5
    .line 6
    iput-boolean p3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->isActive:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_50("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;, "appId;isActive", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->isActive:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_51("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;)I, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;, "appId;isActive", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->isActive:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_52("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;, "appId;isActive", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->appId:J, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->isActive:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
