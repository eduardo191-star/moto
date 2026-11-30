.class public Lcom/android/internal/widget/remotecompose/core/CoreDocument;
.super Ljava/lang/Object;
.source "CoreDocument.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;,
        Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;,
        Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;
    }
.end annotation


# instance fields
.field blacklist mBuffer:Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

.field blacklist mClickAreas:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;",
            ">;"
        }
    .end annotation
.end field

.field blacklist mClickListeners:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;",
            ">;"
        }
    .end annotation
.end field

.field blacklist mContentAlignment:I

.field blacklist mContentDescription:Ljava/lang/String;

.field blacklist mContentMode:I

.field blacklist mContentScroll:I

.field blacklist mContentSizing:I

.field blacklist mHeight:I

.field blacklist mOperations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;"
        }
    .end annotation
.end field

.field blacklist mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

.field private blacklist mRepaintNext:I

.field blacklist mRequiredCapabilities:J

.field private final blacklist mScaleOutput:[F

.field blacklist mTimeVariables:Lcom/android/internal/widget/remotecompose/core/TimeVariables;

.field private final blacklist mTranslateOutput:[F

.field blacklist mVersion:Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

.field blacklist mWidth:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-direct {v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 33
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/TimeVariables;

    invoke-direct {v0}, Lcom/android/internal/widget/remotecompose/core/TimeVariables;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTimeVariables:Lcom/android/internal/widget/remotecompose/core/TimeVariables;

    .line 35
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, v2}, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;-><init>(III)V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mVersion:Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    .line 39
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRequiredCapabilities:J

    .line 40
    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    .line 41
    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    .line 43
    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentScroll:I

    .line 44
    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentSizing:I

    .line 45
    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentMode:I

    .line 47
    const/16 v0, 0x22

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentAlignment:I

    .line 49
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;-><init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mBuffer:Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 269
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickListeners:Ljava/util/HashSet;

    .line 270
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    .line 490
    const/4 v0, 0x2

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    .line 491
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTranslateOutput:[F

    .line 492
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRepaintNext:I

    return-void
.end method

.method private blacklist computeTranslate(FFFF[F)V
    .registers 14
    .param p1, "w"    # F
    .param p2, "h"    # F
    .param p3, "contentScaleX"    # F
    .param p4, "contentScaleY"    # F
    .param p5, "translateOutput"    # [F

    .line 217
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentAlignment:I

    and-int/lit16 v0, v0, 0xf0

    .line 218
    .local v0, "horizontalContentAlignment":I
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentAlignment:I

    and-int/lit8 v1, v1, 0xf

    .line 219
    .local v1, "verticalContentAlignment":I
    const/4 v2, 0x0

    .line 220
    .local v2, "translateX":F
    const/4 v3, 0x0

    .line 221
    .local v3, "translateY":F
    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v4, v4

    mul-float/2addr v4, p3

    .line 222
    .local v4, "contentWidth":F
    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v5, v5

    mul-float/2addr v5, p4

    .line 224
    .local v5, "contentHeight":F
    const/high16 v6, 0x40000000    # 2.0f

    sparse-switch v0, :sswitch_data_36

    goto :goto_21

    .line 234
    :sswitch_18
    sub-float v2, p1, v4

    .line 236
    goto :goto_21

    .line 230
    :sswitch_1b
    sub-float v7, p1, v4

    div-float v2, v7, v6

    .line 232
    goto :goto_21

    .line 228
    :sswitch_20
    nop

    .line 240
    :goto_21
    packed-switch v1, :pswitch_data_44

    :pswitch_24
    goto :goto_2e

    .line 250
    :pswitch_25
    sub-float v3, p2, v5

    .line 252
    goto :goto_2e

    .line 246
    :pswitch_28
    sub-float v7, p2, v5

    div-float v3, v7, v6

    .line 248
    goto :goto_2e

    .line 244
    :pswitch_2d
    nop

    .line 257
    :goto_2e
    const/4 v6, 0x0

    aput v2, p5, v6

    .line 258
    const/4 v6, 0x1

    aput v3, p5, v6

    .line 259
    return-void

    nop

    :sswitch_data_36
    .sparse-switch
        0x10 -> :sswitch_20
        0x20 -> :sswitch_1b
        0x40 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_2d
        :pswitch_28
        :pswitch_24
        :pswitch_25
    .end packed-switch
.end method

.method private blacklist warnClickListeners(Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;)V
    .registers 6
    .param p1, "clickArea"    # Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;

    .line 471
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickListeners:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;

    .line 472
    .local v1, "listener":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;
    iget v2, p1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;->mId:I

    iget-object v3, p1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;->mMetadata:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;->click(ILjava/lang/String;)V

    .line 473
    .end local v1    # "listener":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;
    goto :goto_6

    .line 474
    :cond_1a
    return-void
.end method


# virtual methods
.method public blacklist addClickArea(ILjava/lang/String;FFFFLjava/lang/String;)V
    .registers 19
    .param p1, "id"    # I
    .param p2, "contentDescription"    # Ljava/lang/String;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "right"    # F
    .param p6, "bottom"    # F
    .param p7, "metadata"    # Ljava/lang/String;

    .line 429
    move-object v0, p0

    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    new-instance v10, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;

    move-object v2, v10

    move v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v2 .. v9}, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;-><init>(ILjava/lang/String;FFFFLjava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 431
    return-void
.end method

.method public blacklist addClickListener(Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;)V
    .registers 3
    .param p1, "callback"    # Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickCallbacks;

    .line 439
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickListeners:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 440
    return-void
.end method

.method public blacklist canBeDisplayed(IIJ)Z
    .registers 6
    .param p1, "majorVersion"    # I
    .param p2, "minorVersion"    # I
    .param p3, "capabilities"    # J

    .line 395
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mVersion:Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    iget v0, v0, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;->major:I

    if-gt v0, p1, :cond_e

    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mVersion:Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    iget v0, v0, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;->minor:I

    if-gt v0, p2, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public blacklist computeScale(FF[F)V
    .registers 10
    .param p1, "w"    # F
    .param p2, "h"    # F
    .param p3, "scaleOutput"    # [F

    .line 149
    const/high16 v0, 0x3f800000    # 1.0f

    .line 150
    .local v0, "contentScaleX":F
    const/high16 v1, 0x3f800000    # 1.0f

    .line 151
    .local v1, "contentScaleY":F
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentSizing:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_65

    .line 153
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentMode:I

    packed-switch v2, :pswitch_data_6c

    goto :goto_65

    .line 191
    :pswitch_f
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v2, v2

    div-float v2, p1, v2

    .line 192
    .local v2, "scaleX":F
    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v3, v3

    div-float v3, p2, v3

    .line 193
    .local v3, "scaleY":F
    move v0, v2

    .line 194
    move v1, v3

    .line 196
    .end local v2    # "scaleX":F
    .end local v3    # "scaleY":F
    goto :goto_65

    .line 183
    :pswitch_1c
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v2, v2

    div-float v2, p1, v2

    .line 184
    .restart local v2    # "scaleX":F
    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v3, v3

    div-float v3, p2, v3

    .line 185
    .restart local v3    # "scaleY":F
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 186
    .local v4, "scale":F
    move v0, v4

    .line 187
    move v1, v4

    .line 189
    .end local v2    # "scaleX":F
    .end local v3    # "scaleY":F
    .end local v4    # "scale":F
    goto :goto_65

    .line 163
    :pswitch_2d
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v2, v2

    div-float v2, p1, v2

    .line 164
    .restart local v2    # "scaleX":F
    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v3, v3

    div-float v3, p2, v3

    .line 165
    .restart local v3    # "scaleY":F
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 166
    .restart local v4    # "scale":F
    move v0, v4

    .line 167
    move v1, v4

    .line 169
    .end local v2    # "scaleX":F
    .end local v3    # "scaleY":F
    .end local v4    # "scale":F
    goto :goto_65

    .line 177
    :pswitch_3e
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v2, v2

    div-float v2, p2, v2

    .line 178
    .local v2, "scale":F
    move v0, v2

    .line 179
    move v1, v2

    .line 181
    .end local v2    # "scale":F
    goto :goto_65

    .line 171
    :pswitch_46
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v2, v2

    div-float v2, p1, v2

    .line 172
    .restart local v2    # "scale":F
    move v0, v2

    .line 173
    move v1, v2

    .line 175
    .end local v2    # "scale":F
    goto :goto_65

    .line 155
    :pswitch_4e
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    int-to-float v2, v2

    div-float v2, p1, v2

    .line 156
    .local v2, "scaleX":F
    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    int-to-float v3, v3

    div-float v3, p2, v3

    .line 157
    .restart local v3    # "scaleY":F
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 158
    .restart local v4    # "scale":F
    move v0, v4

    .line 159
    move v1, v4

    .line 161
    .end local v2    # "scaleX":F
    .end local v3    # "scaleY":F
    .end local v4    # "scale":F
    nop

    .line 201
    :cond_65
    :goto_65
    const/4 v2, 0x0

    aput v0, p3, v2

    .line 202
    const/4 v2, 0x1

    aput v1, p3, v2

    .line 203
    return-void

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_4e
        :pswitch_46
        :pswitch_3e
        :pswitch_2d
        :pswitch_1c
        :pswitch_f
    .end packed-switch
.end method

.method public blacklist getBuffer()Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mBuffer:Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    return-object v0
.end method

.method public blacklist getClickAreas()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;",
            ">;"
        }
    .end annotation

    .line 262
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    return-object v0
.end method

.method public blacklist getContentDescription()Ljava/lang/String;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentDescription:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getContentMode()I
    .registers 2

    .line 111
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentMode:I

    return v0
.end method

.method public blacklist getContentScroll()I
    .registers 2

    .line 103
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentScroll:I

    return v0
.end method

.method public blacklist getContentSizing()I
    .registers 2

    .line 107
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentSizing:I

    return v0
.end method

.method public blacklist getHeight()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    return v0
.end method

.method public blacklist getRemoteComposeState()Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    return-object v0
.end method

.method public blacklist getRequiredCapabilities()J
    .registers 3

    .line 60
    iget-wide v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRequiredCapabilities:J

    return-wide v0
.end method

.method public blacklist getWidth()I
    .registers 2

    .line 68
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    return v0
.end method

.method public blacklist initFromBuffer(Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V
    .registers 3
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 353
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mOperations:Ljava/util/ArrayList;

    .line 354
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mOperations:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->inflateFromBuffer(Ljava/util/ArrayList;)V

    .line 355
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mBuffer:Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 356
    return-void
.end method

.method public blacklist initializeContext(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 5
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 363
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->reset()V

    .line 364
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 365
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    const/16 v1, 0x2a

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->setNextId(I)V

    .line 366
    iput-object p0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mDocument:Lcom/android/internal/widget/remotecompose/core/CoreDocument;

    .line 367
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    iput-object v0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 369
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;->DATA:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    iput-object v0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mMode:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    .line 370
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTimeVariables:Lcom/android/internal/widget/remotecompose/core/TimeVariables;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/TimeVariables;->updateTime(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 372
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mOperations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/Operation;

    .line 373
    .local v1, "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    instance-of v2, v1, Lcom/android/internal/widget/remotecompose/core/VariableSupport;

    if-eqz v2, :cond_42

    .line 374
    move-object v2, v1

    check-cast v2, Lcom/android/internal/widget/remotecompose/core/VariableSupport;

    invoke-interface {v2, p1}, Lcom/android/internal/widget/remotecompose/core/VariableSupport;->updateVariables(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 375
    move-object v2, v1

    check-cast v2, Lcom/android/internal/widget/remotecompose/core/VariableSupport;

    invoke-interface {v2, p1}, Lcom/android/internal/widget/remotecompose/core/VariableSupport;->registerListening(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 377
    :cond_42
    invoke-interface {v1, p1}, Lcom/android/internal/widget/remotecompose/core/Operation;->apply(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 378
    .end local v1    # "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    goto :goto_26

    .line 379
    :cond_46
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;->UNSET:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    iput-object v0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mMode:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    .line 381
    return-void
.end method

.method public blacklist needsRepaint()I
    .registers 2

    .line 499
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRepaintNext:I

    return v0
.end method

.method public blacklist onClick(FF)V
    .registers 6
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 447
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;

    .line 448
    .local v1, "clickArea":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;
    invoke-virtual {v1, p1, p2}, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 449
    invoke-direct {p0, v1}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->warnClickListeners(Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;)V

    .line 451
    .end local v1    # "clickArea":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;
    :cond_1b
    goto :goto_6

    .line 452
    :cond_1c
    return-void
.end method

.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/RemoteContext;I)V
    .registers 15
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;
    .param p2, "theme"    # I

    .line 509
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;->PAINT:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    iput-object v0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mMode:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    .line 513
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->setTheme(I)V

    .line 515
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    iput-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 516
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentSizing:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_48

    .line 518
    iget v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mWidth:F

    iget v2, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mHeight:F

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    invoke-virtual {p0, v1, v2, v5}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->computeScale(FF[F)V

    .line 519
    iget v7, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mWidth:F

    iget v8, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mHeight:F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    aget v9, v1, v4

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    aget v10, v1, v3

    iget-object v11, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTranslateOutput:[F

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->computeTranslate(FFFF[F)V

    .line 521
    iget-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mPaintContext:Lcom/android/internal/widget/remotecompose/core/PaintContext;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTranslateOutput:[F

    aget v2, v2, v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTranslateOutput:[F

    aget v5, v5, v3

    invoke-virtual {v1, v2, v5}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->translate(FF)V

    .line 522
    iget-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mPaintContext:Lcom/android/internal/widget/remotecompose/core/PaintContext;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    aget v2, v2, v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mScaleOutput:[F

    aget v5, v5, v3

    invoke-virtual {v1, v2, v5}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->scale(FF)V

    .line 524
    :cond_48
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mTimeVariables:Lcom/android/internal/widget/remotecompose/core/TimeVariables;

    invoke-virtual {v1, p1}, Lcom/android/internal/widget/remotecompose/core/TimeVariables;->updateTime(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 525
    invoke-virtual {p0}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x5

    invoke-virtual {p1, v2, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 526
    invoke-virtual {p0}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x6

    invoke-virtual {p1, v2, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 527
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->updateOps()I

    move-result v1

    iput v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRepaintNext:I

    .line 529
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mOperations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_95

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/widget/remotecompose/core/Operation;

    .line 532
    .local v2, "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    const/4 v5, 0x1

    .line 533
    .local v5, "apply":Z
    if-eq p2, v0, :cond_8f

    .line 534
    instance-of v6, v2, Lcom/android/internal/widget/remotecompose/core/operations/Theme;

    if-nez v6, :cond_8d

    .line 535
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getTheme()I

    move-result v6

    if-eq v6, p2, :cond_8d

    .line 536
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getTheme()I

    move-result v6

    if-ne v6, v0, :cond_8b

    goto :goto_8d

    :cond_8b
    move v6, v4

    goto :goto_8e

    :cond_8d
    :goto_8d
    move v6, v3

    :goto_8e
    move v5, v6

    .line 538
    :cond_8f
    if-eqz v5, :cond_94

    .line 539
    invoke-interface {v2, p1}, Lcom/android/internal/widget/remotecompose/core/Operation;->apply(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V

    .line 541
    .end local v2    # "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    .end local v5    # "apply":Z
    :cond_94
    goto :goto_6b

    .line 542
    :cond_95
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;->UNSET:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    iput-object v0, p1, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->mMode:Lcom/android/internal/widget/remotecompose/core/RemoteContext$ContextMode;

    .line 543
    return-void
.end method

.method public blacklist performClick(I)V
    .registers 5
    .param p1, "id"    # I

    .line 460
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mClickAreas:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;

    .line 461
    .local v1, "clickArea":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;
    iget v2, v1, Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;->mId:I

    if-ne v2, p1, :cond_19

    .line 462
    invoke-direct {p0, v1}, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->warnClickListeners(Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;)V

    .line 464
    .end local v1    # "clickArea":Lcom/android/internal/widget/remotecompose/core/CoreDocument$ClickAreaRepresentation;
    :cond_19
    goto :goto_6

    .line 465
    :cond_1a
    return-void
.end method

.method public blacklist setBuffer(Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V
    .registers 2
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 91
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mBuffer:Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 92
    return-void
.end method

.method public blacklist setContentDescription(Ljava/lang/String;)V
    .registers 2
    .param p1, "contentDescription"    # Ljava/lang/String;

    .line 56
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentDescription:Ljava/lang/String;

    .line 57
    return-void
.end method

.method public blacklist setHeight(I)V
    .registers 4
    .param p1, "height"    # I

    .line 81
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mHeight:I

    .line 82
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->setWindowHeight(F)V

    .line 84
    return-void
.end method

.method public blacklist setRemoteComposeState(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V
    .registers 2
    .param p1, "remoteComposeState"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 99
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 100
    return-void
.end method

.method public blacklist setRequiredCapabilities(J)V
    .registers 3
    .param p1, "requiredCapabilities"    # J

    .line 64
    iput-wide p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRequiredCapabilities:J

    .line 65
    return-void
.end method

.method public blacklist setRootContentBehavior(IIII)V
    .registers 5
    .param p1, "scroll"    # I
    .param p2, "alignment"    # I
    .param p3, "sizing"    # I
    .param p4, "mode"    # I

    .line 134
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentScroll:I

    .line 135
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentAlignment:I

    .line 136
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentSizing:I

    .line 137
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mContentMode:I

    .line 138
    return-void
.end method

.method blacklist setVersion(III)V
    .registers 5
    .param p1, "majorVersion"    # I
    .param p2, "minorVersion"    # I
    .param p3, "patch"    # I

    .line 406
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;-><init>(III)V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mVersion:Lcom/android/internal/widget/remotecompose/core/CoreDocument$Version;

    .line 407
    return-void
.end method

.method public blacklist setWidth(I)V
    .registers 4
    .param p1, "width"    # I

    .line 72
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mWidth:I

    .line 73
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->setWindowWidth(F)V

    .line 74
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 479
    .local v0, "builder":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/CoreDocument;->mOperations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/widget/remotecompose/core/Operation;

    .line 480
    .local v2, "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    invoke-interface {v2}, Lcom/android/internal/widget/remotecompose/core/Operation;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    .end local v2    # "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    goto :goto_b

    .line 483
    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
