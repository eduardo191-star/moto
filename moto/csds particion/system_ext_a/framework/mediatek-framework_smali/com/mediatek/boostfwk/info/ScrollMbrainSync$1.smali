.class Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;
.super Landroid/os/Handler;
.source "ScrollMbrainSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->startHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/info/ScrollMbrainSync;
    .param p2, "arg0"    # Landroid/os/Looper;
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

    .line 332
    iput-object p1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;->this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 335
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1e

    goto :goto_1d

    .line 337
    :pswitch_6
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_11

    .line 338
    const-string v0, "ScrollMbrainSync"

    const-string v1, "still MSG_SEND_INFO ,less than THRESHOLD"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :cond_11
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;->this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;->this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->-$$Nest$fgetmBrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->-$$Nest$mnotifyMBrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Lvendor/mediatek/hardware/mbrain/IMBrain;)V

    .line 341
    nop

    .line 345
    :goto_1d
    return-void

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_6
    .end packed-switch
.end method
