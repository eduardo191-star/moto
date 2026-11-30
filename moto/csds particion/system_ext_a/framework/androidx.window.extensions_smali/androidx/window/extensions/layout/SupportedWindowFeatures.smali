.class public final Landroidx/window/extensions/layout/SupportedWindowFeatures;
.super Ljava/lang/Object;
.source "SupportedWindowFeatures.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;
    }
.end annotation


# instance fields
.field private final mDisplayFoldFeatureList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;)V"
        }
    .end annotation

    .line 34
    .local p1, "displayFoldFeatureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFoldFeature;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroidx/window/extensions/layout/SupportedWindowFeatures;->mDisplayFoldFeatureList:Ljava/util/List;

    .line 36
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Landroidx/window/extensions/layout/SupportedWindowFeatures$1;)V
    .registers 3
    .param p1, "x0"    # Ljava/util/List;
    .param p2, "x1"    # Landroidx/window/extensions/layout/SupportedWindowFeatures$1;

    .line 29
    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/SupportedWindowFeatures;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDisplayFoldFeatures()Ljava/util/List;
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/window/extensions/layout/SupportedWindowFeatures;->mDisplayFoldFeatureList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method
