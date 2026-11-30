.class public interface abstract Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
.super Ljava/lang/Object;
.source "ScrollIdentify.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TouchEventListener"
.end annotation


# virtual methods
.method public abstract blacklist onTouchEvent(Landroid/view/MotionEvent;)V
.end method

.method public blacklist preTouchEvent(Landroid/view/MotionEvent;)V
    .registers 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 745
    return-void
.end method
