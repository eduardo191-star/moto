.class Landroid/net/http/internal/org/chromium/net/impl/AndroidCallbackExceptionWrapper;
.super Landroid/net/http/internal/org/chromium/net/CallbackException;
.source "AndroidCallbackExceptionWrapper.java"


# direct methods
.method protected constructor blacklist <init>(Landroid/net/http/CallbackException;)V
    .registers 4
    .param p1, "e"    # Landroid/net/http/CallbackException;

    .line 17
    invoke-virtual {p1}, Landroid/net/http/CallbackException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/http/CallbackException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/CallbackException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 18
    return-void
.end method
