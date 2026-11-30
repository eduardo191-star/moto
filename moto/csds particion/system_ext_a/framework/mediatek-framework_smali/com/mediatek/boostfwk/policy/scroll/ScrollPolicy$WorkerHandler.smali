.class Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;
.super Landroid/os/Handler;
.source "ScrollPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WorkerHandler"
.end annotation


# static fields
.field public static final blacklist MSG_RELEASE_BEGIN:I = 0x1

.field public static final blacklist MSG_RELEASE_END:I = 0x2

.field public static final blacklist MSG_RELEASE_FPS_CHECK:I = 0x3

.field public static final blacklist MSG_RELEASE_FPS_TIMEOUT:I = 0x4

.field public static final blacklist MSG_SBE_DELAY_RELEASE_FPSGO:I = 0xb

.field public static final blacklist MSG_SBE_DELAY_RELEASE_TARGET_FPS:I = 0xe

.field public static final blacklist MSG_SBE_DISABLE_FPSGO_COUNT_DOWN:I = 0xc

.field public static final blacklist MSG_SBE_DISABLE_TOUCH_BOOST:I = 0x13

.field public static final blacklist MSG_SBE_FLING_POLICY_BEGIN:I = 0x8

.field public static final blacklist MSG_SBE_FLING_POLICY_END:I = 0x9

.field public static final blacklist MSG_SBE_FLING_POLICY_FLAG_END:I = 0xa

.field public static final blacklist MSG_SBE_FLUTTER_CHECK:I = 0x12

.field public static final blacklist MSG_SBE_GAME_MODE_ON_WEBVIEW_CHECK:I = 0xf

.field public static final blacklist MSG_SBE_POLICY_BEGIN:I = 0x5

.field public static final blacklist MSG_SBE_POLICY_END:I = 0x6

.field public static final blacklist MSG_SBE_POLICY_FLAG_END:I = 0x7

.field public static final blacklist MSG_SBE_SCROLL_COMMON_POLICY_COUNT_DOWN:I = 0xd

.field public static final blacklist MSG_SBE_TOUCH_MOVE_BOOST:I = 0x10

.field public static final blacklist MSG_SBE_WEBVIEW_CHECK:I = 0x11


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    .line 313
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 314
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 318
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_b8

    goto/16 :goto_b6

    .line 382
    :pswitch_9
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mdisableTouchBoost(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    .line 383
    goto/16 :goto_b6

    .line 379
    :pswitch_10
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mupdateSpecialPageType(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;I)V

    .line 380
    goto/16 :goto_b6

    .line 376
    :pswitch_19
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mupdateSpecialPageType(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;I)V

    .line 377
    goto/16 :goto_b6

    .line 373
    :pswitch_21
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mcheckTouchMoveBoostIfNeeded(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    .line 374
    goto/16 :goto_b6

    .line 370
    :pswitch_28
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->gameModeOnWebviewCheck(I)V

    .line 371
    goto/16 :goto_b6

    .line 367
    :pswitch_31
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mdelayReleaseTargetFPSInternal(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    .line 368
    goto/16 :goto_b6

    .line 364
    :pswitch_38
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mscrollCommonPolicyCheck(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    .line 365
    goto/16 :goto_b6

    .line 360
    :pswitch_3f
    sput-boolean v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    .line 361
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fgetscrollingFingStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$menableFPSGo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V

    .line 362
    goto/16 :goto_b6

    .line 355
    :pswitch_4e
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fputwaitingForReleaseFpsgo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 356
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fgetwaitingForReleaseFpsgoStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$menableFPSGo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V

    .line 357
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fputwaitingForReleaseFpsgoStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;I)V

    .line 358
    goto :goto_b6

    .line 349
    :pswitch_65
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfgetmFlingPolicyExeCount()I

    move-result v0

    if-lez v0, :cond_b6

    .line 350
    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfputmFlingPolicyExeCount(I)V

    .line 351
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fgetscrollingFingStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$menableFPSGo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V

    goto :goto_b6

    .line 340
    :pswitch_7a
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mmtkScrollingFlingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 341
    goto :goto_b6

    .line 337
    :pswitch_80
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mmtkScrollingFlingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V

    .line 338
    goto :goto_b6

    .line 343
    :pswitch_88
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfgetmPolicyExeCount()I

    move-result v0

    if-lez v0, :cond_b6

    .line 344
    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfputmPolicyExeCount(I)V

    .line 345
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$menableFPSGo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V

    goto :goto_b6

    .line 334
    :pswitch_97
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mmtkScrollingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 335
    goto :goto_b6

    .line 331
    :pswitch_9d
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mmtkScrollingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 332
    goto :goto_b6

    .line 328
    :pswitch_a3
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mreleaseTargetFPSInternel(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 329
    goto :goto_b6

    .line 326
    :pswitch_a9
    goto :goto_b6

    .line 323
    :pswitch_aa
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mreleaseTargetFPSInternel(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 324
    goto :goto_b6

    .line 320
    :pswitch_b0
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mreleaseTargetFPSInternel(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 321
    nop

    .line 387
    :cond_b6
    :goto_b6
    return-void

    nop

    :pswitch_data_b8
    .packed-switch 0x1
        :pswitch_b0
        :pswitch_aa
        :pswitch_a9
        :pswitch_a3
        :pswitch_9d
        :pswitch_97
        :pswitch_88
        :pswitch_80
        :pswitch_7a
        :pswitch_65
        :pswitch_4e
        :pswitch_3f
        :pswitch_38
        :pswitch_31
        :pswitch_28
        :pswitch_21
        :pswitch_19
        :pswitch_10
        :pswitch_9
    .end packed-switch
.end method
