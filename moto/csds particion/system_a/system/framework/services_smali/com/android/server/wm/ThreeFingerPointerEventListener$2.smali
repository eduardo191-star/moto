.class Lcom/android/server/wm/ThreeFingerPointerEventListener$2;
.super Landroid/os/Handler;
.source "ThreeFingerPointerEventListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/ThreeFingerPointerEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;


# direct methods
.method constructor <init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/wm/ThreeFingerPointerEventListener;
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 128
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const-string v2, "ThreeFingerPointerEventListener"

    packed-switch v0, :pswitch_data_5a

    goto :goto_59

    .line 130
    :pswitch_9
    const-string v0, "HANDLER_IS_THREE_TIME_OUT"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fputmHasDetected(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V

    .line 132
    goto :goto_59

    .line 134
    :pswitch_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HANDLER_TAKE_SCREENSHOT mCurrentFocusWindowName\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v3}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetmCurrentFocusWindowName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mBlackList\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v3}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetmBlackList(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " mChooseBlackList\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v3}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetmChooseBlackList(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fputmHasDetected(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V

    .line 139
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetmCallbacks(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;->onThreeFingerDetected()V

    .line 140
    nop

    .line 144
    :goto_59
    return-void

    :pswitch_data_5a
    .packed-switch 0x65
        :pswitch_14
        :pswitch_9
    .end packed-switch
.end method
