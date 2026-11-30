.class public abstract Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;
.super Ljava/lang/Object;
.source "FeaturesAnnotationReflector.java"


# direct methods
.method public static synthetic $r8$lambda$ikyDpmOKXiMwh9dx7ljGRQbKoS0(Ljava/lang/reflect/Field;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->safelyGetField(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static collectFields(Ljava/lang/Class;)Ljava/util/Set;
    .registers 2

    .line 29
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector$$ExternalSyntheticLambda0;-><init>()V

    .line 30
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 32
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static collectFromSubclasses(Ljava/lang/Class;Ljava/util/Set;)V
    .registers 5

    .line 21
    invoke-virtual {p0}, Ljava/lang/Class;->getClasses()[Ljava/lang/Class;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_14

    aget-object v2, p0, v1

    .line 23
    invoke-static {v2}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->traverseAndCollectFeatureStrings(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v2

    .line 22
    invoke-interface {p1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_14
    return-void
.end method

.method private static safelyGetField(Ljava/lang/reflect/Field;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 37
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    .line 39
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static traverseAndCollectFeatureStrings(Ljava/lang/Class;)Ljava/util/Set;
    .registers 2

    .line 15
    invoke-static {p0}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->collectFields(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v0

    .line 16
    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->collectFromSubclasses(Ljava/lang/Class;Ljava/util/Set;)V

    return-object v0
.end method
