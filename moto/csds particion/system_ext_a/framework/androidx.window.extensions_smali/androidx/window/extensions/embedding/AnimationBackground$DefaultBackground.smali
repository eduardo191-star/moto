.class Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;
.super Landroidx/window/extensions/embedding/AnimationBackground;
.source "AnimationBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/AnimationBackground;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultBackground"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 60
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/AnimationBackground;-><init>(Landroidx/window/extensions/embedding/AnimationBackground$1;)V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/embedding/AnimationBackground$1;)V
    .registers 2
    .param p1, "x0"    # Landroidx/window/extensions/embedding/AnimationBackground$1;

    .line 60
    invoke-direct {p0}, Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 63
    const-class v0, Landroidx/window/extensions/embedding/AnimationBackground$DefaultBackground;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
