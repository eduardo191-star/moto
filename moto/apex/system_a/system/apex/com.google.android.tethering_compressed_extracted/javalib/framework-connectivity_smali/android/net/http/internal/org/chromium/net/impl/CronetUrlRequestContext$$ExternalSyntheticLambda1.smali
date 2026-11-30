.class public final synthetic Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

.field public final synthetic blacklist f$1:Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;->f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;->f$1:Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;->f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;->f$1:Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->lambda$onBeforeTunnelRequest$0(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;)V

    return-void
.end method
