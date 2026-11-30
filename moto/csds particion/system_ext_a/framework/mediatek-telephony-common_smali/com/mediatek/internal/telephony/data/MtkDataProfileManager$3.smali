.class Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;
.super Ljava/lang/Thread;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->createWorkerHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1051
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 5

    .line 1054
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 1055
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler-IA;)V

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$fputmWorkerHandler(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Landroid/os/Handler;)V

    .line 1056
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 1057
    return-void
.end method
