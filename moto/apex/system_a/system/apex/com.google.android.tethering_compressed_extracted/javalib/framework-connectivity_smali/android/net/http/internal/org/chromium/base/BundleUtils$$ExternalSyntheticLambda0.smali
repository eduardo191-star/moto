.class public final synthetic Landroid/net/http/internal/org/chromium/base/BundleUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Ljava/lang/Boolean;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/lang/Boolean;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/BundleUtils$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BundleUtils$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Boolean;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->lambda$setHasSplitsForTesting$0(Ljava/lang/Boolean;)V

    return-void
.end method
