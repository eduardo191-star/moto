.class public final synthetic Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

.field public final synthetic blacklist f$1:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;->f$1:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;->f$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;->f$1:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->$r8$lambda$V4hXPSTBO6PQoLL41roukMeLCq8(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V

    return-void
.end method
