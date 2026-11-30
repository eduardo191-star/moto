.class Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;
.super Ljava/lang/Object;
.source "CronetBidirectionalStream.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->onResponseHeadersReceived(ILjava/lang/String;[Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 2
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 631
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 634
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmNativeStreamLock(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 635
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$misDoneLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 636
    monitor-exit v0

    return-void

    .line 638
    :cond_11
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fputmReadState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;I)V

    .line 639
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_31

    .line 642
    :try_start_18
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$fgetmResponseInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;->onResponseHeadersReceived(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_29} :catch_2a

    .line 646
    goto :goto_30

    .line 644
    :catch_2a
    move-exception v0

    .line 645
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$monNonfinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Ljava/lang/Exception;)V

    .line 647
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_30
    return-void

    .line 639
    :catchall_31
    move-exception v1

    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v1
.end method
