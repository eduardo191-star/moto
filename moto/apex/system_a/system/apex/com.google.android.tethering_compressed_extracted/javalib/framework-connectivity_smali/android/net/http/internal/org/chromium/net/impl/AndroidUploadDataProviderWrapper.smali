.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;
.super Landroid/net/http/UploadDataProvider;
.source "AndroidUploadDataProviderWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/UploadDataProvider;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    .line 21
    invoke-direct {p0}, Landroid/net/http/UploadDataProvider;-><init>()V

    .line 22
    const-string v0, "Invalid UploadDataProvider."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    .line 23
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/UploadDataProvider;->close()V

    .line 46
    return-void
.end method

.method public whitelist getLength()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/UploadDataProvider;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist read(Landroid/net/http/UploadDataSink;Ljava/nio/ByteBuffer;)V
    .registers 5
    .param p1, "uploadDataSink"    # Landroid/net/http/UploadDataSink;
    .param p2, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;-><init>(Landroid/net/http/UploadDataSink;)V

    .line 34
    .local v0, "wrapper":Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    invoke-virtual {v1, v0, p2}, Landroid/net/http/internal/org/chromium/net/UploadDataProvider;->read(Landroid/net/http/internal/org/chromium/net/UploadDataSink;Ljava/nio/ByteBuffer;)V

    .line 35
    return-void
.end method

.method public whitelist rewind(Landroid/net/http/UploadDataSink;)V
    .registers 4
    .param p1, "uploadDataSink"    # Landroid/net/http/UploadDataSink;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;-><init>(Landroid/net/http/UploadDataSink;)V

    .line 40
    .local v0, "wrapper":Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataSinkWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UploadDataProvider;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/org/chromium/net/UploadDataProvider;->rewind(Landroid/net/http/internal/org/chromium/net/UploadDataSink;)V

    .line 41
    return-void
.end method
