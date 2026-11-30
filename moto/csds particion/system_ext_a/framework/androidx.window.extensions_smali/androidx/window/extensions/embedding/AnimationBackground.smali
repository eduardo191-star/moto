.class public abstract Landroidx/window/extensions/embedding/AnimationBackground;
.super Ljava/lang/Object;
.source "AnimationBackground.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;,
        Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;
    }
.end annotation


# static fields
.field public static final ANIMATION_BACKGROUND_DEFAULT:Landroidx/window/extensions/embedding/AnimationBackground;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;-><init>(Landroidx/window/extensions/embedding/AnimationBackground$1;)V

    sput-object v0, Landroidx/window/extensions/embedding/AnimationBackground;->ANIMATION_BACKGROUND_DEFAULT:Landroidx/window/extensions/embedding/AnimationBackground;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/embedding/AnimationBackground$1;)V
    .registers 2
    .param p1, "x0"    # Landroidx/window/extensions/embedding/AnimationBackground$1;

    .line 33
    invoke-direct {p0}, Landroidx/window/extensions/embedding/AnimationBackground;-><init>()V

    return-void
.end method

.method public static createColorBackground(I)Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;
    .registers 3
    .param p0, "color"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 54
    new-instance v0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;-><init>(ILandroidx/window/extensions/embedding/AnimationBackground$1;)V

    return-object v0
.end method
