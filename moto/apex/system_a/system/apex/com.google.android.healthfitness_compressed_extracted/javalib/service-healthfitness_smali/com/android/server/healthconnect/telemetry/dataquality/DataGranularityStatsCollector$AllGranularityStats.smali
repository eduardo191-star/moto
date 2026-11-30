.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;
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
        "activeStats",
        "passiveStats"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/List;,
        Ljava/util/List;
    }
.end annotation


# instance fields
.field public final activeStats:Ljava/util/List;

.field public final passiveStats:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->activeStats:Ljava/util/List;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->passiveStats:Ljava/util/List;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_41("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;, "activeStats;passiveStats", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->activeStats:Ljava/util/List;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->passiveStats:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_42("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;)I, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;, "activeStats;passiveStats", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->activeStats:Ljava/util/List;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->passiveStats:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_43("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;, "activeStats;passiveStats", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->activeStats:Ljava/util/List;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->passiveStats:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
