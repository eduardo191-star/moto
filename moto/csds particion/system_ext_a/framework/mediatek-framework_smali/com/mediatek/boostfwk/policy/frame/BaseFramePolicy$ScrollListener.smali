.class Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;
.super Ljava/lang/Object;
.source "BaseFramePolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScrollListener"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;->this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;-><init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;)V

    return-void
.end method


# virtual methods
.method public blacklist onScroll(Z)V
    .registers 3
    .param p1, "scrolling"    # Z

    .line 82
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;->this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onScrollStateChange(Z)V

    .line 83
    return-void
.end method
