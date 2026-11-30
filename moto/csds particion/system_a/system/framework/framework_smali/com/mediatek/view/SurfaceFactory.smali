.class public Lcom/mediatek/view/SurfaceFactory;
.super Ljava/lang/Object;
.source "SurfaceFactory.java"


# static fields
.field private static final blacklist CLASS_NAME_SURFACE_FACTORY_IMPL:Ljava/lang/String; = "com.mediatek.view.impl.SurfaceFactoryImpl"

.field private static final blacklist TAG:Ljava/lang/String; = "SurfaceFactory"

.field private static final blacklist sSurfaceFactory:Lcom/mediatek/view/SurfaceFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 12
    const-string v0, "[static] InstantiationException"

    const-string v1, "SurfaceFactory"

    const/4 v2, 0x0

    .line 14
    .local v2, "surfaceFactory":Lcom/mediatek/view/SurfaceFactory;
    :try_start_5
    const-string v3, "com.mediatek.view.impl.SurfaceFactoryImpl"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 15
    .local v3, "clazz":Ljava/lang/Class;
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/view/SurfaceFactory;
    :try_end_11
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_11} :catch_1d
    .catch Ljava/lang/InstantiationException; {:try_start_5 .. :try_end_11} :catch_18
    .catch Ljava/lang/IllegalAccessException; {:try_start_5 .. :try_end_11} :catch_13

    move-object v2, v4

    .line 22
    .end local v3    # "clazz":Ljava/lang/Class;
    :goto_12
    goto :goto_24

    .line 20
    :catch_13
    move-exception v3

    .line 21
    .local v3, "e":Ljava/lang/IllegalAccessException;
    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_24

    .line 18
    .end local v3    # "e":Ljava/lang/IllegalAccessException;
    :catch_18
    move-exception v3

    .line 19
    .local v3, "e":Ljava/lang/InstantiationException;
    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v3    # "e":Ljava/lang/InstantiationException;
    goto :goto_12

    .line 16
    :catch_1d
    move-exception v0

    .line 17
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    const-string v3, "[static] ClassNotFoundException"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/lang/ClassNotFoundException;
    goto :goto_12

    .line 23
    :goto_24
    if-eqz v2, :cond_28

    move-object v0, v2

    goto :goto_2d

    :cond_28
    new-instance v0, Lcom/mediatek/view/SurfaceFactory;

    invoke-direct {v0}, Lcom/mediatek/view/SurfaceFactory;-><init>()V

    :goto_2d
    sput-object v0, Lcom/mediatek/view/SurfaceFactory;->sSurfaceFactory:Lcom/mediatek/view/SurfaceFactory;

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[static] sSurfaceFactory = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/mediatek/view/SurfaceFactory;->sSurfaceFactory:Lcom/mediatek/view/SurfaceFactory;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .end local v2    # "surfaceFactory":Lcom/mediatek/view/SurfaceFactory;
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final blacklist getInstance()Lcom/mediatek/view/SurfaceFactory;
    .registers 1

    .line 29
    sget-object v0, Lcom/mediatek/view/SurfaceFactory;->sSurfaceFactory:Lcom/mediatek/view/SurfaceFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist getSurfaceExt()Lcom/mediatek/view/SurfaceExt;
    .registers 2

    .line 33
    new-instance v0, Lcom/mediatek/view/SurfaceExt;

    invoke-direct {v0}, Lcom/mediatek/view/SurfaceExt;-><init>()V

    return-object v0
.end method
