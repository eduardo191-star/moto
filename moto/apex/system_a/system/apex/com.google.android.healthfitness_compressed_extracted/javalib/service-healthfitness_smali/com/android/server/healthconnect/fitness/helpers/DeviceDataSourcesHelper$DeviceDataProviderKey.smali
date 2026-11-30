.class public final Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;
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
        "sourcePackageName",
        "appInfoId",
        "dataType"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        Ljava/lang/String;,
        J,
        I
    }
.end annotation


# instance fields
.field private final appInfoId:J

.field private final dataType:I

.field private final sourcePackageName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetappInfoId(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J

    .line 2
    .line 3
    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetdataType(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public constructor <init>(IJLjava/lang/String;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final appInfoId()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final dataType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I

    .line 2
    .line 3
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_23("equals", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;, "sourcePackageName;appInfoId;dataType", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_24("hashCode", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)I, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;, "sourcePackageName;appInfoId;dataType", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final sourcePackageName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_25("toString", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;, "sourcePackageName;appInfoId;dataType", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName:Ljava/lang/String;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId:J, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
