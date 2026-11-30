.class public final Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
.super Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
.source "SplitAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RatioSplitType"
.end annotation


# instance fields
.field private final mRatio:F


# direct methods
.method public constructor <init>(F)V
    .registers 4
    .param p1, "ratio"    # F

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ratio:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;-><init>(Ljava/lang/String;)V

    .line 156
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_24

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gez v0, :cond_24

    .line 160
    iput p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->mRatio:F

    .line 161
    return-void

    .line 157
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Ratio must be in range (0.0, 1.0).  Use SplitType.ExpandContainersSplitType() instead of 0 or 1."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static splitEqually()Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    .registers 2

    .line 189
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    return-object v0
.end method


# virtual methods
.method public getRatio()F
    .registers 2

    .line 173
    iget v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->mRatio:F

    return v0
.end method
