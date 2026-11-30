.class public final Landroid/net/http/internal/org/chromium/net/ChromiumNetworkAdapter;
.super Ljava/lang/Object;
.source "ChromiumNetworkAdapter.java"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist openConnection(Ljava/net/URL;Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;)Ljava/net/URLConnection;
    .registers 3
    .param p0, "url"    # Ljava/net/URL;
    .param p1, "trafficAnnotation"    # Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist openConnection(Ljava/net/URL;Ljava/net/Proxy;Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;)Ljava/net/URLConnection;
    .registers 4
    .param p0, "url"    # Ljava/net/URL;
    .param p1, "proxy"    # Ljava/net/Proxy;
    .param p2, "trafficAnnotation"    # Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist openStream(Ljava/net/URL;Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;)Ljava/io/InputStream;
    .registers 3
    .param p0, "url"    # Ljava/net/URL;
    .param p1, "trafficAnnotation"    # Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
