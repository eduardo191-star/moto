.class public Landroidx/window/extensions/layout/FoldingFeature;
.super Ljava/lang/Object;
.source "FoldingFeature.java"

# interfaces
.implements Landroidx/window/extensions/layout/DisplayFeature;


# static fields
.field public static final STATE_FLAT:I = 0x1

.field public static final STATE_HALF_OPENED:I = 0x2

.field public static final TYPE_FOLD:I = 0x1

.field public static final TYPE_HINGE:I = 0x2


# instance fields
.field private final mBounds:Landroid/graphics/Rect;

.field private final mState:I

.field private final mType:I


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;II)V
    .registers 5
    .param p1, "bounds"    # Landroid/graphics/Rect;
    .param p2, "type"    # I
    .param p3, "state"    # I

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    invoke-static {p1}, Landroidx/window/extensions/layout/FoldingFeature;->validateFeatureBounds(Landroid/graphics/Rect;)V

    .line 96
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    .line 97
    iput p2, p0, Landroidx/window/extensions/layout/FoldingFeature;->mType:I

    .line 98
    iput p3, p0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    .line 99
    return-void
.end method

.method private static hashBounds(Landroid/graphics/Rect;)I
    .registers 4
    .param p0, "bounds"    # Landroid/graphics/Rect;

    .line 187
    iget v0, p0, Landroid/graphics/Rect;->left:I

    .line 188
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v2

    .line 189
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v2

    .line 190
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    .line 191
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method private static stateToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "state"    # I

    .line 147
    packed-switch p0, :pswitch_data_24

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown feature state ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 151
    :pswitch_1d
    const-string v0, "HALF_OPENED"

    return-object v0

    .line 149
    :pswitch_20
    const-string v0, "FLAT"

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method

.method private static typeToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "type"    # I

    .line 135
    packed-switch p0, :pswitch_data_24

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown feature type ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 139
    :pswitch_1d
    const-string v0, "HINGE"

    return-object v0

    .line 137
    :pswitch_20
    const-string v0, "FOLD"

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method

.method private static validateFeatureBounds(Landroid/graphics/Rect;)V
    .registers 4
    .param p0, "bounds"    # Landroid/graphics/Rect;

    .line 124
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_26

    .line 125
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bounds must be non zero.  Bounds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_26
    :goto_26
    iget v0, p0, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_48

    iget v0, p0, Landroid/graphics/Rect;->top:I

    if-nez v0, :cond_2f

    goto :goto_48

    .line 128
    :cond_2f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bounding rectangle must start at the top or left window edge for folding features.  Bounds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_48
    :goto_48
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "obj"    # Ljava/lang/Object;

    .line 166
    if-ne p0, p1, :cond_4

    .line 167
    const/4 v0, 0x1

    return v0

    .line 169
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/layout/FoldingFeature;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 170
    return v1

    .line 172
    :cond_a
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/layout/FoldingFeature;

    .line 173
    .local v0, "other":Landroidx/window/extensions/layout/FoldingFeature;
    iget v2, p0, Landroidx/window/extensions/layout/FoldingFeature;->mType:I

    iget v3, v0, Landroidx/window/extensions/layout/FoldingFeature;->mType:I

    if-eq v2, v3, :cond_14

    .line 174
    return v1

    .line 176
    :cond_14
    iget v2, p0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    iget v3, v0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    if-eq v2, v3, :cond_1b

    .line 177
    return v1

    .line 179
    :cond_1b
    iget-object v1, p0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    iget-object v2, v0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public getBounds()Landroid/graphics/Rect;
    .registers 3

    .line 105
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public getState()I
    .registers 2

    .line 117
    iget v0, p0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    return v0
.end method

.method public getType()I
    .registers 2

    .line 111
    iget v0, p0, Landroidx/window/extensions/layout/FoldingFeature;->mType:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 196
    iget-object v0, p0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    invoke-static {v0}, Landroidx/window/extensions/layout/FoldingFeature;->hashBounds(Landroid/graphics/Rect;)I

    move-result v0

    .line 197
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroidx/window/extensions/layout/FoldingFeature;->mType:I

    add-int/2addr v1, v2

    .line 198
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    add-int/2addr v0, v2

    .line 199
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ExtensionDisplayFoldFeature { "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/layout/FoldingFeature;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Landroidx/window/extensions/layout/FoldingFeature;->getType()I

    move-result v1

    invoke-static {v1}, Landroidx/window/extensions/layout/FoldingFeature;->typeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/layout/FoldingFeature;->mState:I

    invoke-static {v1}, Landroidx/window/extensions/layout/FoldingFeature;->stateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    return-object v0
.end method
