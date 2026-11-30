.class public final Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;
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
        "idToMetadata",
        "metadataToId"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/HashMap<",
                "Ljava/lang/Long;",
                "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/HashMap<",
                "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;",
                "Ljava/lang/Long;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/HashMap;,
        Ljava/util/HashMap;
    }
.end annotation


# instance fields
.field public final idToMetadata:Ljava/util/HashMap;

.field public final metadataToId:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->idToMetadata:Ljava/util/HashMap;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->metadataToId:Ljava/util/HashMap;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_17("equals", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;, "idToMetadata;metadataToId", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->idToMetadata:Ljava/util/HashMap;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->metadataToId:Ljava/util/HashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_18("hashCode", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;)I, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;, "idToMetadata;metadataToId", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->idToMetadata:Ljava/util/HashMap;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->metadataToId:Ljava/util/HashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_19("toString", (Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;)Ljava/lang/String;, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;, "idToMetadata;metadataToId", instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->idToMetadata:Ljava/util/HashMap;, instance-get@Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->metadataToId:Ljava/util/HashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
