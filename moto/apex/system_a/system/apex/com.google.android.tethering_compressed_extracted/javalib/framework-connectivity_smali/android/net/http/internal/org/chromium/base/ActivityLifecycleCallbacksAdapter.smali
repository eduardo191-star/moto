.class public abstract Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;
.super Ljava/lang/Object;
.source "ActivityLifecycleCallbacksAdapter.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 22
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 23
    return-void
.end method

.method public whitelist onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 27
    const/4 v0, 0x6

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 28
    return-void
.end method

.method public whitelist onActivityPaused(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 32
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 33
    return-void
.end method

.method public whitelist onActivityResumed(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 37
    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 38
    return-void
.end method

.method public whitelist onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "bundle"    # Landroid/os/Bundle;

    .line 51
    return-void
.end method

.method public whitelist onActivityStarted(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 42
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 43
    return-void
.end method

.method public whitelist onActivityStopped(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 47
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ActivityLifecycleCallbacksAdapter;->onStateChanged(Landroid/app/Activity;I)V

    .line 48
    return-void
.end method

.method public abstract blacklist onStateChanged(Landroid/app/Activity;I)V
.end method
