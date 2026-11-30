.class Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;
.super Ljava/lang/Object;
.source "ScrollPolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 3
    .param p1, "c"    # Landroid/content/Context;

    .line 213
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mresetScrollPolicyStatus(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Landroid/content/Context;)V

    .line 214
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 3
    .param p1, "c"    # Landroid/content/Context;

    .line 208
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$mresetScrollPolicyStatus(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Landroid/content/Context;)V

    .line 209
    return-void
.end method
