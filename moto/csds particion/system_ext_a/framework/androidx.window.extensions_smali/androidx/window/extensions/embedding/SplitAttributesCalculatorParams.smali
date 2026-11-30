.class public Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;
.super Ljava/lang/Object;
.source "SplitAttributesCalculatorParams.java"


# annotations
.annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
    level = 0x2
.end annotation


# instance fields
.field private final mAreDefaultConstraintsSatisfied:Z

.field private final mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private final mParentConfiguration:Landroid/content/res/Configuration;

.field private final mParentWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

.field private final mParentWindowMetrics:Landroid/view/WindowMetrics;

.field private final mSplitRuleTag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/view/WindowMetrics;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/WindowLayoutInfo;Landroidx/window/extensions/embedding/SplitAttributes;ZLjava/lang/String;)V
    .registers 7
    .param p1, "parentWindowMetrics"    # Landroid/view/WindowMetrics;
    .param p2, "parentConfiguration"    # Landroid/content/res/Configuration;
    .param p3, "parentWindowLayoutInfo"    # Landroidx/window/extensions/layout/WindowLayoutInfo;
    .param p4, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p5, "areDefaultConstraintsSatisfied"    # Z
    .param p6, "splitRuleTag"    # Ljava/lang/String;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowMetrics:Landroid/view/WindowMetrics;

    .line 112
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentConfiguration:Landroid/content/res/Configuration;

    .line 113
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    .line 114
    iput-object p4, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 115
    iput-boolean p5, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mAreDefaultConstraintsSatisfied:Z

    .line 116
    iput-object p6, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mSplitRuleTag:Ljava/lang/String;

    .line 117
    return-void
.end method


# virtual methods
.method public areDefaultConstraintsSatisfied()Z
    .registers 2

    .line 85
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mAreDefaultConstraintsSatisfied:Z

    return v0
.end method

.method public getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 2

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v0
.end method

.method public getParentConfiguration()Landroid/content/res/Configuration;
    .registers 3

    .line 58
    new-instance v0, Landroid/content/res/Configuration;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentConfiguration:Landroid/content/res/Configuration;

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    return-object v0
.end method

.method public getParentWindowLayoutInfo()Landroidx/window/extensions/layout/WindowLayoutInfo;
    .registers 2

    .line 91
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    return-object v0
.end method

.method public getParentWindowMetrics()Landroid/view/WindowMetrics;
    .registers 2

    .line 52
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowMetrics:Landroid/view/WindowMetrics;

    return-object v0
.end method

.method public getSplitRuleTag()Ljava/lang/String;
    .registers 2

    .line 100
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mSplitRuleTag:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":{windowMetrics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowMetrics:Landroid/view/WindowMetrics;

    .line 123
    invoke-static {v1}, Landroidx/window/extensions/embedding/WindowMetricsCompat;->toString(Landroid/view/WindowMetrics;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", configuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentConfiguration:Landroid/content/res/Configuration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", windowLayoutInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mParentWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defaultSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", areDefaultConstraintsSatisfied="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mAreDefaultConstraintsSatisfied:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;->mSplitRuleTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 122
    return-object v0
.end method
