.class final Landroid/net/http/internal/org/chromium/net/ProxyBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ProxyBroadcastReceiver.java"


# instance fields
.field private final blacklist mListener:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;)V
    .registers 2
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    .line 22
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 23
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/ProxyBroadcastReceiver;->mListener:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    .line 24
    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 29
    const-string v0, "ProxyBroadcastReceiver#onReceive"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 30
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 31
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyBroadcastReceiver;->mListener:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    invoke-virtual {v1, p2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->updateProxyConfigFromConnectivityManager(Landroid/content/Intent;)V
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_1d

    .line 33
    :cond_17
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 34
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_1c
    return-void

    .line 29
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_1d
    move-exception v1

    if-eqz v0, :cond_28

    :try_start_20
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    goto :goto_28

    :catchall_24
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_28
    :goto_28
    throw v1
.end method
