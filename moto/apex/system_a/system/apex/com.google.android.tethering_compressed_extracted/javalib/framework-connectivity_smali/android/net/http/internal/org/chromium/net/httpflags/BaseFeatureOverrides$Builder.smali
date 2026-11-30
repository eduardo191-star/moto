.class public final Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "BaseFeatureOverrides.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverridesOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverridesOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 1376
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1377
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist clearFeatureStates()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 2

    .line 1401
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->copyOnWrite()V

    .line 1402
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->-$$Nest$mgetMutableFeatureStatesMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1403
    return-object p0
.end method

.method public blacklist containsFeatureStates(Ljava/lang/String;)Z
    .registers 4
    .param p1, "key"    # Ljava/lang/String;

    .line 1396
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1397
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public blacklist getFeatureStates()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1426
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFeatureStatesCount()I
    .registers 2

    .line 1383
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getFeatureStatesMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1437
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    .line 1438
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v0

    .line 1437
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFeatureStatesOrDefault(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    .line 1454
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1455
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    .line 1456
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v1

    .line 1457
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    goto :goto_1a

    :cond_19
    move-object v2, p2

    :goto_1a
    return-object v2
.end method

.method public blacklist getFeatureStatesOrThrow(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 1470
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1471
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    .line 1472
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v1

    .line 1473
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1476
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v2

    .line 1474
    :cond_19
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2
.end method

.method public blacklist putAllFeatureStates(Ljava/util/Map;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;)",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;"
        }
    .end annotation

    .line 1503
    .local p1, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->copyOnWrite()V

    .line 1504
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->-$$Nest$mgetMutableFeatureStatesMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1505
    return-object p0
.end method

.method public blacklist putFeatureStates(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    .line 1488
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1489
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 1490
    .local v1, "valueClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->copyOnWrite()V

    .line 1491
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->-$$Nest$mgetMutableFeatureStatesMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1492
    return-object p0
.end method

.method public blacklist removeFeatureStates(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 4
    .param p1, "key"    # Ljava/lang/String;

    .line 1415
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1416
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->copyOnWrite()V

    .line 1417
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->-$$Nest$mgetMutableFeatureStatesMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1418
    return-object p0
.end method
