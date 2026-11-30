.class final Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SearchEngineManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/search/SearchEngineManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LocaleChangeReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/search/SearchEngineManagerService;


# direct methods
.method private constructor <init>(Lcom/mediatek/search/SearchEngineManagerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/search/SearchEngineManagerService;Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;-><init>(Lcom/mediatek/search/SearchEngineManagerService;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 199
    iget-object v0, p0, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v0}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$minitSearchEngines(Lcom/mediatek/search/SearchEngineManagerService;)V

    .line 200
    iget-object v0, p0, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetmContext(Lcom/mediatek/search/SearchEngineManagerService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$mbroadcastSearchEngineChangedInternal(Lcom/mediatek/search/SearchEngineManagerService;Landroid/content/Context;)V

    .line 201
    return-void
.end method
