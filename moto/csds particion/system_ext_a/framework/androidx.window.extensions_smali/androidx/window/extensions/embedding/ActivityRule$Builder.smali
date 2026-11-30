.class public final Landroidx/window/extensions/embedding/ActivityRule$Builder;
.super Ljava/lang/Object;
.source "ActivityRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/ActivityRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private mAlwaysExpand:Z

.field private final mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;)V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;)V"
        }
    .end annotation

    .line 114
    .local p1, "activityPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/app/Activity;>;"
    .local p2, "intentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/content/Intent;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 116
    iput-object p2, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 117
    return-void
.end method

.method public constructor <init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Ljava/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 99
    .local p1, "activityPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/app/Activity;>;"
    .local p2, "intentPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/content/Intent;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 101
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 102
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/ActivityRule;
    .registers 6

    .line 139
    new-instance v0, Landroidx/window/extensions/embedding/ActivityRule;

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mAlwaysExpand:Z

    iget-object v4, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Landroidx/window/extensions/embedding/ActivityRule;-><init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;ZLjava/lang/String;)V

    return-object v0
.end method

.method public setShouldAlwaysExpand(Z)Landroidx/window/extensions/embedding/ActivityRule$Builder;
    .registers 2
    .param p1, "alwaysExpand"    # Z

    .line 122
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mAlwaysExpand:Z

    .line 123
    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/ActivityRule$Builder;
    .registers 3
    .param p1, "tag"    # Ljava/lang/String;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 132
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityRule$Builder;->mTag:Ljava/lang/String;

    .line 133
    return-object p0
.end method
