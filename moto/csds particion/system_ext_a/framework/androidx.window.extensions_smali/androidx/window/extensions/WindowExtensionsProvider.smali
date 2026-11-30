.class public Landroidx/window/extensions/WindowExtensionsProvider;
.super Ljava/lang/Object;
.source "WindowExtensionsProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions;
    }
.end annotation


# static fields
.field private static volatile sWindowExtensions:Landroidx/window/extensions/WindowExtensions;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getWindowExtensions()Landroidx/window/extensions/WindowExtensions;
    .registers 3

    .line 42
    sget-object v0, Landroidx/window/extensions/WindowExtensionsProvider;->sWindowExtensions:Landroidx/window/extensions/WindowExtensions;

    if-nez v0, :cond_24

    .line 43
    const-class v0, Landroidx/window/extensions/WindowExtensionsProvider;

    monitor-enter v0

    .line 44
    :try_start_7
    sget-object v1, Landroidx/window/extensions/WindowExtensionsProvider;->sWindowExtensions:Landroidx/window/extensions/WindowExtensions;

    if-nez v1, :cond_1f

    .line 45
    invoke-static {}, Landroid/view/WindowManager;->hasWindowExtensionsEnabled()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 46
    new-instance v1, Landroidx/window/extensions/WindowExtensionsImpl;

    invoke-direct {v1}, Landroidx/window/extensions/WindowExtensionsImpl;-><init>()V

    goto :goto_1d

    .line 47
    :cond_17
    new-instance v1, Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions;-><init>(Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions-IA;)V

    :goto_1d
    sput-object v1, Landroidx/window/extensions/WindowExtensionsProvider;->sWindowExtensions:Landroidx/window/extensions/WindowExtensions;

    .line 49
    :cond_1f
    monitor-exit v0

    goto :goto_24

    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_21

    throw v1

    .line 51
    :cond_24
    :goto_24
    sget-object v0, Landroidx/window/extensions/WindowExtensionsProvider;->sWindowExtensions:Landroidx/window/extensions/WindowExtensions;

    return-object v0
.end method
