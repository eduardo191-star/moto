.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestStatusListenerWrapper;
.super Ljava/lang/Object;
.source "AndroidUrlRequestStatusListenerWrapper.java"

# interfaces
.implements Landroid/net/http/UrlRequest$StatusListener;


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;)V
    .registers 2
    .param p1, "backend"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestStatusListenerWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;

    .line 20
    return-void
.end method


# virtual methods
.method public whitelist onStatus(I)V
    .registers 3
    .param p1, "i"    # I

    .line 24
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestStatusListenerWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;->onStatus(I)V

    .line 25
    return-void
.end method
