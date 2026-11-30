.class public Landroidx/window/sidecar/SidecarProvider;
.super Ljava/lang/Object;
.source "SidecarProvider.java"


# static fields
.field private static volatile sIsWindowExtensionsEnabled:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApiVersion()Ljava/lang/String;
    .registers 1

    .line 49
    invoke-static {}, Landroidx/window/sidecar/SidecarProvider;->isWindowExtensionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 50
    const-string v0, "1.0.0-reference"

    goto :goto_a

    .line 51
    :cond_9
    const/4 v0, 0x0

    .line 49
    :goto_a
    return-object v0
.end method

.method public static getSidecarImpl(Landroid/content/Context;)Landroidx/window/sidecar/SidecarInterface;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 38
    invoke-static {}, Landroidx/window/sidecar/SidecarProvider;->isWindowExtensionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 39
    new-instance v0, Landroidx/window/sidecar/SampleSidecarImpl;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/window/sidecar/SampleSidecarImpl;-><init>(Landroid/content/Context;)V

    goto :goto_11

    .line 40
    :cond_10
    const/4 v0, 0x0

    .line 38
    :goto_11
    return-object v0
.end method

.method private static isWindowExtensionsEnabled()Z
    .registers 2

    .line 55
    sget-object v0, Landroidx/window/sidecar/SidecarProvider;->sIsWindowExtensionsEnabled:Ljava/lang/Boolean;

    if-nez v0, :cond_1a

    .line 56
    const-class v0, Landroidx/window/sidecar/SidecarProvider;

    monitor-enter v0

    .line 57
    :try_start_7
    sget-object v1, Landroidx/window/sidecar/SidecarProvider;->sIsWindowExtensionsEnabled:Ljava/lang/Boolean;

    if-nez v1, :cond_15

    .line 58
    invoke-static {}, Landroid/view/WindowManager;->hasWindowExtensionsEnabled()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Landroidx/window/sidecar/SidecarProvider;->sIsWindowExtensionsEnabled:Ljava/lang/Boolean;

    .line 60
    :cond_15
    monitor-exit v0

    goto :goto_1a

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 62
    :cond_1a
    :goto_1a
    sget-object v0, Landroidx/window/sidecar/SidecarProvider;->sIsWindowExtensionsEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
