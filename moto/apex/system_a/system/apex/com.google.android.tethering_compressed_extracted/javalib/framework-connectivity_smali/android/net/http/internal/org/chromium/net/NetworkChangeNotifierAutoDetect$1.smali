.class Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierAutoDetect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .registers 2
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1395
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 3

    .line 1398
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmIgnoreNextBroadcast(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z

    move-result v0

    .line 1402
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    .line 1398
    if-eqz v0, :cond_f

    .line 1399
    const/4 v0, 0x0

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fputmIgnoreNextBroadcast(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Z)V

    .line 1400
    return-void

    .line 1402
    :cond_f
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mconnectionTypeChanged(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    .line 1403
    return-void
.end method
