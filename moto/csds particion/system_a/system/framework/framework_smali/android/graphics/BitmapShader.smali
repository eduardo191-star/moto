.class public Landroid/graphics/BitmapShader;
.super Landroid/graphics/Shader;
.source "BitmapShader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/BitmapShader$FilterMode;
    }
.end annotation


# static fields
.field public static final whitelist FILTER_MODE_DEFAULT:I = 0x0

.field public static final whitelist FILTER_MODE_LINEAR:I = 0x2

.field public static final whitelist FILTER_MODE_NEAREST:I = 0x1


# instance fields
.field blacklist mBitmap:Landroid/graphics/Bitmap;

.field private blacklist mFilterFromPaint:Z

.field private blacklist mFilterMode:I

.field private blacklist mIsDirectSampled:Z

.field private blacklist mMaxAniso:I

.field private blacklist mOverrideGainmap:Landroid/graphics/Gainmap;

.field private blacklist mRequestDirectSampling:Z

.field private blacklist mTileX:I

.field private blacklist mTileY:I


# direct methods
.method private constructor greylist-max-o <init>(Landroid/graphics/Bitmap;II)V
    .registers 6
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "tileX"    # I
    .param p3, "tileY"    # I

    .line 124
    invoke-direct {p0}, Landroid/graphics/Shader;-><init>()V

    .line 111
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    .line 125
    if-eqz p1, :cond_1c

    .line 128
    const-string v1, "Cannot create BitmapShader for recycled bitmap"

    invoke-virtual {p1, v1}, Landroid/graphics/Bitmap;->checkRecycled(Ljava/lang/String;)V

    .line 129
    iput-object p1, p0, Landroid/graphics/BitmapShader;->mBitmap:Landroid/graphics/Bitmap;

    .line 130
    iput p2, p0, Landroid/graphics/BitmapShader;->mTileX:I

    .line 131
    iput p3, p0, Landroid/graphics/BitmapShader;->mTileY:I

    .line 132
    iput v0, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    .line 133
    iput-boolean v0, p0, Landroid/graphics/BitmapShader;->mFilterFromPaint:Z

    .line 134
    iput-boolean v0, p0, Landroid/graphics/BitmapShader;->mIsDirectSampled:Z

    .line 135
    iput-boolean v0, p0, Landroid/graphics/BitmapShader;->mRequestDirectSampling:Z

    .line 136
    return-void

    .line 126
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bitmap must be non-null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist <init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
    .registers 6
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "tileX"    # Landroid/graphics/Shader$TileMode;
    .param p3, "tileY"    # Landroid/graphics/Shader$TileMode;

    .line 121
    iget v0, p2, Landroid/graphics/Shader$TileMode;->nativeInt:I

    iget v1, p3, Landroid/graphics/Shader$TileMode;->nativeInt:I

    invoke-direct {p0, p1, v0, v1}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;II)V

    .line 122
    return-void
.end method

.method private static native blacklist nativeCreate(JJIIIZZJ)J
.end method


# virtual methods
.method protected blacklist createNativeInstance(JZ)J
    .registers 19
    .param p1, "nativeMatrix"    # J
    .param p3, "filterFromPaint"    # Z

    .line 215
    move-object v0, p0

    iget-object v1, v0, Landroid/graphics/BitmapShader;->mBitmap:Landroid/graphics/Bitmap;

    const-string v2, "BitmapShader\'s bitmap has been recycled"

    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap;->checkRecycled(Ljava/lang/String;)V

    .line 217
    iget v1, v0, Landroid/graphics/BitmapShader;->mFilterMode:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    move v1, v3

    .line 218
    .local v1, "enableLinearFilter":Z
    :goto_11
    iget v2, v0, Landroid/graphics/BitmapShader;->mFilterMode:I

    if-nez v2, :cond_1c

    .line 219
    move/from16 v2, p3

    iput-boolean v2, v0, Landroid/graphics/BitmapShader;->mFilterFromPaint:Z

    .line 220
    iget-boolean v1, v0, Landroid/graphics/BitmapShader;->mFilterFromPaint:Z

    goto :goto_1e

    .line 218
    :cond_1c
    move/from16 v2, p3

    .line 223
    :goto_1e
    iget-boolean v4, v0, Landroid/graphics/BitmapShader;->mRequestDirectSampling:Z

    iput-boolean v4, v0, Landroid/graphics/BitmapShader;->mIsDirectSampled:Z

    .line 224
    iput-boolean v3, v0, Landroid/graphics/BitmapShader;->mRequestDirectSampling:Z

    .line 225
    iget-object v3, v0, Landroid/graphics/BitmapShader;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getNativeInstance()J

    move-result-wide v6

    iget v8, v0, Landroid/graphics/BitmapShader;->mTileX:I

    iget v9, v0, Landroid/graphics/BitmapShader;->mTileY:I

    iget v10, v0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    iget-boolean v12, v0, Landroid/graphics/BitmapShader;->mIsDirectSampled:Z

    .line 227
    iget-object v3, v0, Landroid/graphics/BitmapShader;->mOverrideGainmap:Landroid/graphics/Gainmap;

    if-eqz v3, :cond_3b

    iget-object v3, v0, Landroid/graphics/BitmapShader;->mOverrideGainmap:Landroid/graphics/Gainmap;

    iget-wide v3, v3, Landroid/graphics/Gainmap;->mNativePtr:J

    goto :goto_3d

    :cond_3b
    const-wide/16 v3, 0x0

    :goto_3d
    move-wide v13, v3

    .line 225
    move-wide/from16 v4, p1

    move v11, v1

    invoke-static/range {v4 .. v14}, Landroid/graphics/BitmapShader;->nativeCreate(JJIIIZZJ)J

    move-result-wide v3

    return-wide v3
