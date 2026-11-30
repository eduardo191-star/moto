.class Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;
.super Ljava/lang/Object;
.source "CronetUrlRequest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->onResponseStarted(ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V
    .registers 2
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 676
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 679
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->checkCallingThread()V

    .line 680
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$fgetmUrlRequestAdapterLock(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 681
    :try_start_c
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$misDoneLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 682
    monitor-exit v0

    return-void

    .line 684
    :cond_16
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$fputmWaitingOnRead(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Z)V

    .line 685
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_c .. :try_end_1d} :catchall_36

    .line 688
    :try_start_1d
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$fgetmCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$fgetmResponseInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;->onResponseStarted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_2e} :catch_2f

    .line 691
    goto :goto_35

    .line 689
    :catch_2f
    move-exception v0

    .line 690
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->-$$Nest$monNonfinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Ljava/lang/Exception;)V

    .line 692
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_35
    return-void

    .line 685
    :catchall_36
    move-exception v1

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v1
.end method
