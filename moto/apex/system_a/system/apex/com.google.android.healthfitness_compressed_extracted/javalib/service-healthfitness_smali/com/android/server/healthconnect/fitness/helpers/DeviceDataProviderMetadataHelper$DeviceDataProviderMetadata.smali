.class public final Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {}
    }
    componentAnnotations = {
        {}
    }
    componentNames = {
        "sourcePackageName"
    }
    componentSignatures = {
        null
    }
    componentTypes = {
        Ljava/lang/String;
    }
.end annotation


# instance fields
.field private final sourcePackageName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->sourcePackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->sourcePackageName:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_14("equals", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;, "sourcePackageName", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->sourcePackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_15("hashCode", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;)I, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;, "sourcePackageName", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->sourcePackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_16("toString", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;)Ljava/lang/String;, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;, "sourcePackageName", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->sourcePackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
