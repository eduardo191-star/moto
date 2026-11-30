.class Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions;
.super Ljava/lang/Object;
.source "WindowExtensionsProvider.java"

# interfaces
.implements Landroidx/window/extensions/WindowExtensions;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/WindowExtensionsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DisabledWindowExtensions"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions-IA;)V
    .registers 2

    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsProvider$DisabledWindowExtensions;-><init>()V

    return-void
.end method


# virtual methods
.method public getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    .registers 2

    .line 73
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVendorApiLevel()I
    .registers 2

    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method public getWindowAreaComponent()Landroidx/window/extensions/area/WindowAreaComponent;
    .registers 2

    .line 79
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;
    .registers 2

    .line 67
    const/4 v0, 0x0

    return-object v0
.end method
