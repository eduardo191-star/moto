.class Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;
.super Ljava/util/ArrayList;
.source "ScrollingFramePrefetcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 129
    const-string v0, "NextGenHomeActivity"

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;->add(Ljava/lang/Object;)Z

    .line 130
    const-string v0, "NextGenMenuActivity"

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;->add(Ljava/lang/Object;)Z

    .line 131
    return-void
.end method
