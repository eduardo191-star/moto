.class final Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;
.super Ljava/lang/Record;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CacheValue"
.end annotation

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
        "locations",
        "storageUuid"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Ljava/lang/String;",
                ">;"
            }
        .end subannotation,
        null
    }
    componentTypes = {
        Ljava/util/List;,
        Ljava/util/UUID;
    }
.end annotation


# instance fields
.field private final locations:Ljava/util/List;

.field private final storageUuid:Ljava/util/UUID;


# direct methods
.method private constructor <init>(Ljava/util/List;Ljava/util/UUID;)V
    .registers 3

    .line 1366
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations:Ljava/util/List;

    iput-object p2, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid:Ljava/util/UUID;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ljava/util/UUID;Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;-><init>(Ljava/util/List;Ljava/util/UUID;)V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1366
    invoke-custom {p0, p1}, call_site_21("equals", (Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;Ljava/lang/Object;)Z, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;, "locations;storageUuid", instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations:Ljava/util/List;, instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid:Ljava/util/UUID;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1366
    invoke-custom {p0}, call_site_22("hashCode", (Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;)I, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;, "locations;storageUuid", instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations:Ljava/util/List;, instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid:Ljava/util/UUID;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public locations()Ljava/util/List;
    .registers 1

    .line 1366
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations:Ljava/util/List;

    return-object p0
.end method

.method public storageUuid()Ljava/util/UUID;
    .registers 1

    .line 1366
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid:Ljava/util/UUID;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1366
    invoke-custom {p0}, call_site_23("toString", (Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;)Ljava/lang/String;, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;, "locations;storageUuid", instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->locations:Ljava/util/List;, instance-get@Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheValue;->storageUuid:Ljava/util/UUID;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
