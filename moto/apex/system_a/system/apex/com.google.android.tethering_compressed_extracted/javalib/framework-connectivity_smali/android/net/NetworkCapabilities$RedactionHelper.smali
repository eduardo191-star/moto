.class public final Landroid/net/NetworkCapabilities$RedactionHelper;
.super Ljava/lang/Object;
.source "NetworkCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/NetworkCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RedactionHelper"
.end annotation


# static fields
.field private static final blacklist sGetApplicableRedactionsMethodCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/NetworkSpecifier;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/reflect/Method;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final blacklist sRedactLongMethodCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/NetworkSpecifier;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/reflect/Method;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 3587
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Landroid/net/NetworkCapabilities$RedactionHelper;->sGetApplicableRedactionsMethodCache:Landroid/util/LruCache;

    .line 3589
    new-instance v0, Landroid/util/LruCache;

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Landroid/net/NetworkCapabilities$RedactionHelper;->sRedactLongMethodCache:Landroid/util/LruCache;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 3591
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getApplicableRedactionsMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/NetworkSpecifier;",
            ">;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 3636
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/net/NetworkSpecifier;>;"
    sget-object v0, Landroid/net/NetworkCapabilities$RedactionHelper;->sGetApplicableRedactionsMethodCache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 3637
    .local v0, "cache":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/reflect/Method;>;"
    if-eqz v0, :cond_12

    .line 3638
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    return-object v1

    .line 3640
    :cond_12
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-string v3, "getApplicableRedactions"

    invoke-static {p0, v3, v1, v2}, Landroid/net/NetworkCapabilities$RedactionHelper;->getNetworkSpecifierMethod(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 3642
    .local v1, "method":Ljava/lang/reflect/Method;
    sget-object v2, Landroid/net/NetworkCapabilities$RedactionHelper;->sGetApplicableRedactionsMethodCache:Landroid/util/LruCache;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3643
    return-object v1
.end method

.method private static varargs blacklist getNetworkSpecifierMethod(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 9
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/NetworkSpecifier;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 3615
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/net/NetworkSpecifier;>;"
    .local p2, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p3, "parameterTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_2c

    aget-object v3, v0, v2

    .line 3616
    .local v3, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 3617
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 3618
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    invoke-static {p3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 3619
    return-object v3

    .line 3615
    .end local v3    # "method":Ljava/lang/reflect/Method;
    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 3622
    :cond_2c
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist getRedactLongMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/NetworkSpecifier;",
            ">;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 3679
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/net/NetworkSpecifier;>;"
    sget-object v0, Landroid/net/NetworkCapabilities$RedactionHelper;->sRedactLongMethodCache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 3680
    .local v0, "cache":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/reflect/Method;>;"
    if-eqz v0, :cond_12

    .line 3681
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    return-object v1

    .line 3683
    :cond_12
    const-class v1, Landroid/net/NetworkSpecifier;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const-string v3, "redact"

    invoke-static {p0, v3, v1, v2}, Landroid/net/NetworkCapabilities$RedactionHelper;->getNetworkSpecifierMethod(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 3685
    .local v1, "method":Ljava/lang/reflect/Method;
    sget-object v2, Landroid/net/NetworkCapabilities$RedactionHelper;->sRedactLongMethodCache:Landroid/util/LruCache;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3686
    return-object v1
.end method

.method public static blacklist getSpecifierApplicableRedactions(Landroid/net/NetworkSpecifier;)J
    .registers 5
    .param p0, "specifier"    # Landroid/net/NetworkSpecifier;

    .line 3652
    nop

    .line 3653
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Landroid/net/NetworkCapabilities$RedactionHelper;->getApplicableRedactionsMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 3654
    .local v0, "getApplicableRedactions":Ljava/lang/reflect/Method;
    if-nez v0, :cond_e

    .line 3655
    const-wide/16 v1, 0x0

    return-wide v1

    .line 3659
    :cond_e
    const/4 v1, 0x0

    :try_start_f
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1
    :try_end_1b
    .catch Ljava/lang/IllegalAccessException; {:try_start_f .. :try_end_1b} :catch_1c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_f .. :try_end_1b} :catch_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_1b} :catch_1c

    return-wide v1

    .line 3660
    :catch_1c
    move-exception v1

    .line 3662
    .local v1, "e":Ljava/lang/Exception;
    const/16 v2, 0x3d3

    const/16 v3, 0x10

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write(II)V

    .line 3664
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Un expected reflection error on specifier "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NetworkCapabilities"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3665
    const-wide/16 v2, -0x1

    return-wide v2
.end method

.method public static blacklist getSpecifierRedactResult(Landroid/net/NetworkSpecifier;J)Landroid/net/NetworkSpecifier;
    .registers 7
    .param p0, "specifier"    # Landroid/net/NetworkSpecifier;
    .param p1, "redactions"    # J

    .line 3696
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Landroid/net/NetworkCapabilities$RedactionHelper;->getRedactLongMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 3697
    .local v0, "redactLong":Ljava/lang/reflect/Method;
    if-nez v0, :cond_b

    .line 3698
    return-object p0

    .line 3702
    :cond_b
    :try_start_b
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkSpecifier;
    :try_end_19
    .catch Ljava/lang/IllegalAccessException; {:try_start_b .. :try_end_19} :catch_1a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_b .. :try_end_19} :catch_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_19} :catch_1a

    return-object v1

    .line 3703
    :catch_1a
    move-exception v1

    .line 3705
    .local v1, "e":Ljava/lang/Exception;
    const/16 v2, 0x3d3

    const/16 v3, 0x10

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write(II)V

    .line 3707
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Un expected reflection error on specifier "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NetworkCapabilities"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3708
    const/4 v2, 0x0

    return-object v2
.end method
