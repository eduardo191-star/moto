.class public final Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;
.super Ljava/lang/Record;
.source "DexMetadataHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexMetadataHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DexMetadataInfo"
.end annotation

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
        "dmPath",
        "config",
        "type"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        Lcom/android/server/art/DexMetadataPath;,
        Lcom/android/server/art/proto/DexMetadataConfig;,
        I
    }
.end annotation


# instance fields
.field private final config:Lcom/android/server/art/proto/DexMetadataConfig;

.field private final dmPath:Lcom/android/server/art/DexMetadataPath;

.field private final type:I


# direct methods
.method public constructor <init>(Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/proto/DexMetadataConfig;I)V
    .registers 4

    .line 117
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath:Lcom/android/server/art/DexMetadataPath;

    iput-object p2, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config:Lcom/android/server/art/proto/DexMetadataConfig;

    iput p3, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type:I

    return-void
.end method


# virtual methods
.method public config()Lcom/android/server/art/proto/DexMetadataConfig;
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config:Lcom/android/server/art/proto/DexMetadataConfig;

    return-object p0
.end method

.method public dmPath()Lcom/android/server/art/DexMetadataPath;
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath:Lcom/android/server/art/DexMetadataPath;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 117
    invoke-custom {p0, p1}, call_site_15("equals", (Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;Ljava/lang/Object;)Z, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;, "dmPath;config;type", instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath:Lcom/android/server/art/DexMetadataPath;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config:Lcom/android/server/art/proto/DexMetadataConfig;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 117
    invoke-custom {p0}, call_site_16("hashCode", (Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;)I, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;, "dmPath;config;type", instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath:Lcom/android/server/art/DexMetadataPath;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config:Lcom/android/server/art/proto/DexMetadataConfig;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 117
    invoke-custom {p0}, call_site_17("toString", (Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;)Ljava/lang/String;, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;, "dmPath;config;type", instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath:Lcom/android/server/art/DexMetadataPath;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config:Lcom/android/server/art/proto/DexMetadataConfig;, instance-get@Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public type()I
    .registers 1

    .line 117
    iget p0, p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type:I

    return p0
.end method
