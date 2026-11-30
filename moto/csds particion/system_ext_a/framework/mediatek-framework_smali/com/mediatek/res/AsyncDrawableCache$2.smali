.class Lcom/mediatek/res/AsyncDrawableCache$2;
.super Ljava/util/TimerTask;
.source "AsyncDrawableCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/res/AsyncDrawableCache;->clearCacheAfterPreload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/res/AsyncDrawableCache;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/res/AsyncDrawableCache;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/res/AsyncDrawableCache;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 298
    iput-object p1, p0, Lcom/mediatek/res/AsyncDrawableCache$2;->this$0:Lcom/mediatek/res/AsyncDrawableCache;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 2

    .line 301
    iget-object v0, p0, Lcom/mediatek/res/AsyncDrawableCache$2;->this$0:Lcom/mediatek/res/AsyncDrawableCache;

    invoke-static {v0}, Lcom/mediatek/res/AsyncDrawableCache;->-$$Nest$mclearCache(Lcom/mediatek/res/AsyncDrawableCache;)V

    .line 302
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mediatek/res/AsyncDrawableCache;->-$$Nest$sfputisPreloaded(Z)V

    .line 303
    return-void
.end method
