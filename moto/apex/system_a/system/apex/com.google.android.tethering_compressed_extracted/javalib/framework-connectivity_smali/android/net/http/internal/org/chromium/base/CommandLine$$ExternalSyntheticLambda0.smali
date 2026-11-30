.class public final synthetic Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/base/CommandLine;

.field public final synthetic blacklist f$1:Ljava/util/Map;

.field public final synthetic blacklist f$2:Ljava/util/ArrayList;

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/CommandLine;Ljava/util/Map;Ljava/util/ArrayList;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/base/CommandLine;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iput-object p3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    iput p4, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/base/CommandLine;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    iget v3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/CommandLine;->lambda$resetForTesting$0(Landroid/net/http/internal/org/chromium/base/CommandLine;Ljava/util/Map;Ljava/util/ArrayList;I)V

    return-void
.end method
