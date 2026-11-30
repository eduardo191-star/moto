.class Landroidx/window/extensions/embedding/WindowMetricsCompat;
.super Ljava/lang/Object;
.source "WindowMetricsCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/WindowMetricsCompat$Api30Impl;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static toString(Landroid/view/WindowMetrics;)Ljava/lang/String;
    .registers 2
    .param p0, "windowMetrics"    # Landroid/view/WindowMetrics;

    .line 33
    nop

    .line 35
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
