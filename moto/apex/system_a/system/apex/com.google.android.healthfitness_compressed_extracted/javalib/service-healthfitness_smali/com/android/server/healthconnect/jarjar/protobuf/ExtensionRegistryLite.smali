.class public final Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EMPTY_REGISTRY_LITE:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

.field public static volatile emptyRegistry:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;


# instance fields
.field public extensionsByNumber:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 7
    .line 8
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    .line 9
    .line 10
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 14
    .line 15
    return-void
.end method

.method public static getEmptyRegistry()Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 2
    .line 3
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 4
    .line 5
    if-nez v0, :cond_32

    .line 6
    .line 7
    const-class v1, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    monitor-enter v1

    .line 10
    :try_start_9
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 11
    .line 12
    if-nez v0, :cond_2e

    .line 13
    .line 14
    const-string v0, "getEmptyRegistry"

    .line 15
    .line 16
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryFactory;->EXTENSION_REGISTRY_CLASS:Ljava/lang/Class;
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_2c

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    if-nez v2, :cond_15

    .line 20
    .line 21
    goto :goto_23

    .line 22
    :cond_15
    const/4 v4, 0x0

    .line 23
    :try_start_16
    new-array v4, v4, [Ljava/lang/Class;

    .line 24
    .line 25
    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_22} :catch_23
    .catchall {:try_start_16 .. :try_end_22} :catchall_2c

    .line 34
    .line 35
    move-object v3, v0

    .line 36
    :catch_23
    :goto_23
    if-eqz v3, :cond_27

    .line 37
    .line 38
    move-object v0, v3

    .line 39
    goto :goto_29

    .line 40
    :cond_27
    :try_start_27
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 41
    .line 42
    :goto_29
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->emptyRegistry:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 43
    .line 44
    goto :goto_2e

    .line 45
    :catchall_2c
    move-exception v0

    .line 46
    goto :goto_30

    .line 47
    :cond_2e
    :goto_2e
    monitor-exit v1

    .line 48
    return-object v0

    .line 49
    :goto_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_27 .. :try_end_31} :catchall_2c

    .line 50
    throw v0

    .line 51
    :cond_32
    return-object v0
.end method
