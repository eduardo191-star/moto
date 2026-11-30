.class public final Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "packageName",
        "recordTypeId",
        "hasManufacturer",
        "hasModel",
        "hasType"
    }
    componentSignatures = {
        null,
        null,
        null,
        null,
        null
    }
    componentTypes = {
        Ljava/lang/String;,
        I,
        Z,
        Z,
        Z
    }
.end annotation


# instance fields
.field public final hasManufacturer:Z

.field public final hasModel:Z

.field public final hasType:Z

.field public final packageName:Ljava/lang/String;

.field public final recordTypeId:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IZZZ)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->packageName:Ljava/lang/String;

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->recordTypeId:I

    .line 7
    .line 8
    iput-boolean p3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasManufacturer:Z

    .line 9
    .line 10
    iput-boolean p4, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasModel:Z

    .line 11
    .line 12
    iput-boolean p5, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasType:Z

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_35("equals", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;, "packageName;recordTypeId;hasManufacturer;hasModel;hasType", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasManufacturer:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasModel:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasType:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_36("hashCode", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;)I, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;, "packageName;recordTypeId;hasManufacturer;hasModel;hasType", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasManufacturer:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasModel:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasType:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_37("toString", (Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;)Ljava/lang/String;, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;, "packageName;recordTypeId;hasManufacturer;hasModel;hasType", instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->packageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->recordTypeId:I, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasManufacturer:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasModel:Z, instance-get@Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;->hasType:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
