.class public final Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;
.super Ljava/lang/Object;
.source "SupportedWindowFeatures.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/layout/SupportedWindowFeatures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mDisplayFoldFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;)V"
        }
    .end annotation

    .line 59
    .local p1, "displayFoldFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFoldFeature;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;->mDisplayFoldFeatures:Ljava/util/List;

    .line 61
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/layout/SupportedWindowFeatures;
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 69
    new-instance v0, Landroidx/window/extensions/layout/SupportedWindowFeatures;

    iget-object v1, p0, Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;->mDisplayFoldFeatures:Ljava/util/List;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/window/extensions/layout/SupportedWindowFeatures;-><init>(Ljava/util/List;Landroidx/window/extensions/layout/SupportedWindowFeatures$1;)V

    return-object v0
.end method
