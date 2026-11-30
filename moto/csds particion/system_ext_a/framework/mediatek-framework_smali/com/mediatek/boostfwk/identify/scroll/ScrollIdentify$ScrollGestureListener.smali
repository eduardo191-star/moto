.class Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ScrollIdentify.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ScrollGestureListener"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onDown(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 305
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 11
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .line 351
    const/4 v0, 0x0

    if-eqz p1, :cond_e0

    if-nez p2, :cond_7

    goto/16 :goto_e0

    .line 354
    :cond_7
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    const/16 v2, 0x40

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 355
    return v0

    .line 358
    :cond_16
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 359
    .local v0, "distanceX":F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 360
    .local v1, "distanceY":F
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    const-string v3, "ScrollIdentify"

    if-eqz v2, :cond_88

    .line 361
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onFling --> distanceX: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Math.abs(velocityX):"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 362
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " distanceY: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Math.abs(velocityY): "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 364
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " minimumFlingVelocity:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v4

    .line 365
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getMinimumFlingVelocity()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 361
    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    :cond_88
    const-string v2, "on fling"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$minitMinValuesIfNeeded(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V

    .line 372
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getMinimumFlingVelocity()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_bc

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    cmpl-float v2, v2, v1

    if-lez v2, :cond_bc

    .line 374
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->setHorizontal()V

    .line 375
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const-string v4, "onFling Boost: HORIZONTAL"

    const/4 v5, 0x3

    invoke-static {v2, v5, v3, v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$msbeHint(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;IFLjava/lang/String;)V

    goto :goto_de

    .line 377
    :cond_bc
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getMinimumFlingVelocity()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_de

    .line 378
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->setVertical()V

    .line 379
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const-string v4, "onFling Boost: VERTICAL"

    const/4 v5, 0x2

    invoke-static {v2, v5, v3, v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$msbeHint(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;IFLjava/lang/String;)V

    .line 382
    :cond_de
    :goto_de
    const/4 v2, 0x1

    return v2

    .line 352
    .end local v0    # "distanceX":F
    .end local v1    # "distanceY":F
    :cond_e0
    :goto_e0
    return v0
.end method

.method public whitelist onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 12
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .line 311
    const/4 v0, 0x0

    if-eqz p1, :cond_e3

    if-nez p2, :cond_7

    goto/16 :goto_e3

    .line 315
    :cond_7
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    if-nez v1, :cond_18

    .line 316
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fputmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Lcom/mediatek/boostfwk/info/ActivityInfo;)V

    .line 318
    :cond_18
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    iget v1, v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    const-string v2, "ScrollIdentify"

    if-gtz v1, :cond_52

    .line 320
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    iput v3, v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    .line 321
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_52

    .line 322
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMoveDistanceThreshold = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    iget v3, v3, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    :cond_52
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 327
    .local v1, "eventDistancX":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 328
    .local v3, "eventDistancY":F
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    iget v4, v4, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    cmpl-float v4, v1, v4

    const/4 v5, 0x1

    if-gtz v4, :cond_7d

    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    iget v4, v4, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    cmpl-float v4, v3, v4

    if-lez v4, :cond_e2

    .line 330
    :cond_7d
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$mcheckSpecialPageType(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V

    .line 331
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v4

    if-eqz v4, :cond_a2

    .line 332
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mIsSpecialPageDesign = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$sfgetmIsSpecialPageDesign()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    :cond_a2
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v4

    const/16 v6, 0x40

    invoke-virtual {v4, v6}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v4

    if-eqz v4, :cond_b1

    .line 336
    return v0

    .line 338
    :cond_b1
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v4

    if-eqz v4, :cond_d6

    .line 339
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onScroll - "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 340
    cmpl-float v6, v1, v3

    if-lez v6, :cond_c9

    const-string v6, "horizontal"

    goto :goto_cb

    :cond_c9
    const-string v6, "vertical"

    :goto_cb
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 339
    invoke-static {v2, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    :cond_d6
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-static {v2, v5}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fputmHaveMoveEvent(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Z)V

    .line 343
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;->this$0:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    const-string v4, "Boost when move"

    invoke-static {v2, v0, v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$msbeHint(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;ILjava/lang/String;)V

    .line 345
    :cond_e2
    return v5

    .line 312
    .end local v1    # "eventDistancX":F
    .end local v3    # "eventDistancY":F
    :cond_e3
    :goto_e3
    return v0
.end method
