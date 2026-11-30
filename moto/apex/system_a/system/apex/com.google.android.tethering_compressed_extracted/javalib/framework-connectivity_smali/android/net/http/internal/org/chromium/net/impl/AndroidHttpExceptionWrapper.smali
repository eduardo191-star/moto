.class Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpExceptionWrapper;
.super Landroid/net/http/internal/org/chromium/net/CronetException;
.source "AndroidHttpExceptionWrapper.java"


# direct methods
.method constructor blacklist <init>(Landroid/net/http/HttpException;)V
    .registers 3
    .param p1, "e"    # Landroid/net/http/HttpException;

    .line 19
    invoke-virtual {p1}, Landroid/net/http/HttpException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Landroid/net/http/internal/org/chromium/net/CronetException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    return-void
.end method
