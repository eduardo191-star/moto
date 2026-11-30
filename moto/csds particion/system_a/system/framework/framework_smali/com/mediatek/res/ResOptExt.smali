.class public Lcom/mediatek/res/ResOptExt;
.super Ljava/lang/Object;
.source "ResOptExt.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist getCachedDrawable(Landroid/content/res/Resources;JI)Landroid/graphics/drawable/Drawable;
    .registers 6
    .param p1, "wrapper"    # Landroid/content/res/Resources;
    .param p2, "key"    # J
    .param p4, "origId"    # I

    .line 48
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist preloadRes(Landroid/content/Context;Landroid/content/res/Resources;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "res"    # Landroid/content/res/Resources;

    .line 45
    return-void
.end method

.method public blacklist putCacheList(JLandroid/graphics/drawable/Drawable;ILandroid/content/Context;)V
    .registers 6
    .param p1, "key"    # J
    .param p3, "dr"    # Landroid/graphics/drawable/Drawable;
    .param p4, "origResId"    # I
    .param p5, "context"    # Landroid/content/Context;

    .line 52
    return-void
.end method
