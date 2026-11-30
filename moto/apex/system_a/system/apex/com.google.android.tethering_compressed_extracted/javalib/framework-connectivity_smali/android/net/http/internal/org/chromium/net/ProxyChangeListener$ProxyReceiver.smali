.class Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ProxyChangeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProxyReceiver"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;


# direct methods
.method public static synthetic blacklist $r8$lambda$Y0kbeFSDDWNFJbA0Q_FZVJ0m0Hw(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;->this$0:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;)V

    return-void
.end method

.method private synthetic blacklist lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 168
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;->this$0:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->-$$Nest$smextractNewProxy(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->-$$Nest$mproxySettingsChanged(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;)V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 164
    const-string v0, "ProxyChangeListener.ProxyReceiver#onReceive"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 165
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    const-string v1, "Net.ProxyChangeListener.ReflectedCall"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordBooleanHistogram(Ljava/lang/String;Z)V

    .line 167
    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 168
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;->this$0:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;Landroid/content/Intent;)V

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Ljava/lang/Runnable;)V
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_28

    .line 170
    :cond_22
    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 171
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_27
    return-void

    .line 164
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_28
    move-exception v1

    if-eqz v0, :cond_33

    :try_start_2b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_33
    :goto_33
    throw v1
.end method
