.class public interface abstract Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
.super Ljava/lang/Object;
.source "ScrollState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/info/ScrollState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ScrollStateListener"
.end annotation


# virtual methods
.method public blacklist onFling(ZZ)V
    .registers 3
    .param p1, "fling"    # Z
    .param p2, "isAOSP"    # Z

    .line 93
    return-void
.end method

.method public abstract blacklist onScroll(Z)V
.end method

.method public blacklist onScrollWhenTouch(Z)V
    .registers 2
    .param p1, "scrolling"    # Z

    .line 96
    return-void
.end method
