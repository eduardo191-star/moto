.class Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;
.super Ljava/lang/Object;
.source "CronetBidirectionalStream.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

.field final synthetic blacklist val$exception:Landroid/net/http/internal/org/chromium/net/CronetException;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 3
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1231
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;->val$exception:Landroid/net/http/internal/org/chromium/net/CronetException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 3

    .line 1234
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;->this$0:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;->val$exception:Landroid/net/http/internal/org/chromium/net/CronetException;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->-$$Nest$mfailWithExceptionOnExecutor(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 1235
    return-void
.end method
