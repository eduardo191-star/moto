.class public final synthetic Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;

.field public final synthetic blacklist f$1:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

.field public final synthetic blacklist f$2:Ljava/util/ArrayList;

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Ljava/util/ArrayList;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$0:Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$1:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    iput-object p3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$2:Ljava/util/ArrayList;

    iput p4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$0:Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$1:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$2:Ljava/util/ArrayList;

    iget v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;->f$3:I

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->lambda$onTunnelHeadersReceived$1(Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Ljava/util/ArrayList;I)V

    return-void
.end method
