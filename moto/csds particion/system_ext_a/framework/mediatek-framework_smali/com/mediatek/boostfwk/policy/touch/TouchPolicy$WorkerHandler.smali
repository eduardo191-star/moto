.class Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;
.super Landroid/os/Handler;
.source "TouchPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WorkerHandler"
.end annotation


# static fields
.field public static final blacklist MSG_ENABLE_SBB:I = 0x1

.field public static final blacklist MSG_RESET_SBB:I = 0x2


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;Landroid/os/Looper;)V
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

    .line 137
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    .line 138
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 139
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 143
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1c

    goto :goto_1a

    .line 148
    :pswitch_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->-$$Nest$mresetSBBInternal(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;Z)V

    .line 149
    goto :goto_1a

    .line 145
    :pswitch_13
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->-$$Nest$menableSBBInternal(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;I)V

    .line 146
    nop

    .line 153
    :goto_1a
    return-void

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_13
        :pswitch_6
    .end packed-switch
.end method
