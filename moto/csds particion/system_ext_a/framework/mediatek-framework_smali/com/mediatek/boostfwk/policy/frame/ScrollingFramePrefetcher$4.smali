.class Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;
.super Ljava/lang/Object;
.source "ScrollingFramePrefetcher.java"

# interfaces
.implements Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 184
    if-eqz p1, :cond_17

    .line 185
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_18

    :pswitch_9
    goto :goto_17

    .line 191
    :pswitch_a
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmUserTouchDownWhenFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 192
    goto :goto_17

    .line 187
    :pswitch_11
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$monUserTouchDown(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    .line 188
    nop

    .line 197
    :cond_17
    :goto_17
    return-void

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_11
        :pswitch_a
        :pswitch_9
        :pswitch_a
    .end packed-switch
.end method

.method public blacklist preTouchEvent(Landroid/view/MotionEvent;)V
    .registers 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 201
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_56

    :pswitch_7
    goto :goto_55

    .line 211
    :pswitch_8
    goto :goto_55

    .line 203
    :pswitch_9
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3d

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "preUserTouchDown isFling:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmIsFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " SFP enable:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 205
    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$mdisableSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v2

    xor-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    const-string v2, "ScrollingFramePrefetcher"

    invoke-static {v2, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_3d
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmIsFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v2

    if-eqz v2, :cond_50

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$mdisableSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v2

    if-nez v2, :cond_50

    goto :goto_51

    :cond_50
    const/4 v1, 0x0

    :goto_51
    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmUserTouchDownWhenFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 208
    nop

    .line 215
    :goto_55
    return-void

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method
