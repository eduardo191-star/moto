.class public Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
.super Ljava/lang/Object;
.source "SplitAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitAttributes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SplitType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;,
        Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;,
        Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;
    }
.end annotation


# instance fields
.field private final mDescription:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "description"    # Ljava/lang/String;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->mDescription:Ljava/lang/String;

    .line 83
    return-void
.end method

.method static createSplitTypeFromLegacySplitRatio(F)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .registers 5
    .param p0, "splitRatio"    # F

    .line 114
    float-to-double v0, p0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_15

    float-to-double v0, p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_f

    goto :goto_15

    .line 117
    :cond_f
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    return-object v0

    .line 115
    :cond_15
    :goto_15
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;-><init>()V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 92
    if-ne p0, p1, :cond_4

    .line 93
    const/4 v0, 0x1

    return v0

    .line 95
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    if-nez v0, :cond_a

    .line 96
    const/4 v0, 0x0

    return v0

    .line 98
    :cond_a
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 99
    .local v0, "that":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->mDescription:Ljava/lang/String;

    iget-object v2, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->mDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 87
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->mDescription:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->mDescription:Ljava/lang/String;

    return-object v0
.end method
