.class Lcom/mediatek/search/SearchEngineManagerService$1;
.super Landroid/database/ContentObserver;
.source "SearchEngineManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/search/SearchEngineManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/search/SearchEngineManagerService;


# direct methods
.method constructor <init>(Lcom/mediatek/search/SearchEngineManagerService;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/search/SearchEngineManagerService;
    .param p2, "arg0"    # Landroid/os/Handler;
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

    .line 110
    iput-object p1, p0, Lcom/mediatek/search/SearchEngineManagerService$1;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4
    .param p1, "selfChange"    # Z

    .line 113
    iget-object v0, p0, Lcom/mediatek/search/SearchEngineManagerService$1;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v0}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$minitSearchEngines(Lcom/mediatek/search/SearchEngineManagerService;)V

    .line 114
    iget-object v0, p0, Lcom/mediatek/search/SearchEngineManagerService$1;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$1;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetmContext(Lcom/mediatek/search/SearchEngineManagerService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$mbroadcastSearchEngineChangedInternal(Lcom/mediatek/search/SearchEngineManagerService;Landroid/content/Context;)V

    .line 115
    return-void
.end method
