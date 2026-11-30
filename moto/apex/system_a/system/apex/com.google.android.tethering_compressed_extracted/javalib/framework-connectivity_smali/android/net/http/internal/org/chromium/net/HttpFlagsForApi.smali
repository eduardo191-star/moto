.class final Landroid/net/http/internal/org/chromium/net/HttpFlagsForApi;
.super Ljava/lang/Object;
.source "HttpFlagsForApi.java"


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getHttpFlags(Landroid/content/Context;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 27
    nop

    .line 29
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ApiVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetManifest;->isAppOptedInForTelemetry(Landroid/content/Context;)Z

    move-result v1

    .line 27
    const/4 v2, 0x1

    invoke-static {p0, v0, v2, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->getHttpFlags(Landroid/content/Context;Ljava/lang/String;ZZ)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v0

    return-object v0
.end method
