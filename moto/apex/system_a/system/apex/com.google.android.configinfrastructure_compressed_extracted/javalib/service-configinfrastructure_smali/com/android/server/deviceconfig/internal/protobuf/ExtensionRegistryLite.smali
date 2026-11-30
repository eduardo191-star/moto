.class public Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;
.super Ljava/lang/Object;
.source "ExtensionRegistryLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite$ObjectIntPair;
    }
.end annotation


# static fields
.field static final EMPTY_REGISTRY_LITE:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

.field private static doFullRuntimeInheritanceCheck:Z = true

.field private static volatile emptyRegistry:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;


# instance fields
.field private final extensionsByNumber:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 172
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;-><init>(Z)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    return-void
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    return-void
.end method

.method public static getEmptyRegistry()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;
    .registers 2

    .line 103
    sget-boolean v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->doFullRuntimeInheritanceCheck:Z

    if-nez v0, :cond_7

    .line 104
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    return-object v0

    .line 106
    :cond_7
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    if-nez v0, :cond_1f

    .line 108
    const-class v1, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    monitor-enter v1

    .line 109
    :try_start_e
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    if-nez v0, :cond_1b

    .line 111
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryFactory;->createEmpty()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    goto :goto_1b

    :catchall_19
    move-exception v0

    goto :goto_1d

    .line 113
    :cond_1b
    :goto_1b
    monitor-exit v1

    return-object v0

    :goto_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_19

    throw v0

    :cond_1f
    return-object v0
.end method


# virtual methods
.method public findLiteExtensionByNumber(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;I)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 4

    .line 132
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite$ObjectIntPair;

    invoke-direct {v0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite$ObjectIntPair;-><init>(Ljava/lang/Object;I)V

    .line 133
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
