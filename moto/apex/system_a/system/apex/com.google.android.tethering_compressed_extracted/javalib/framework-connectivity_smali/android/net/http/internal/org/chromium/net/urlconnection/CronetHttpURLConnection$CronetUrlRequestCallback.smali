.class Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;
.super Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;
.source "CronetHttpURLConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CronetUrlRequestCallback"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 529
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;-><init>()V

    return-void
.end method

.method private blacklist setResponseDataCompleted(Ljava/io/IOException;)V
    .registers 4
    .param p1, "exception"    # Ljava/io/IOException;

    .line 623
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmException(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Ljava/io/IOException;)V

    .line 624
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmInputStream(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/CronetInputStream;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 625
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmInputStream(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/CronetInputStream;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetInputStream;->setResponseDataCompleted(Ljava/io/IOException;)V

    .line 627
    :cond_16
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmOutputStream(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/CronetOutputStream;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 628
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmOutputStream(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/CronetOutputStream;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetOutputStream;->setRequestCompleted(Ljava/io/IOException;)V

    .line 630
    :cond_27
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmHasResponseHeadersOrCompleted(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Z)V

    .line 631
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmMessageLoop(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;->quit()V

    .line 632
    return-void
.end method


# virtual methods
.method public blacklist onCanceled(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    .registers 6
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;

    .line 608
    nop

    .line 609
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onCanceled"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 611
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 612
    new-instance v1, Ljava/io/IOException;

    const-string v2, "disconnect() called"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->setResponseDataCompleted(Ljava/io/IOException;)V
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_1c

    .line 613
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 614
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_1b
    return-void

    .line 608
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_1c
    move-exception v1

    if-eqz v0, :cond_27

    :try_start_1f
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    :goto_27
    throw v1
.end method

.method public blacklist onFailed(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 7
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .param p3, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 595
    nop

    .line 596
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onFailed"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 598
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    if-eqz p3, :cond_19

    .line 601
    :try_start_9
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 602
    invoke-direct {p0, p3}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->setResponseDataCompleted(Ljava/io/IOException;)V
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_17

    .line 603
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 604
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_16
    return-void

    .line 595
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_17
    move-exception v1

    goto :goto_21

    .line 599
    :cond_19
    :try_start_19
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Exception cannot be null in onFailed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;
    .end local p1    # "request":Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .end local p2    # "info":Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .end local p3    # "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    throw v1
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_17

    .line 595
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;
    .restart local p1    # "request":Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .restart local p2    # "info":Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .restart local p3    # "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    :goto_21
    if-eqz v0, :cond_2b

    :try_start_23
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    :goto_2b
    throw v1
.end method

.method public blacklist onReadCompleted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;)V
    .registers 7
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;

    .line 546
    nop

    .line 547
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onReadCompleted"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 549
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 550
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmMessageLoop(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;->quit()V
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_1b

    .line 551
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 552
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_1a
    return-void

    .line 546
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_26

    :try_start_1e
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw v1
.end method

.method public blacklist onRedirectReceived(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/lang/String;)V
    .registers 8
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .param p3, "newLocationUrl"    # Ljava/lang/String;

    .line 557
    nop

    .line 558
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onRedirectReceived"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 561
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmOnRedirectCalled(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Z)V
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_64

    .line 563
    :try_start_d
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 564
    .local v1, "newUrl":Ljava/net/URL;
    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    # getter for: Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->url:Ljava/net/URL;
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->access$000(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 565
    .local v2, "sameProtocol":Z
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    # getter for: Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->instanceFollowRedirects:Z
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->access$100(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 568
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    # setter for: Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->url:Ljava/net/URL;
    invoke-static {v3, v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->access$202(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Ljava/net/URL;)Ljava/net/URL;

    .line 570
    :cond_31
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    # getter for: Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->instanceFollowRedirects:Z
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->access$300(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Z

    move-result v3

    if-eqz v3, :cond_4a

    if-eqz v2, :cond_4a

    .line 571
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmRequest(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/UrlRequest;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/UrlRequest;->followRedirect()V
    :try_end_44
    .catch Ljava/net/MalformedURLException; {:try_start_d .. :try_end_44} :catch_4b
    .catchall {:try_start_d .. :try_end_44} :catchall_64

    .line 580
    if-eqz v0, :cond_49

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 572
    :cond_49
    return-void

    .line 576
    .end local v1    # "newUrl":Ljava/net/URL;
    .end local v2    # "sameProtocol":Z
    :cond_4a
    goto :goto_4c

    .line 574
    :catch_4b
    move-exception v1

    .line 577
    :goto_4c
    :try_start_4c
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 578
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmRequest(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/UrlRequest;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/UrlRequest;->cancel()V

    .line 579
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->setResponseDataCompleted(Ljava/io/IOException;)V
    :try_end_5e
    .catchall {:try_start_4c .. :try_end_5e} :catchall_64

    .line 580
    if-eqz v0, :cond_63

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 581
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_63
    return-void

    .line 557
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_64
    move-exception v1

    if-eqz v0, :cond_6f

    :try_start_67
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6f

    :catchall_6b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6f
    :goto_6f
    throw v1
.end method

.method public blacklist onResponseStarted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    .registers 6
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;

    .line 533
    nop

    .line 534
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onResponseStarted"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 536
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 537
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmHasResponseHeadersOrCompleted(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Z)V

    .line 539
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fgetmMessageLoop(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;)Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/MessageLoop;->quit()V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_21

    .line 540
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 541
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_20
    return-void

    .line 533
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_21
    move-exception v1

    if-eqz v0, :cond_2c

    :try_start_24
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2c
    :goto_2c
    throw v1
.end method

.method public blacklist onSucceeded(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    .registers 6
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;

    .line 585
    nop

    .line 586
    const-string v0, "CronetHttpURLConnection.CronetUrlRequestCallback#onSucceeded"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 588
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->this$0:Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-static {v1, p2}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;->-$$Nest$fputmResponseInfo(Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 589
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection$CronetUrlRequestCallback;->setResponseDataCompleted(Ljava/io/IOException;)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_16

    .line 590
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 591
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_15
    return-void

    .line 585
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_16
    move-exception v1

    if-eqz v0, :cond_21

    :try_start_19
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21
    :goto_21
    throw v1
.end method
