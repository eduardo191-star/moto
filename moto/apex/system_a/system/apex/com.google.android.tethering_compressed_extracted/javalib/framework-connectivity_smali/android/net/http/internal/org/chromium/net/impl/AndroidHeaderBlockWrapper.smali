.class Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;
.super Landroid/net/http/internal/org/chromium/net/UrlResponseInfo$HeaderBlock;
.source "AndroidHeaderBlockWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/HeaderBlock;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/HeaderBlock;)V
    .registers 2
    .param p1, "backend"    # Landroid/net/http/HeaderBlock;

    .line 20
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/UrlResponseInfo$HeaderBlock;-><init>()V

    .line 21
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;->mBackend:Landroid/net/http/HeaderBlock;

    .line 22
    return-void
.end method


# virtual methods
.method public blacklist getAsList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;->mBackend:Landroid/net/http/HeaderBlock;

    invoke-virtual {v0}, Landroid/net/http/HeaderBlock;->getAsList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getAsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;->mBackend:Landroid/net/http/HeaderBlock;

    invoke-virtual {v0}, Landroid/net/http/HeaderBlock;->getAsMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
