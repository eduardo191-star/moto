.class public final Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;
.super Ljava/lang/Object;
.source "DisplayFoldFeature.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/layout/DisplayFoldFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mProperties:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mType:I


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "type"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput p1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mType:I

    .line 172
    nop

    .line 173
    invoke-static {}, Landroidx/window/extensions/util/SetUtilApi23;->createSet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mProperties:Ljava/util/Set;

    .line 177
    return-void
.end method


# virtual methods
.method public varargs addProperties([I)Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;
    .registers 5
    .param p1, "properties"    # [I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 198
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_12

    .line 199
    iget-object v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mProperties:Ljava/util/Set;

    aget v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 198
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 201
    .end local v0    # "i":I
    :cond_12
    return-object p0
.end method

.method public addProperty(I)Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;
    .registers 4
    .param p1, "property"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 186
    iget-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mProperties:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 187
    return-object p0
.end method

.method public build()Landroidx/window/extensions/layout/DisplayFoldFeature;
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 220
    new-instance v0, Landroidx/window/extensions/layout/DisplayFoldFeature;

    iget v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mType:I

    iget-object v2, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mProperties:Ljava/util/Set;

    invoke-direct {v0, v1, v2}, Landroidx/window/extensions/layout/DisplayFoldFeature;-><init>(ILjava/util/Set;)V

    return-object v0
.end method

.method public clearProperties()Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 210
    iget-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->mProperties:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 211
    return-object p0
.end method
