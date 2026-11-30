.class public final Landroidx/window/extensions/embedding/SplitPinRule$Builder;
.super Ljava/lang/Object;
.source "SplitPinRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitPinRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private mIsSticky:Z

.field private final mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;"
        }
    .end annotation
.end field

.field private mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/core/util/function/Predicate;)V
    .registers 3
    .param p1, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;)V"
        }
    .end annotation

    .line 85
    .local p2, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 87
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 88
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/SplitPinRule;
    .registers 6

    .line 115
    new-instance v0, Landroidx/window/extensions/embedding/SplitPinRule;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mIsSticky:Z

    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Landroidx/window/extensions/embedding/SplitPinRule;-><init>(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/core/util/function/Predicate;ZLjava/lang/String;)V

    return-object v0
.end method

.method public setSticky(Z)Landroidx/window/extensions/embedding/SplitPinRule$Builder;
    .registers 2
    .param p1, "isSticky"    # Z

    .line 97
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mIsSticky:Z

    .line 98
    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/SplitPinRule$Builder;
    .registers 3
    .param p1, "tag"    # Ljava/lang/String;

    .line 106
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPinRule$Builder;->mTag:Ljava/lang/String;

    .line 107
    return-object p0
.end method
