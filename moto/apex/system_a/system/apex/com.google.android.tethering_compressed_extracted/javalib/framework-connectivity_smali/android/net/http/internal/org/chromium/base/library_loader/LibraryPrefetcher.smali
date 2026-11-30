.class public Landroid/net/http/internal/org/chromium/base/library_loader/LibraryPrefetcher;
.super Ljava/lang/Object;
.source "LibraryPrefetcher.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/library_loader/LibraryPrefetcher$Natives;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist prefetchNativeLibraryForWebView()V
    .registers 1

    .line 23
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryPrefetcherJni;->get()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryPrefetcher$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryPrefetcher$Natives;->prefetchNativeLibraryForWebView()V

    .line 24
    return-void
.end method
