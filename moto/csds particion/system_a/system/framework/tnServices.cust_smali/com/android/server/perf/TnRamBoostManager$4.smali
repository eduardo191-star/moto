.class Lcom/android/server/perf/TnRamBoostManager$4;
.super Ljava/lang/Object;
.source "TnRamBoostManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/perf/TnRamBoostManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/perf/TnRamBoostManager;


# direct methods
.method constructor <init>(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/perf/TnRamBoostManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager$4;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 350
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$4;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$msetQuota(Lcom/android/server/perf/TnRamBoostManager;)V

    .line 351
    return-void
.end method
