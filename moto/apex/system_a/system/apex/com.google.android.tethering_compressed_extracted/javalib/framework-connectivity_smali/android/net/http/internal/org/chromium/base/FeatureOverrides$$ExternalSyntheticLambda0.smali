.class public final synthetic Landroid/net/http/internal/org/chromium/base/FeatureOverrides$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->lambda$overwriteTestValues$0(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    return-void
.end method
