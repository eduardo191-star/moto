.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$1;
.super Ljava/lang/Object;
.source "FramePolicyV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 2

    .line 214
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_9

    .line 215
    const-string v0, "msg run--"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 217
    :cond_9
    const/4 v0, 0x3

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$sfputmRunningCheckMsgStatus(I)V

    .line 218
    return-void
.end method
