.class public Lcom/mediatek/cta/CtaManagerFactory;
.super Ljava/lang/Object;
.source "CtaManagerFactory.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "CtaManagerFactory"

.field public static blacklist sClassLoader:Ldalvik/system/PathClassLoader;

.field protected static blacklist sCtaManager:Lcom/mediatek/cta/CtaManager;

.field private static blacklist sInstance:Lcom/mediatek/cta/CtaManagerFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 53
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    .line 54
    sput-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sCtaManager:Lcom/mediatek/cta/CtaManager;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/cta/CtaManagerFactory;
    .registers 6

    .line 62
    sget-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    if-nez v0, :cond_5b

    .line 63
    const-string v0, "com.mediatek.cta.CtaManagerFactoryImpl"

    .line 64
    .local v0, "className":Ljava/lang/String;
    const-string v1, "/system_ext/framework/mediatek-cta.jar"

    .line 65
    .local v1, "classPackage":Ljava/lang/String;
    const/4 v2, 0x0

    .line 67
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_9
    new-instance v3, Ldalvik/system/PathClassLoader;

    const-class v4, Lcom/mediatek/cta/CtaManagerFactory;

    .line 68
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sClassLoader:Ldalvik/system/PathClassLoader;

    .line 69
    sget-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sClassLoader:Ldalvik/system/PathClassLoader;

    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 70
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 71
    .local v3, "constructorFunc":Ljava/lang/reflect/Constructor;
    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/cta/CtaManagerFactory;

    sput-object v4, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2e} :catch_3e
    .catchall {:try_start_9 .. :try_end_2e} :catchall_3c

    .line 75
    .end local v3    # "constructorFunc":Ljava/lang/reflect/Constructor;
    sget-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    if-nez v3, :cond_39

    .line 76
    new-instance v3, Lcom/mediatek/cta/CtaManagerFactory;

    invoke-direct {v3}, Lcom/mediatek/cta/CtaManagerFactory;-><init>()V

    :goto_37
    sput-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    .line 78
    :cond_39
    sget-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    return-object v3

    .line 75
    :catchall_3c
    move-exception v3

    goto :goto_51

    .line 72
    :catch_3e
    move-exception v3

    .line 73
    .local v3, "ex":Ljava/lang/Exception;
    :try_start_3f
    const-string v4, "CtaManagerFactory"

    const-string v5, "CtaManagerFactoryImpl not found"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_3c

    .line 75
    nop

    .end local v3    # "ex":Ljava/lang/Exception;
    sget-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    if-nez v3, :cond_39

    .line 76
    new-instance v3, Lcom/mediatek/cta/CtaManagerFactory;

    invoke-direct {v3}, Lcom/mediatek/cta/CtaManagerFactory;-><init>()V

    goto :goto_37

    .line 75
    :goto_51
    sget-object v3, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    if-nez v3, :cond_39

    .line 76
    new-instance v3, Lcom/mediatek/cta/CtaManagerFactory;

    invoke-direct {v3}, Lcom/mediatek/cta/CtaManagerFactory;-><init>()V

    goto :goto_37

    .line 81
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "classPackage":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_5b
    sget-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sInstance:Lcom/mediatek/cta/CtaManagerFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist makeCtaManager()Lcom/mediatek/cta/CtaManager;
    .registers 2

    .line 92
    sget-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sCtaManager:Lcom/mediatek/cta/CtaManager;

    if-nez v0, :cond_b

    .line 93
    new-instance v0, Lcom/mediatek/cta/CtaManager;

    invoke-direct {v0}, Lcom/mediatek/cta/CtaManager;-><init>()V

    sput-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sCtaManager:Lcom/mediatek/cta/CtaManager;

    .line 95
    :cond_b
    sget-object v0, Lcom/mediatek/cta/CtaManagerFactory;->sCtaManager:Lcom/mediatek/cta/CtaManager;

    return-object v0
.end method
