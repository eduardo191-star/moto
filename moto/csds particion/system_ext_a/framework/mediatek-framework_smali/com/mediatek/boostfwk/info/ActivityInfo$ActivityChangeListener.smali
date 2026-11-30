.class public interface abstract Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;
.super Ljava/lang/Object;
.source "ActivityInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/info/ActivityInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ActivityChangeListener"
.end annotation


# virtual methods
.method public blacklist onActivityPaused(Landroid/content/Context;)V
    .registers 2
    .param p1, "c"    # Landroid/content/Context;

    .line 301
    return-void
.end method

.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 2
    .param p1, "c"    # Landroid/content/Context;

    .line 298
    return-void
.end method

.method public abstract blacklist onChange(Landroid/content/Context;)V
.end method
