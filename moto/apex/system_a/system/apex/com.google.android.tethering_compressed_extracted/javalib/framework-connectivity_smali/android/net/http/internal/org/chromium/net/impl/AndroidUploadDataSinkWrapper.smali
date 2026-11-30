.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;
.super Landroid/net/http/internal/org/chromium/net/UploadDataSink;
.source "AndroidUploadDataSinkWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/UploadDataSink;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/UploadDataSink;)V
    .registers 2
    .param p1, "backend"    # Landroid/net/http/UploadDataSink;

    .line 16
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/UploadDataSink;-><init>()V

    .line 17
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;->mBackend:Landroid/net/http/UploadDataSink;

    .line 18
    return-void
.end method


# virtual methods
.method public blacklist onReadError(Ljava/lang/Exception;)V
    .registers 3
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 27
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;->mBackend:Landroid/net/http/UploadDataSink;

    invoke-virtual {v0, p1}, Landroid/net/http/UploadDataSink;->onReadError(Ljava/lang/Exception;)V

    .line 28
    return-void
.end method

.method public blacklist onReadSucceeded(Z)V
    .registers 3
    .param p1, "finalChunk"    # Z

    .line 22
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;->mBackend:Landroid/net/http/UploadDataSink;

    invoke-virtual {v0, p1}, Landroid/net/http/UploadDataSink;->onReadSucceeded(Z)V

    .line 23
    return-void
.end method

.method public blacklist onRewindError(Ljava/lang/Exception;)V
    .registers 3
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 37
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;->mBackend:Landroid/net/http/UploadDataSink;

    invoke-virtual {v0, p1}, Landroid/net/http/UploadDataSink;->onRewindError(Ljava/lang/Exception;)V

    .line 38
    return-void
.end method

.method public blacklist onRewindSucceeded()V
    .registers 2

    .line 32
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;->mBackend:Landroid/net/http/UploadDataSink;

    invoke-virtual {v0}, Landroid/net/http/UploadDataSink;->onRewindSucceeded()V

    .line 33
    return-void
.end method
