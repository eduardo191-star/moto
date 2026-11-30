.class Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3;
.super Ljava/lang/Object;
.source "ApplicationStatus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->registerThreadSafeNativeApplicationStateListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 747
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 2

    .line 750
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->-$$Nest$sfgetsNativeApplicationStateListener()Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    move-result-object v0

    if-eqz v0, :cond_7

    return-void

    .line 752
    :cond_7
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3$1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3$1;-><init>(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3;)V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->-$$Nest$sfputsNativeApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V

    .line 760
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->-$$Nest$sfgetsNativeApplicationStateListener()Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->registerApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V

    .line 761
    return-void
.end method
