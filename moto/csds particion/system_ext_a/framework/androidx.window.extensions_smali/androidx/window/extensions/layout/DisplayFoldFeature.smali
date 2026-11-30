.class public final Landroidx/window/extensions/layout/DisplayFoldFeature;
.super Ljava/lang/Object;
.source "DisplayFoldFeature.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;,
        Landroidx/window/extensions/layout/DisplayFoldFeature$FoldProperty;,
        Landroidx/window/extensions/layout/DisplayFoldFeature$FoldType;
    }
.end annotation


# static fields
.field public static final FOLD_PROPERTY_SUPPORTS_HALF_OPENED:I = 0x1

.field public static final TYPE_HINGE:I = 0x1

.field public static final TYPE_SCREEN_FOLD_IN:I = 0x2

.field public static final TYPE_UNKNOWN:I


# instance fields
.field private final mProperties:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mType:I


# direct methods
.method constructor <init>(ILjava/util/Set;)V
    .registers 4
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 95
    .local p2, "properties":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput p1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    .line 97
    nop

    .line 98
    invoke-static {}, Landroidx/window/extensions/util/SetUtilApi23;->createSet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    .line 102
    iget-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 103
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 136
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 137
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_28

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_28

    .line 138
    :cond_12
    move-object v2, p1

    check-cast v2, Landroidx/window/extensions/layout/DisplayFoldFeature;

    .line 139
    .local v2, "that":Landroidx/window/extensions/layout/DisplayFoldFeature;
    iget v3, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    iget v4, v2, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    if-ne v3, v4, :cond_26

    iget-object v3, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    iget-object v4, v2, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_27

    :cond_26
    move v0, v1

    :goto_27
    return v0

    .line 137
    .end local v2    # "that":Landroidx/window/extensions/layout/DisplayFoldFeature;
    :cond_28
    :goto_28
    return v1
.end method

.method public getType()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 111
    iget v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    return v0
.end method

.method public varargs hasProperties([I)Z
    .registers 5
    .param p1, "properties"    # [I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 126
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_17

    .line 127
    iget-object v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    aget v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    .line 128
    const/4 v1, 0x0

    return v1

    .line 126
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 131
    .end local v0    # "i":I
    :cond_17
    const/4 v0, 0x1

    return v0
.end method

.method public hasProperty(I)Z
    .registers 4
    .param p1, "property"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 119
    iget-object v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 144
    iget v0, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScreenFoldDisplayFeature{mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mProperties="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/layout/DisplayFoldFeature;->mProperties:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
