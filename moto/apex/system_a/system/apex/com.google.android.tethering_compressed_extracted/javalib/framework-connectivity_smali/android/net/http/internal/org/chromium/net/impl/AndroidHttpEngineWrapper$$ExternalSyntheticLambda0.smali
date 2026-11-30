.class public final synthetic Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

.field public final synthetic blacklist f$1:Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;->f$1:Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;->f$1:Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->lambda$reportRequestFinished$1(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V

    return-void
.end method
