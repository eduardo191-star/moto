.class public final synthetic Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;

.field public final synthetic blacklist f$1:Landroid/net/http/UrlResponseInfo;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;->f$0:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;

    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;->f$1:Landroid/net/http/UrlResponseInfo;

    return-void
.end method


# virtual methods
.method public final blacklist run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;->f$0:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;->f$1:Landroid/net/http/UrlResponseInfo;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->$r8$lambda$X0TtXpuFV1MY6WC7TvtGC5G9vwE(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
