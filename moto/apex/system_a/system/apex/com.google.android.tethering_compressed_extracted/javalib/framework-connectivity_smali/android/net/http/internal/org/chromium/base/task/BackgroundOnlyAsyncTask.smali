.class public abstract Landroid/net/http/internal/org/chromium/base/task/BackgroundOnlyAsyncTask;
.super Landroid/net/http/internal/org/chromium/base/task/AsyncTask;
.source "BackgroundOnlyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Result:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/net/http/internal/org/chromium/base/task/AsyncTask<",
        "TResult;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 18
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 19
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/task/BackgroundOnlyAsyncTask;, "Landroid/net/http/internal/org/chromium/base/task/BackgroundOnlyAsyncTask<TResult;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/task/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected final blacklist onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 24
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/task/BackgroundOnlyAsyncTask;, "Landroid/net/http/internal/org/chromium/base/task/BackgroundOnlyAsyncTask<TResult;>;"
    .local p1, "result":Ljava/lang/Object;, "TResult;"
    nop

    .line 25
    return-void
.end method
