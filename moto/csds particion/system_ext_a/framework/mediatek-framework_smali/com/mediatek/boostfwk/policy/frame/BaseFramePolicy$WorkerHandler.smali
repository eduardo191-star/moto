.class public Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;
.super Landroid/os/Handler;
.source "BaseFramePolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "WorkerHandler"
.end annotation


# static fields
.field public static final blacklist MSG_INIT_CORE_SERVICE:I = -0x3e8


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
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

    .line 161
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    .line 162
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 163
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 167
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, -0x3e8

    if-ne v0, v1, :cond_c

    .line 168
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initCoreServiceInternal()V

    goto :goto_11

    .line 170
    :cond_c
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->handleMessageInternal(Landroid/os/Message;)V

    .line 172
    :goto_11
    return-void
.end method
