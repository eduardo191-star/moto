.class final Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;
.super Ljava/lang/Object;
.source "CronetBidirectionalStream.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OnReadCompletedRunnable"
.end annotation


# instance fields
.field blacklist mByteBuffer:Ljava/nio/ByteBuffer;

.field blacklist mEndOfStream:Z

.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 217
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 7

    .line 227
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 228
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 229
    const/4 v1, 0x0

    .line 230
    .local v1, "maybeOnSucceeded":Z
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmNativeStreamLock(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_53

    .line 231
    :try_start_d
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$misDoneLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 232
    monitor-exit v2

    return-void

    .line 234
    :cond_17
    iget-boolean v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mEndOfStream:Z
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_50

    .line 238
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    .line 234
    if-eqz v3, :cond_30

    .line 235
    const/4 v3, 0x4

    :try_start_1e
    invoke-static {v4, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fputmReadState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;I)V

    .line 236
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmWriteState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)I

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_2d

    const/4 v3, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v3, 0x0

    :goto_2e
    move v1, v3

    .end local v1    # "maybeOnSucceeded":Z
    .local v3, "maybeOnSucceeded":Z
    goto :goto_34

    .line 238
    .end local v3    # "maybeOnSucceeded":Z
    .restart local v1    # "maybeOnSucceeded":Z
    :cond_30
    const/4 v3, 0x2

    invoke-static {v4, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fputmReadState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;I)V

    .line 240
    :goto_34
    monitor-exit v2
    :try_end_35
    .catchall {:try_start_1e .. :try_end_35} :catchall_50

    .line 241
    :try_start_35
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmResponseInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v4

    iget-boolean v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mEndOfStream:Z

    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;->onReadCompleted(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;Z)V

    .line 243
    if-eqz v1, :cond_4f

    .line 244
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$mmaybeOnSucceededOnExecutor(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_4f} :catch_53

    .line 248
    .end local v0    # "buffer":Ljava/nio/ByteBuffer;
    .end local v1    # "maybeOnSucceeded":Z
    :cond_4f
    goto :goto_59

    .line 240
    .restart local v0    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v1    # "maybeOnSucceeded":Z
    :catchall_50
    move-exception v3

    :try_start_51
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;
    :try_start_52
    throw v3
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_53} :catch_53

    .line 246
    .end local v0    # "buffer":Ljava/nio/ByteBuffer;
    .end local v1    # "maybeOnSucceeded":Z
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;
    :catch_53
    move-exception v0

    .line 247
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$monNonfinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Ljava/lang/Exception;)V

    .line 249
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_59
    return-void
.end method
