.class final Landroid/view/ViewRootImpl$ViewRootHandler;
.super Landroid/os/Handler;
.source "ViewRootImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/ViewRootImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ViewRootHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/view/ViewRootImpl;


# direct methods
.method constructor blacklist <init>(Landroid/view/ViewRootImpl;)V
    .registers 2
    .param p1, "this$0"    # Landroid/view/ViewRootImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 6759
    iput-object p1, p0, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method private blacklist handleMessageImpl(Landroid/os/Message;)V
    .registers 22
    .param p1, "msg"    # Landroid/os/Message;

    .line 6856
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Landroid/os/Message;->what:I

    const-string v3, "ViewRootImpl"

    const-string v4, "Dispatching key "

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v0, :pswitch_data_47c

    :pswitch_11
    goto/16 :goto_47a

    .line 7114
    :pswitch_13
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v5}, Landroid/view/ViewRootImpl;->-$$Nest$fputmPreferredFrameRate(Landroid/view/ViewRootImpl;F)V

    .line 7115
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iput v8, v0, Landroid/view/ViewRootImpl;->mFrameRateCompatibility:I

    goto/16 :goto_47a

    .line 7108
    :pswitch_1e
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPointerIconEvent(Landroid/view/ViewRootImpl;)Landroid/view/MotionEvent;

    move-result-object v0

    if-nez v0, :cond_28

    .line 7109
    goto/16 :goto_47a

    .line 7111
    :cond_28
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPointerIconEvent(Landroid/view/ViewRootImpl;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/view/ViewRootImpl;->-$$Nest$mupdatePointerIcon(Landroid/view/ViewRootImpl;Landroid/view/MotionEvent;)Z

    .line 7112
    goto/16 :goto_47a

    .line 7077
    :pswitch_35
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmIsTouchBoosting(Landroid/view/ViewRootImpl;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmIsFrameRateBoosting(Landroid/view/ViewRootImpl;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmInsetsAnimationRunning(Landroid/view/ViewRootImpl;)Z

    move-result v0

    if-eqz v0, :cond_4e

    goto :goto_5e

    .line 7080
    :cond_4e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v9, 0xf4240

    div-long/2addr v3, v9

    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmLastUpdateTimeMillis(Landroid/view/ViewRootImpl;)J

    move-result-wide v9

    sub-long/2addr v3, v9

    .local v3, "delta":J
    goto :goto_60

    .line 7078
    .end local v3    # "delta":J
    :cond_5e
    :goto_5e
    const-wide/16 v3, 0x0

    .line 7082
    .restart local v3    # "delta":J
    :goto_60
    const-wide/16 v9, 0x2ee

    cmp-long v0, v3, v9

    if-ltz v0, :cond_a6

    .line 7083
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmFrameRateCategoryHighCount(Landroid/view/ViewRootImpl;I)V

    .line 7084
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmFrameRateCategoryHighHintCount(Landroid/view/ViewRootImpl;I)V

    .line 7085
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmFrameRateCategoryNormalCount(Landroid/view/ViewRootImpl;I)V

    .line 7086
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmFrameRateCategoryLowCount(Landroid/view/ViewRootImpl;I)V

    .line 7087
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v5}, Landroid/view/ViewRootImpl;->-$$Nest$fputmPreferredFrameRate(Landroid/view/ViewRootImpl;F)V

    .line 7088
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v8}, Landroid/view/ViewRootImpl;->-$$Nest$fputmPreferredFrameRateCategory(Landroid/view/ViewRootImpl;I)V

    .line 7089
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$mupdateFrameRateFromThreadedRendererViews(Landroid/view/ViewRootImpl;)V

    .line 7090
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPreferredFrameRate(Landroid/view/ViewRootImpl;)F

    move-result v5

    invoke-static {v0, v5}, Landroid/view/ViewRootImpl;->-$$Nest$msetPreferredFrameRate(Landroid/view/ViewRootImpl;F)V

    .line 7091
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPreferredFrameRateCategory(Landroid/view/ViewRootImpl;)I

    move-result v5

    invoke-static {v0, v5}, Landroid/view/ViewRootImpl;->-$$Nest$msetPreferredFrameRateCategory(Landroid/view/ViewRootImpl;I)V

    .line 7092
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmInvalidationIdleMessagePosted(Landroid/view/ViewRootImpl;Z)V

    goto/16 :goto_47a

    .line 7094
    :cond_a6
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v8}, Landroid/view/ViewRootImpl;->-$$Nest$fputmInvalidationIdleMessagePosted(Landroid/view/ViewRootImpl;Z)V

    .line 7095
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mHandler:Landroid/view/ViewRootImpl$ViewRootHandler;

    const/16 v5, 0x28

    sub-long/2addr v9, v3

    invoke-virtual {v0, v5, v9, v10}, Landroid/view/ViewRootImpl$ViewRootHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 7098
    goto/16 :goto_47a

    .line 7104
    .end local v3    # "delta":J
    :pswitch_b7
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmIsFrameRateBoosting(Landroid/view/ViewRootImpl;Z)V

    .line 7105
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmIsTouchBoosting(Landroid/view/ViewRootImpl;Z)V

    .line 7106
    goto/16 :goto_47a

    .line 7059
    :pswitch_c3
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget v3, v2, Landroid/os/Message;->arg1:I

    if-ne v3, v8, :cond_ca

    move v7, v8

    :cond_ca
    invoke-virtual {v0, v7}, Landroid/view/ViewRootImpl;->decorViewInterceptionChanged(Z)V

    .line 7060
    goto/16 :goto_47a

    .line 7071
    :pswitch_cf
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTag(Landroid/view/ViewRootImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Timedout waiting to unpause for sync"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7072
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v7}, Landroid/view/ViewRootImpl;->-$$Nest$fputmNumPausedForSync(Landroid/view/ViewRootImpl;I)V

    .line 7073
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->scheduleTraversals()V

    .line 7074
    goto/16 :goto_47a

    .line 7065
    :pswitch_e6
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->reportKeepClearAreasChanged()V

    .line 7066
    goto/16 :goto_47a

    .line 7062
    :pswitch_ed
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget v3, v2, Landroid/os/Message;->arg1:I

    if-ne v3, v8, :cond_f4

    move v7, v8

    :cond_f4
    invoke-virtual {v0, v7}, Landroid/view/ViewRootImpl;->keepClearRectsChanged(Z)V

    .line 7063
    goto/16 :goto_47a

    .line 6946
    :pswitch_f9
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleWindowTouchModeChanged(Landroid/view/ViewRootImpl;)V

    .line 6947
    goto/16 :goto_47a

    .line 7068
    :pswitch_100
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/view/IScrollCaptureResponseListener;

    invoke-virtual {v0, v3}, Landroid/view/ViewRootImpl;->handleScrollCaptureRequest(Landroid/view/IScrollCaptureResponseListener;)V

    .line 7069
    goto/16 :goto_47a

    .line 6922
    :pswitch_10b
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/inputmethod/ImeTracker$Token;

    .line 6923
    .local v0, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    const/16 v4, 0x1f

    invoke-interface {v3, v0, v4}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 6925
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmInsetsController(Landroid/view/ViewRootImpl;)Landroid/view/InsetsController;

    move-result-object v3

    iget v4, v2, Landroid/os/Message;->arg1:I

    iget v5, v2, Landroid/os/Message;->arg2:I

    if-ne v5, v8, :cond_125

    move v7, v8

    :cond_125
    invoke-virtual {v3, v4, v7, v0}, Landroid/view/InsetsController;->hide(IZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 6926
    goto/16 :goto_47a

    .line 6909
    .end local v0    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :pswitch_12a
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/inputmethod/ImeTracker$Token;

    .line 6910
    .restart local v0    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v4

    const/16 v5, 0x1e

    invoke-interface {v4, v0, v5}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 6912
    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v4, v4, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    if-nez v4, :cond_15b

    .line 6913
    iget v4, v2, Landroid/os/Message;->arg1:I

    .line 6915
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v2, Landroid/os/Message;->arg2:I

    if-ne v5, v8, :cond_149

    move v5, v8

    goto :goto_14a

    :cond_149
    move v5, v7

    :goto_14a
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 6914
    const-string v5, "Calling showInsets(%d,%b) on window that no longer has views."

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 6913
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6917
    :cond_15b
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget v4, v2, Landroid/os/Message;->arg1:I

    iget v5, v2, Landroid/os/Message;->arg2:I

    if-ne v5, v8, :cond_165

    move v5, v8

    goto :goto_166

    :cond_165
    move v5, v7

    :goto_166
    invoke-static {v3, v4, v5}, Landroid/view/ViewRootImpl;->-$$Nest$mclearLowProfileModeIfNeeded(Landroid/view/ViewRootImpl;IZ)V

    .line 6918
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmInsetsController(Landroid/view/ViewRootImpl;)Landroid/view/InsetsController;

    move-result-object v3

    iget v4, v2, Landroid/os/Message;->arg1:I

    iget v5, v2, Landroid/os/Message;->arg2:I

    if-ne v5, v8, :cond_176

    move v7, v8

    :cond_176
    invoke-virtual {v3, v4, v7, v0}, Landroid/view/InsetsController;->show(IZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 6919
    goto/16 :goto_47a

    .line 7056
    .end local v0    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :pswitch_17b
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->systemGestureExclusionChanged()V

    .line 7057
    goto/16 :goto_47a

    .line 6900
    :pswitch_182
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 6901
    .local v0, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Landroid/view/InsetsState;

    .line 6902
    .local v3, "insetsState":Landroid/view/InsetsState;
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v4, Landroid/view/InsetsSourceControl$Array;

    .line 6904
    .local v4, "activeControls":Landroid/view/InsetsSourceControl$Array;
    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5, v3, v4}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleInsetsControlChanged(Landroid/view/ViewRootImpl;Landroid/view/InsetsState;Landroid/view/InsetsSourceControl$Array;)V

    .line 6905
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 6906
    goto/16 :goto_47a

    .line 7052
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "insetsState":Landroid/view/InsetsState;
    .end local v4    # "activeControls":Landroid/view/InsetsSourceControl$Array;
    :pswitch_198
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_19d

    move v7, v8

    :cond_19d
    move v0, v7

    .line 7053
    .local v0, "hasCapture":Z
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3, v0}, Landroid/view/ViewRootImpl;->-$$Nest$mhandlePointerCaptureChanged(Landroid/view/ViewRootImpl;Z)V

    .line 7054
    .end local v0    # "hasCapture":Z
    goto/16 :goto_47a

    .line 7047
    :pswitch_1a5
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/IResultReceiver;

    .line 7048
    .local v0, "receiver":Lcom/android/internal/os/IResultReceiver;
    iget v3, v2, Landroid/os/Message;->arg1:I

    .line 7049
    .local v3, "deviceId":I
    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v4, v0, v3}, Landroid/view/ViewRootImpl;->handleRequestKeyboardShortcuts(Lcom/android/internal/os/IResultReceiver;I)V

    .line 7050
    .end local v0    # "receiver":Lcom/android/internal/os/IResultReceiver;
    .end local v3    # "deviceId":I
    goto/16 :goto_47a

    .line 7044
    :pswitch_1b2
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->handleDispatchWindowShown()V

    .line 7045
    goto/16 :goto_47a

    .line 6959
    :pswitch_1b9
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/InputEvent;

    .line 6960
    .local v0, "event":Landroid/view/InputEvent;
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    const/16 v4, 0x20

    invoke-virtual {v3, v0, v6, v4, v8}, Landroid/view/ViewRootImpl;->enqueueInputEvent(Landroid/view/InputEvent;Landroid/view/InputEventReceiver;IZ)V

    .line 6961
    .end local v0    # "event":Landroid/view/InputEvent;
    goto/16 :goto_47a

    .line 6929
    :pswitch_1c6
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-boolean v0, v0, Landroid/view/ViewRootImpl;->mAdded:Z

    if-eqz v0, :cond_47a

    .line 6930
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mWinFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 6931
    .local v0, "w":I
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v3, v3, Landroid/view/ViewRootImpl;->mWinFrame:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 6932
    .local v3, "h":I
    iget v4, v2, Landroid/os/Message;->arg1:I

    .line 6933
    .local v4, "l":I
    iget v5, v2, Landroid/os/Message;->arg2:I

    .line 6934
    .local v5, "t":I
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v6}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTmpFrames(Landroid/view/ViewRootImpl;)Landroid/window/ClientWindowFrames;

    move-result-object v6

    iget-object v6, v6, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    iput v4, v6, Landroid/graphics/Rect;->left:I

    .line 6935
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v6}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTmpFrames(Landroid/view/ViewRootImpl;)Landroid/window/ClientWindowFrames;

    move-result-object v6

    iget-object v6, v6, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    add-int v8, v4, v0

    iput v8, v6, Landroid/graphics/Rect;->right:I

    .line 6936
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v6}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTmpFrames(Landroid/view/ViewRootImpl;)Landroid/window/ClientWindowFrames;

    move-result-object v6

    iget-object v6, v6, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    iput v5, v6, Landroid/graphics/Rect;->top:I

    .line 6937
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v6}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTmpFrames(Landroid/view/ViewRootImpl;)Landroid/window/ClientWindowFrames;

    move-result-object v6

    iget-object v6, v6, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    add-int v8, v5, v3

    iput v8, v6, Landroid/graphics/Rect;->bottom:I

    .line 6938
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v8, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v8}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTmpFrames(Landroid/view/ViewRootImpl;)Landroid/window/ClientWindowFrames;

    move-result-object v8

    iget-object v8, v8, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    invoke-static {v6, v8, v7}, Landroid/view/ViewRootImpl;->-$$Nest$msetFrame(Landroid/view/ViewRootImpl;Landroid/graphics/Rect;Z)V

    .line 6939
    iget-object v6, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v7, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v7, v7, Landroid/view/ViewRootImpl;->mWinFrame:Landroid/graphics/Rect;

    invoke-static {v6, v7}, Landroid/view/ViewRootImpl;->-$$Nest$mmaybeHandleWindowMove(Landroid/view/ViewRootImpl;Landroid/graphics/Rect;)V

    .line 6940
    .end local v0    # "w":I
    .end local v3    # "h":I
    .end local v4    # "l":I
    .end local v5    # "t":I
    goto/16 :goto_47a

    .line 7039
    :pswitch_224
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    if-eqz v0, :cond_47a

    .line 7040
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v3, v3, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/ViewRootImpl;->invalidateWorld(Landroid/view/View;)V

    goto/16 :goto_47a

    .line 7036
    :pswitch_235
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0, v6, v6}, Landroid/view/ViewRootImpl;->setAccessibilityFocus(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 7037
    goto/16 :goto_47a

    .line 6867
    :pswitch_23c
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iput-boolean v7, v0, Landroid/view/ViewRootImpl;->mProcessInputEventsScheduled:Z

    .line 6868
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->doProcessInputEvents()V

    .line 6869
    goto/16 :goto_47a

    .line 7015
    :pswitch_247
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/Configuration;

    .line 7016
    .local v0, "config":Landroid/content/res/Configuration;
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmLastReportedMergedConfiguration(Landroid/view/ViewRootImpl;)Landroid/util/MergedConfiguration;

    move-result-object v3

    .line 7017
    invoke-virtual {v3}, Landroid/util/MergedConfiguration;->getMergedConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    .line 7016
    invoke-virtual {v0, v3}, Landroid/content/res/Configuration;->isOtherSeqNewer(Landroid/content/res/Configuration;)Z

    move-result v3

    if-eqz v3, :cond_265

    .line 7019
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmLastReportedMergedConfiguration(Landroid/view/ViewRootImpl;)Landroid/util/MergedConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/util/MergedConfiguration;->getGlobalConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 7023
    :cond_265
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingMergedConfiguration(Landroid/view/ViewRootImpl;)Landroid/util/MergedConfiguration;

    move-result-object v3

    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v4}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmLastReportedMergedConfiguration(Landroid/view/ViewRootImpl;)Landroid/util/MergedConfiguration;

    move-result-object v4

    .line 7024
    invoke-virtual {v4}, Landroid/util/MergedConfiguration;->getOverrideConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    .line 7023
    invoke-virtual {v3, v0, v4}, Landroid/util/MergedConfiguration;->setConfiguration(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V

    .line 7025
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingActivityWindowInfo(Landroid/view/ViewRootImpl;)Landroid/window/ActivityWindowInfo;

    move-result-object v3

    if-eqz v3, :cond_28f

    .line 7026
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v3}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingActivityWindowInfo(Landroid/view/ViewRootImpl;)Landroid/window/ActivityWindowInfo;

    move-result-object v3

    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v4}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmLastReportedActivityWindowInfo(Landroid/view/ViewRootImpl;)Landroid/window/ActivityWindowInfo;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/window/ActivityWindowInfo;->set(Landroid/window/ActivityWindowInfo;)V

    .line 7029
    :cond_28f
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    new-instance v4, Landroid/util/MergedConfiguration;

    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingMergedConfiguration(Landroid/view/ViewRootImpl;)Landroid/util/MergedConfiguration;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/util/MergedConfiguration;-><init>(Landroid/util/MergedConfiguration;)V

    .line 7031
    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingActivityWindowInfo(Landroid/view/ViewRootImpl;)Landroid/window/ActivityWindowInfo;

    move-result-object v5

    if-eqz v5, :cond_2b0

    .line 7032
    new-instance v6, Landroid/window/ActivityWindowInfo;

    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v5}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmPendingActivityWindowInfo(Landroid/view/ViewRootImpl;)Landroid/window/ActivityWindowInfo;

    move-result-object v5

    invoke-direct {v6, v5}, Landroid/window/ActivityWindowInfo;-><init>(Landroid/window/ActivityWindowInfo;)V

    goto :goto_2b1

    .line 7033
    :cond_2b0
    nop

    .line 7029
    :goto_2b1
    const/4 v5, -0x1

    invoke-static {v3, v4, v7, v5, v6}, Landroid/view/ViewRootImpl;->-$$Nest$mperformConfigurationChange(Landroid/view/ViewRootImpl;Landroid/util/MergedConfiguration;ZILandroid/window/ActivityWindowInfo;)V

    .line 7034
    .end local v0    # "config":Landroid/content/res/Configuration;
    goto/16 :goto_47a

    .line 7012
    :pswitch_2b7
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleDispatchSystemUiVisibilityChanged(Landroid/view/ViewRootImpl;)V

    .line 7013
    goto/16 :goto_47a

    .line 6995
    :pswitch_2be
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/view/DragEvent;

    .line 6997
    .local v3, "event":Landroid/view/DragEvent;
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mLocalDragState:Ljava/lang/Object;

    iput-object v0, v3, Landroid/view/DragEvent;->mLocalState:Ljava/lang/Object;

    .line 6998
    iget v0, v3, Landroid/view/DragEvent;->mAction:I

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2cf

    move v7, v8

    :cond_2cf
    move v4, v7

    .line 7000
    .local v4, "traceDragEvent":Z
    const-wide/16 v5, 0x8

    if-eqz v4, :cond_2f0

    .line 7001
    :try_start_2d4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "c#"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v3, Landroid/view/DragEvent;->mAction:I

    .line 7002
    invoke-static {v7}, Landroid/view/DragEvent;->actionToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7001
    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 7004
    :cond_2f0
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0, v3}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleDragEvent(Landroid/view/ViewRootImpl;Landroid/view/DragEvent;)V
    :try_end_2f5
    .catchall {:try_start_2d4 .. :try_end_2f5} :catchall_2fc

    .line 7006
    if-eqz v4, :cond_2fa

    .line 7007
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 7010
    .end local v3    # "event":Landroid/view/DragEvent;
    .end local v4    # "traceDragEvent":Z
    :cond_2fa
    goto/16 :goto_47a

    .line 7006
    .restart local v3    # "event":Landroid/view/DragEvent;
    .restart local v4    # "traceDragEvent":Z
    :catchall_2fc
    move-exception v0

    if-eqz v4, :cond_302

    .line 7007
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 7009
    :cond_302
    throw v0

    .line 6988
    .end local v3    # "event":Landroid/view/DragEvent;
    .end local v4    # "traceDragEvent":Z
    :pswitch_303
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    if-eqz v0, :cond_47a

    .line 6989
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v0, v0, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    iget-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/view/View;->onCloseSystemDialogs(Ljava/lang/String;)V

    goto/16 :goto_47a

    .line 6985
    :pswitch_316
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getImeFocusController()Landroid/view/ImeFocusController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ImeFocusController;->onScheduledCheckFocus()V

    .line 6986
    goto/16 :goto_47a

    .line 6978
    :pswitch_321
    sget-boolean v0, Landroid/view/ViewRootImpl;->LOCAL_LOGV:Z

    if-eqz v0, :cond_349

    .line 6979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " from Autofill to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v4, v4, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6981
    :cond_349
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/KeyEvent;

    .line 6982
    .local v0, "event":Landroid/view/KeyEvent;
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v3, v0, v6, v7, v8}, Landroid/view/ViewRootImpl;->enqueueInputEvent(Landroid/view/InputEvent;Landroid/view/InputEventReceiver;IZ)V

    .line 6983
    .end local v0    # "event":Landroid/view/KeyEvent;
    goto/16 :goto_47a

    .line 6963
    :pswitch_354
    sget-boolean v0, Landroid/view/ViewRootImpl;->LOCAL_LOGV:Z

    if-nez v0, :cond_35c

    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_KEY:Z

    if-eqz v0, :cond_390

    .line 6964
    :cond_35c
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTag(Landroid/view/ViewRootImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from IME to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget-object v4, v4, Landroid/view/ViewRootImpl;->mView:Landroid/view/View;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6967
    :cond_390
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/KeyEvent;

    .line 6968
    .restart local v0    # "event":Landroid/view/KeyEvent;
    invoke-virtual {v0}, Landroid/view/KeyEvent;->getFlags()I

    move-result v3

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_3a7

    .line 6972
    nop

    .line 6973
    invoke-virtual {v0}, Landroid/view/KeyEvent;->getFlags()I

    move-result v3

    and-int/lit8 v3, v3, -0x9

    .line 6972
    invoke-static {v0, v3}, Landroid/view/KeyEvent;->changeFlags(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;

    move-result-object v0

    .line 6975
    :cond_3a7
    iget-object v3, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v3, v0, v6, v8, v8}, Landroid/view/ViewRootImpl;->enqueueInputEvent(Landroid/view/InputEvent;Landroid/view/InputEventReceiver;IZ)V

    .line 6976
    .end local v0    # "event":Landroid/view/KeyEvent;
    goto/16 :goto_47a

    .line 6874
    :pswitch_3ae
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->handleGetNewSurface()V

    .line 6875
    goto/16 :goto_47a

    .line 6871
    :pswitch_3b5
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    iget v3, v2, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_3bc

    move v7, v8

    :cond_3bc
    invoke-virtual {v0, v7}, Landroid/view/ViewRootImpl;->handleAppVisibility(Z)V

    .line 6872
    goto/16 :goto_47a

    .line 6952
    :pswitch_3c1
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 6953
    .local v0, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Landroid/view/InputEvent;

    .line 6954
    .local v3, "event":Landroid/view/InputEvent;
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v4, Landroid/view/InputEventReceiver;

    .line 6955
    .local v4, "receiver":Landroid/view/InputEventReceiver;
    iget-object v5, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v5, v3, v4, v7, v8}, Landroid/view/ViewRootImpl;->enqueueInputEvent(Landroid/view/InputEvent;Landroid/view/InputEventReceiver;IZ)V

    .line 6956
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 6957
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "event":Landroid/view/InputEvent;
    .end local v4    # "receiver":Landroid/view/InputEventReceiver;
    goto/16 :goto_47a

    .line 6943
    :pswitch_3d7
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v0}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleWindowFocusChanged(Landroid/view/ViewRootImpl;)V

    .line 6944
    goto/16 :goto_47a

    .line 6878
    :pswitch_3de
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 6879
    .restart local v0    # "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Landroid/window/ClientWindowFrames;

    .line 6880
    .local v3, "frames":Landroid/window/ClientWindowFrames;
    iget v4, v2, Landroid/os/Message;->what:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_3ed

    move v11, v8

    goto :goto_3ee

    :cond_3ed
    move v11, v7

    .line 6881
    .local v11, "reportDraw":Z
    :goto_3ee
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v4, Landroid/util/MergedConfiguration;

    .line 6882
    .local v4, "mergedConfiguration":Landroid/util/MergedConfiguration;
    iget-object v5, v0, Lcom/android/internal/os/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v5, Landroid/view/InsetsState;

    .line 6883
    .local v5, "insetsState":Landroid/view/InsetsState;
    iget-object v6, v0, Lcom/android/internal/os/SomeArgs;->arg4:Ljava/lang/Object;

    check-cast v6, Landroid/window/ActivityWindowInfo;

    .line 6884
    .local v6, "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    iget v9, v0, Lcom/android/internal/os/SomeArgs;->argi1:I

    if-eqz v9, :cond_400

    move v14, v8

    goto :goto_401

    :cond_400
    move v14, v7

    .line 6885
    .local v14, "forceLayout":Z
    :goto_401
    iget v9, v0, Lcom/android/internal/os/SomeArgs;->argi2:I

    if-eqz v9, :cond_407

    move v15, v8

    goto :goto_408

    :cond_407
    move v15, v7

    .line 6886
    .local v15, "alwaysConsumeSystemBars":Z
    :goto_408
    iget v13, v0, Lcom/android/internal/os/SomeArgs;->argi3:I

    .line 6887
    .local v13, "displayId":I
    iget v12, v0, Lcom/android/internal/os/SomeArgs;->argi4:I

    .line 6888
    .local v12, "syncSeqId":I
    iget v9, v0, Lcom/android/internal/os/SomeArgs;->argi5:I

    if-eqz v9, :cond_413

    move/from16 v18, v8

    goto :goto_415

    :cond_413
    move/from16 v18, v7

    .line 6889
    .local v18, "dragResizing":Z
    :goto_415
    sget-boolean v7, Landroid/view/ViewRootImpl;->DEBUG_LAYOUT:Z

    if-eqz v7, :cond_443

    .line 6890
    iget-object v7, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-static {v7}, Landroid/view/ViewRootImpl;->-$$Nest$fgetmTag(Landroid/view/ViewRootImpl;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Handle RESIZE: message = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v2, Landroid/os/Message;->what:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ,this = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6893
    :cond_443
    iget-object v9, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    move-object v10, v3

    move v7, v12

    .end local v12    # "syncSeqId":I
    .local v7, "syncSeqId":I
    move-object v12, v4

    move v8, v13

    .end local v13    # "displayId":I
    .local v8, "displayId":I
    move-object v13, v5

    move/from16 v16, v8

    move/from16 v17, v7

    move-object/from16 v19, v6

    invoke-static/range {v9 .. v19}, Landroid/view/ViewRootImpl;->-$$Nest$mhandleResized(Landroid/view/ViewRootImpl;Landroid/window/ClientWindowFrames;ZLandroid/util/MergedConfiguration;Landroid/view/InsetsState;ZZIIZLandroid/window/ActivityWindowInfo;)V

    .line 6896
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 6897
    goto :goto_47a

    .line 6949
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "frames":Landroid/window/ClientWindowFrames;
    .end local v4    # "mergedConfiguration":Landroid/util/MergedConfiguration;
    .end local v5    # "insetsState":Landroid/view/InsetsState;
    .end local v6    # "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    .end local v7    # "syncSeqId":I
    .end local v8    # "displayId":I
    .end local v11    # "reportDraw":Z
    .end local v14    # "forceLayout":Z
    .end local v15    # "alwaysConsumeSystemBars":Z
    .end local v18    # "dragResizing":Z
    :pswitch_457
    iget-object v0, v1, Landroid/view/ViewRootImpl$ViewRootHandler;->this$0:Landroid/view/ViewRootImpl;

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->doDie()V

    .line 6950
    goto :goto_47a

    .line 6861
    :pswitch_45d
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/View$AttachInfo$InvalidateInfo;

    .line 6863
    .local v0, "info":Landroid/view/View$AttachInfo$InvalidateInfo;
    iget-object v3, v0, Landroid/view/View$AttachInfo$InvalidateInfo;->target:Landroid/view/View;

    iget v4, v0, Landroid/view/View$AttachInfo$InvalidateInfo;->left:I

    iget v5, v0, Landroid/view/View$AttachInfo$InvalidateInfo;->top:I

    iget v6, v0, Landroid/view/View$AttachInfo$InvalidateInfo;->right:I

    iget v7, v0, Landroid/view/View$AttachInfo$InvalidateInfo;->bottom:I

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/view/View;->invalidate(IIII)V

    .line 6864
    invoke-virtual {v0}, Landroid/view/View$AttachInfo$InvalidateInfo;->recycle()V

    .line 6865
    goto :goto_47a

    .line 6858
    .end local v0    # "info":Landroid/view/View$AttachInfo$InvalidateInfo;
    :pswitch_472
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 6859
    nop

    .line 7118
    :cond_47a
    :goto_47a
    return-void

    nop

    :pswitch_data_47c
    .packed-switch 0x1
        :pswitch_472
        :pswitch_45d
        :pswitch_457
        :pswitch_3de
        :pswitch_3de
        :pswitch_3d7
        :pswitch_3c1
        :pswitch_3b5
        :pswitch_3ae
        :pswitch_11
        :pswitch_354
        :pswitch_321
        :pswitch_316
        :pswitch_303
        :pswitch_2be
        :pswitch_2be
        :pswitch_2b7
        :pswitch_247
        :pswitch_23c
        :pswitch_11
        :pswitch_235
        :pswitch_224
        :pswitch_1c6
        :pswitch_1b9
        :pswitch_1b2
        :pswitch_1a5
        :pswitch_11
        :pswitch_198
        :pswitch_182
        :pswitch_17b
        :pswitch_12a
        :pswitch_10b
        :pswitch_100
        :pswitch_f9
        :pswitch_ed
        :pswitch_e6
        :pswitch_cf
        :pswitch_c3
        :pswitch_b7
        :pswitch_35
        :pswitch_1e
        :pswitch_13
    .end packed-switch
.end method


# virtual methods
.method public whitelist getMessageName(Landroid/os/Message;)Ljava/lang/String;
    .registers 3
    .param p1, "message"    # Landroid/os/Message;

    .line 6762
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_6e

    .line 6830
    :pswitch_5
    invoke-super {p0, p1}, Landroid/os/Handler;->getMessageName(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 6828
    :pswitch_a
    const-string v0, "MSG_FRAME_RATE_SETTING"

    return-object v0

    .line 6824
    :pswitch_d
    const-string v0, "MSG_REFRESH_POINTER_ICON"

    return-object v0

    .line 6822
    :pswitch_10
    const-string v0, "MSG_CHECK_INVALIDATION_IDLE"

    return-object v0

    .line 6826
    :pswitch_13
    const-string v0, "MSG_TOUCH_BOOST_TIMEOUT"

    return-object v0

    .line 6820
    :pswitch_16
    const-string v0, "MSG_KEEP_CLEAR_RECTS_CHANGED"

    return-object v0

    .line 6818
    :pswitch_19
    const-string v0, "MSG_WINDOW_TOUCH_MODE_CHANGED"

    return-object v0

    .line 6816
    :pswitch_1c
    const-string v0, "MSG_HIDE_INSETS"

    return-object v0

    .line 6814
    :pswitch_1f
    const-string v0, "MSG_SHOW_INSETS"

    return-object v0

    .line 6812
    :pswitch_22
    const-string v0, "MSG_SYSTEM_GESTURE_EXCLUSION_CHANGED"

    return-object v0

    .line 6810
    :pswitch_25
    const-string v0, "MSG_INSETS_CONTROL_CHANGED"

    return-object v0

    .line 6808
    :pswitch_28
    const-string v0, "MSG_POINTER_CAPTURE_CHANGED"

    return-object v0

    .line 6806
    :pswitch_2b
    const-string v0, "MSG_DISPATCH_WINDOW_SHOWN"

    return-object v0

    .line 6804
    :pswitch_2e
    const-string v0, "MSG_SYNTHESIZE_INPUT_EVENT"

    return-object v0

    .line 6802
    :pswitch_31
    const-string v0, "MSG_WINDOW_MOVED"

    return-object v0

    .line 6800
    :pswitch_34
    const-string v0, "MSG_CLEAR_ACCESSIBILITY_FOCUS_HOST"

    return-object v0

    .line 6798
    :pswitch_37
    const-string v0, "MSG_PROCESS_INPUT_EVENTS"

    return-object v0

    .line 6796
    :pswitch_3a
    const-string v0, "MSG_UPDATE_CONFIGURATION"

    return-object v0

    .line 6794
    :pswitch_3d
    const-string v0, "MSG_DISPATCH_SYSTEM_UI_VISIBILITY"

    return-object v0

    .line 6792
    :pswitch_40
    const-string v0, "MSG_DISPATCH_DRAG_LOCATION_EVENT"

    return-object v0

    .line 6790
    :pswitch_43
    const-string v0, "MSG_DISPATCH_DRAG_EVENT"

    return-object v0

    .line 6788
    :pswitch_46
    const-string v0, "MSG_CLOSE_SYSTEM_DIALOGS"

    return-object v0

    .line 6786
    :pswitch_49
    const-string v0, "MSG_CHECK_FOCUS"

    return-object v0

    .line 6784
    :pswitch_4c
    const-string v0, "MSG_DISPATCH_KEY_FROM_AUTOFILL"

    return-object v0

    .line 6782
    :pswitch_4f
    const-string v0, "MSG_DISPATCH_KEY_FROM_IME"

    return-object v0

    .line 6780
    :pswitch_52
    const-string v0, "MSG_DISPATCH_GET_NEW_SURFACE"

    return-object v0

    .line 6778
    :pswitch_55
    const-string v0, "MSG_DISPATCH_APP_VISIBILITY"

    return-object v0

    .line 6776
    :pswitch_58
    const-string v0, "MSG_DISPATCH_INPUT_EVENT"

    return-object v0

    .line 6774
    :pswitch_5b
    const-string v0, "MSG_WINDOW_FOCUS_CHANGED"

    return-object v0

    .line 6772
    :pswitch_5e
    const-string v0, "MSG_RESIZED_REPORT"

    return-object v0

    .line 6770
    :pswitch_61
    const-string v0, "MSG_RESIZED"

    return-object v0

    .line 6768
    :pswitch_64
    const-string v0, "MSG_DIE"

    return-object v0

    .line 6766
    :pswitch_67
    const-string v0, "MSG_INVALIDATE_RECT"

    return-object v0

    .line 6764
    :pswitch_6a
    const-string v0, "MSG_INVALIDATE"

    return-object v0

    nop

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_67
        :pswitch_64
        :pswitch_61
        :pswitch_5e
        :pswitch_5b
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_5
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_5
        :pswitch_34
        :pswitch_5
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_5
        :pswitch_5
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_5
        :pswitch_19
        :pswitch_16
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 6845
    const-wide/16 v0, 0x8

    invoke-static {v0, v1}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 6846
    invoke-virtual {p0, p1}, Landroid/view/ViewRootImpl$ViewRootHandler;->getMessageName(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 6849
    :cond_f
    :try_start_f
    invoke-direct {p0, p1}, Landroid/view/ViewRootImpl$ViewRootHandler;->handleMessageImpl(Landroid/os/Message;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_17

    .line 6851
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 6852
    nop

    .line 6853
    return-void

    .line 6851
    :catchall_17
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 6852
    throw v2
.end method

.method public whitelist sendMessageAtTime(Landroid/os/Message;J)Z
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "uptimeMillis"    # J

    .line 6835
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x1a

    if-ne v0, v1, :cond_13

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_b

    goto :goto_13

    .line 6837
    :cond_b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Attempted to call MSG_REQUEST_KEYBOARD_SHORTCUTS with null receiver:"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6840
    :cond_13
    :goto_13
    invoke-super {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result v0

    return v0
.end method
