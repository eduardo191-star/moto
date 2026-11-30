.class public Lcom/mediatek/res/ResOptExtFactory;
.super Ljava/lang/Object;
.source "ResOptExtFactory.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "ResOptExtFactory"

.field private static blacklist sInstance:Lcom/mediatek/res/ResOptExtFactory;

.field protected static blacklist sResOptExt:Lcom/mediatek/res/ResOptExt;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 50
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    .line 51
    sput-object v0, Lcom/mediatek/res/ResOptExtFactory;->sResOptExt:Lcom/mediatek/res/ResOptExt;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/res/ResOptExtFactory;
    .registers 5

    .line 57
    sget-object v0, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    if-nez v0, :cond_4b

    .line 58
    const-string v0, "com.mediatek.res.ResOptExtFactoryImpl"

    .line 59
    .local v0, "className":Ljava/lang/String;
    const/4 v1, 0x0

    .line 61
    .local v1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_9
    invoke-static {v0, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    move-object v1, v2

    .line 62
    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 63
    .local v2, "constructorFunc":Ljava/lang/reflect/Constructor;
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/res/ResOptExtFactory;

    sput-object v3, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1e} :catch_2e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_2c

    .line 67
    .end local v2    # "constructorFunc":Ljava/lang/reflect/Constructor;
    sget-object v2, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    if-nez v2, :cond_29

    .line 68
    new-instance v2, Lcom/mediatek/res/ResOptExtFactory;

    invoke-direct {v2}, Lcom/mediatek/res/ResOptExtFactory;-><init>()V

    :goto_27
    sput-object v2, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    .line 70
    :cond_29
    sget-object v2, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    return-object v2

    .line 67
    :catchall_2c
    move-exception v2

    goto :goto_41

    .line 64
    :catch_2e
    move-exception v2

    .line 65
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_2f
    const-string v3, "ResOptExtFactory"

    const-string v4, "ResOptExtFactoryImpl not found"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_2c

    .line 67
    nop

    .end local v2    # "ex":Ljava/lang/Exception;
    sget-object v2, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    if-nez v2, :cond_29

    .line 68
    new-instance v2, Lcom/mediatek/res/ResOptExtFactory;

    invoke-direct {v2}, Lcom/mediatek/res/ResOptExtFactory;-><init>()V

    goto :goto_27

    .line 67
    :goto_41
    sget-object v2, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    if-nez v2, :cond_29

    .line 68
    new-instance v2, Lcom/mediatek/res/ResOptExtFactory;

    invoke-direct {v2}, Lcom/mediatek/res/ResOptExtFactory;-><init>()V

    goto :goto_27

    .line 73
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_4b
    sget-object v0, Lcom/mediatek/res/ResOptExtFactory;->sInstance:Lcom/mediatek/res/ResOptExtFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist makeResOptExt()Lcom/mediatek/res/ResOptExt;
    .registers 2

    .line 83
    sget-object v0, Lcom/mediatek/res/ResOptExtFactory;->sResOptExt:Lcom/mediatek/res/ResOptExt;

    if-nez v0, :cond_b

    .line 84
    new-instance v0, Lcom/mediatek/res/ResOptExt;

    invoke-direct {v0}, Lcom/mediatek/res/ResOptExt;-><init>()V

    sput-object v0, Lcom/mediatek/res/ResOptExtFactory;->sResOptExt:Lcom/mediatek/res/ResOptExt;

    .line 86
    :cond_b
    sget-object v0, Lcom/mediatek/res/ResOptExtFactory;->sResOptExt:Lcom/mediatek/res/ResOptExt;

    return-object v0
.end method
