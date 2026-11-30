.class Lcom/android/server/wm/ThreeFingerPointerEventListener$1;
.super Landroid/database/ContentObserver;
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
.method constructor <init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/wm/ThreeFingerPointerEventListener;
    .param p2, "handler"    # Landroid/os/Handler;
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

    .line 93
    iput-object p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 7
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 96
    if-nez p2, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 97
    .local v0, "setting":Ljava/lang/String;
    :goto_8
    if-eqz v0, :cond_7d

    .line 98
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_7e

    :cond_11
    goto :goto_26

    :sswitch_12
    const-string v1, "tf_exclude_apps"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    goto :goto_27

    :sswitch_1c
    const-string v1, "uni_three_pointer_touch_screenshot"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x0

    goto :goto_27

    :goto_26
    const/4 v1, -0x1

    :goto_27
    packed-switch v1, :pswitch_data_88

    goto :goto_7d

    .line 104
    :pswitch_2b
    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$mgetSettingBlockedName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settingBlockedName:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v2}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetsettingBlockedName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,mChooseBlackList:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v2}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetmChooseBlackList(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ThreeFingerPointerEventListener"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7d

    .line 100
    :pswitch_5b
    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$mupdateDetectEnable(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V

    .line 101
    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSettingsObserver onChange... mScrollScreenshot = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v3}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fgetisEnableDetected(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$mlog(Lcom/android/server/wm/ThreeFingerPointerEventListener;Ljava/lang/String;)V

    .line 102
    nop

    .line 109
    :cond_7d
    :goto_7d
    return-void

    :sswitch_data_7e
    .sparse-switch
        -0x26622328 -> :sswitch_1c
        -0x186bdd9c -> :sswitch_12
    .end sparse-switch

    :pswitch_data_88
    .packed-switch 0x0
        :pswitch_5b
        :pswitch_2b
    .end packed-switch
.end method