.end method

.method public whitelist getFilterMode()I
    .registers 2

    .line 143
    iget v0, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    return v0
.end method

.method public whitelist getMaxAnisotropy()I
    .registers 2

    .line 203
    iget v0, p0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    return v0
.end method

.method declared-synchronized blacklist getNativeInstanceWithDirectSampling()J
    .registers 3

    monitor-enter p0

    .line 208
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Landroid/graphics/BitmapShader;->mRequestDirectSampling:Z

    .line 209
    invoke-virtual {p0}, Landroid/graphics/BitmapShader;->getNativeInstance()J

    move-result-wide v0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-wide v0

    .line 207
    .end local p0    # "this":Landroid/graphics/BitmapShader;
    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public whitelist setFilterMode(I)V
    .registers 3
    .param p1, "mode"    # I

    .line 152
    iget v0, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    if-eq p1, v0, :cond_c

    .line 153
    iput p1, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    .line 154
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    .line 155
    invoke-virtual {p0}, Landroid/graphics/BitmapShader;->discardNativeInstance()V

    .line 157
    :cond_c
    return-void
.end method

.method public whitelist setMaxAnisotropy(I)V
    .registers 3
    .param p1, "maxAnisotropy"    # I

    .line 173
    iget v0, p0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    if-eq v0, p1, :cond_e

    if-lez p1, :cond_e

    .line 174
    iput p1, p0, Landroid/graphics/BitmapShader;->mMaxAniso:I

    .line 175
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    .line 176
    invoke-virtual {p0}, Landroid/graphics/BitmapShader;->discardNativeInstance()V

    .line 178
    :cond_e
    return-void
.end method

.method public whitelist setOverrideGainmap(Landroid/graphics/Gainmap;)V
    .registers 4
    .param p1, "overrideGainmap"    # Landroid/graphics/Gainmap;

    .line 188
    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->gainmapAnimations()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 190
    if-nez p1, :cond_c

    .line 191
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/BitmapShader;->mOverrideGainmap:Landroid/graphics/Gainmap;

    goto :goto_17

    .line 193
    :cond_c
    new-instance v0, Landroid/graphics/Gainmap;

    invoke-virtual {p1}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/graphics/Gainmap;-><init>(Landroid/graphics/Gainmap;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Landroid/graphics/BitmapShader;->mOverrideGainmap:Landroid/graphics/Gainmap;

    .line 195
    :goto_17
    invoke-virtual {p0}, Landroid/graphics/BitmapShader;->discardNativeInstance()V

    .line 196
    return-void

    .line 188
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "API not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist shouldDiscardNativeInstance(Z)Z
    .registers 4
    .param p1, "filterFromPaint"    # Z

    .line 233
    iget-boolean v0, p0, Landroid/graphics/BitmapShader;->mIsDirectSampled:Z

    iget-boolean v1, p0, Landroid/graphics/BitmapShader;->mRequestDirectSampling:Z

    if-ne v0, v1, :cond_11

    iget v0, p0, Landroid/graphics/BitmapShader;->mFilterMode:I

    if-nez v0, :cond_f

    iget-boolean v0, p0, Landroid/graphics/BitmapShader;->mFilterFromPaint:Z

    if-eq v0, p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method
