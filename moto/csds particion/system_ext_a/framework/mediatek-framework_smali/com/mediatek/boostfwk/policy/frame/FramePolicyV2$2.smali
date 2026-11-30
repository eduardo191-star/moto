.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$2;
.super Ljava/lang/Object;
.source "FramePolicyV2.java"

# interfaces
.implements Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 248
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 251
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$monTouchEventInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;Landroid/view/MotionEvent;)V

    .line 252
    return-void
.end method
