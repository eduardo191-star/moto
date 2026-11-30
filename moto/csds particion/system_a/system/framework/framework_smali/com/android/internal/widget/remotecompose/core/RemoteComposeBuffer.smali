.class public Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
.super Ljava/lang/Object;
.source "RemoteComposeBuffer.java"


# static fields
.field private static final blacklist DEBUG:Z = false

.field public static final blacklist EASING_CUBIC_ACCELERATE:I = 0x2

.field public static final blacklist EASING_CUBIC_ANTICIPATE:I = 0x5

.field public static final blacklist EASING_CUBIC_CUSTOM:I = 0xb

.field public static final blacklist EASING_CUBIC_DECELERATE:I = 0x3

.field public static final blacklist EASING_CUBIC_LINEAR:I = 0x4

.field public static final blacklist EASING_CUBIC_OVERSHOOT:I = 0x6

.field public static final blacklist EASING_CUBIC_STANDARD:I = 0x1

.field public static final blacklist EASING_EASE_OUT_BOUNCE:I = 0xd

.field public static final blacklist EASING_EASE_OUT_ELASTIC:I = 0xe

.field public static final blacklist EASING_SPLINE_CUSTOM:I = 0xc

.field public static final blacklist PAD_AFTER_NONE:I = 0x1

.field public static final blacklist PAD_AFTER_SPACE:I = 0x0

.field public static final blacklist PAD_AFTER_ZERO:I = 0x3

.field public static final blacklist PAD_PRE_NONE:I = 0x4

.field public static final blacklist PAD_PRE_SPACE:I = 0x0

.field public static final blacklist PAD_PRE_ZERO:I = 0xc


# instance fields
.field blacklist mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

.field blacklist mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

.field blacklist mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V
    .registers 3
    .param p1, "remoteComposeState"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-direct {v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;-><init>()V

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 80
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    .line 90
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 91
    return-void
.end method

.method public static blacklist fromFile(Ljava/lang/String;Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 4
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "remoteComposeState"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 701
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    invoke-direct {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;-><init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V

    .line 702
    .local v0, "buffer":Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->read(Ljava/io/File;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V

    .line 703
    return-object v0
.end method

.method public static blacklist fromInputStream(Ljava/io/InputStream;Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 3
    .param p0, "inputStream"    # Ljava/io/InputStream;
    .param p1, "remoteComposeState"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    .line 715
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    invoke-direct {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;-><init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V

    .line 716
    .local v0, "buffer":Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    invoke-static {p0, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->read(Ljava/io/InputStream;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V

    .line 717
    return-object v0
.end method

.method public static blacklist packAnimation(FI[FFF)[F
    .registers 6
    .param p0, "duration"    # F
    .param p1, "type"    # I
    .param p2, "spec"    # [F
    .param p3, "initialValue"    # F
    .param p4, "wrap"    # F

    .line 1013
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/FloatAnimation;->packToFloatArray(FI[FFF)[F

    move-result-object v0

    return-object v0
.end method

.method static blacklist read(Ljava/io/File;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V
    .registers 3
    .param p0, "file"    # Ljava/io/File;
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 741
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 742
    .local v0, "fd":Ljava/io/FileInputStream;
    invoke-static {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->read(Ljava/io/InputStream;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V

    .line 743
    return-void
.end method

.method public static blacklist read(Ljava/io/InputStream;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V
    .registers 6
    .param p0, "fd"    # Ljava/io/InputStream;
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    .line 747
    :try_start_0
    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 748
    .local v0, "bytes":[B
    array-length v1, v0

    invoke-virtual {p1, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->reset(I)V

    .line 749
    iget-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    iget-object v1, v1, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->mBuffer:[B

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 750
    iget-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    array-length v2, v0

    iput v2, v1, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->mSize:I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    .line 754
    .end local v0    # "bytes":[B
    goto :goto_1b

    .line 751
    :catch_17
    move-exception v0

    .line 752
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 755
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1b
    return-void
.end method

.method private static blacklist readAllBytes(Ljava/io/InputStream;)[B
    .registers 5
    .param p0, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 758
    const v0, 0x8000

    new-array v0, v0, [B

    .line 759
    .local v0, "buff":[B
    const/4 v1, 0x0

    .line 761
    .local v1, "red":I
    :goto_6
    array-length v2, v0

    sub-int/2addr v2, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 762
    .local v2, "ret":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_17

    .line 763
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 764
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    return-object v3

    .line 766
    :cond_17
    add-int/2addr v1, v2

    .line 767
    array-length v3, v0

    if-ne v1, v3, :cond_22

    .line 768
    array-length v3, v0

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 770
    .end local v2    # "ret":I
    :cond_22
    goto :goto_6
.end method

.method static blacklist version()Ljava/lang/String;
    .registers 1

    .line 695
    const-string v0, "v1.0"

    return-object v0
.end method


# virtual methods
.method public varargs blacklist addAnimatedFloat([F)F
    .registers 6
    .param p1, "value"    # [F

    .line 883
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v0

    .line 884
    .local v0, "id":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, p1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I[F[F)V

    .line 885
    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->asNan(I)F

    move-result v1

    return v1
.end method

.method public blacklist addAnimatedFloat([F[F)F
    .registers 6
    .param p1, "value"    # [F
    .param p2, "animation"    # [F

    .line 896
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v0

    .line 897
    .local v0, "id":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1, v2, v0, p1, p2}, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I[F[F)V

    .line 898
    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->asNan(I)F

    move-result v1

    return v1
.end method

.method public blacklist addClickArea(ILjava/lang/String;FFFFLjava/lang/String;)V
    .registers 22
    .param p1, "id"    # I
    .param p2, "contentDescription"    # Ljava/lang/String;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "right"    # F
    .param p6, "bottom"    # F
    .param p7, "metadata"    # Ljava/lang/String;

    .line 222
    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p7

    const/4 v3, 0x0

    .line 223
    .local v3, "contentDescriptionId":I
    if-eqz v1, :cond_c

    .line 224
    invoke-virtual {p0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v3

    .line 226
    :cond_c
    const/4 v4, 0x0

    .line 227
    .local v4, "metadataId":I
    if-eqz v2, :cond_15

    .line 228
    invoke-virtual {p0, v2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v4

    move v13, v4

    goto :goto_16

    .line 227
    :cond_15
    move v13, v4

    .line 230
    .end local v4    # "metadataId":I
    .local v13, "metadataId":I
    :goto_16
    sget-object v4, Lcom/android/internal/widget/remotecompose/core/operations/ClickArea;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/ClickArea$Companion;

    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v6, p1

    move v7, v3

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move v12, v13

    invoke-virtual/range {v4 .. v12}, Lcom/android/internal/widget/remotecompose/core/operations/ClickArea$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIFFFFI)V

    .line 232
    return-void
.end method

.method public blacklist addClipPath(I)V
    .registers 4
    .param p1, "pathId"    # I

    .line 852
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/ClipPath;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/ClipPath$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/remotecompose/core/operations/ClipPath$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I)V

    .line 853
    return-void
.end method

.method public blacklist addClipRect(FFFF)V
    .registers 11
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 863
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 864
    return-void
.end method

.method public blacklist addColorExpression(FFF)S
    .registers 7
    .param p1, "hue"    # F
    .param p2, "sat"    # F
    .param p3, "value"    # F

    .line 973
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p2, p3}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IFFF)V

    .line 974
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 975
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 976
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 977
    return v1
.end method

.method public blacklist addColorExpression(IFFF)S
    .registers 12
    .param p1, "alpha"    # I
    .param p2, "hue"    # F
    .param p3, "sat"    # F
    .param p4, "value"    # F

    .line 990
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    move-object v0, v6

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IIFFF)V

    .line 991
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 992
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 993
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 994
    return v1
.end method

.method public blacklist addColorExpression(IIF)S
    .registers 11
    .param p1, "color1"    # I
    .param p2, "color2"    # I
    .param p3, "tween"    # F

    .line 909
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, v6

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IIIIF)V

    .line 910
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 911
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 912
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 913
    return v1
.end method

.method public blacklist addColorExpression(ISF)S
    .registers 11
    .param p1, "color1"    # I
    .param p2, "color2"    # S
    .param p3, "tween"    # F

    .line 941
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    const/4 v2, 0x2

    move-object v0, v6

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IIIIF)V

    .line 942
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 943
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 944
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 945
    return v1
.end method

.method public blacklist addColorExpression(SIF)S
    .registers 11
    .param p1, "color1"    # S
    .param p2, "color2"    # I
    .param p3, "tween"    # F

    .line 925
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    const/4 v2, 0x1

    move-object v0, v6

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IIIIF)V

    .line 926
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 927
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 928
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 929
    return v1
.end method

.method public blacklist addColorExpression(SSF)S
    .registers 11
    .param p1, "color1"    # S
    .param p2, "color2"    # S
    .param p3, "tween"    # F

    .line 957
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;

    const/4 v1, 0x0

    const/4 v2, 0x3

    move-object v0, v6

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;-><init>(IIIIF)V

    .line 958
    .local v0, "c":Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    int-to-short v1, v1

    .line 959
    .local v1, "id":S
    iput v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->mId:I

    .line 960
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/ColorExpression;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 961
    return v1
.end method

.method public blacklist addDrawArc(FFFFFF)V
    .registers 15
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F
    .param p5, "startAngle"    # F
    .param p6, "sweepAngle"    # F

    .line 284
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFFFF)V

    .line 285
    return-void
.end method

.method public blacklist addDrawBitmap(Ljava/lang/Object;FFFFLjava/lang/String;)V
    .registers 28
    .param p1, "image"    # Ljava/lang/Object;
    .param p2, "left"    # F
    .param p3, "top"    # F
    .param p4, "right"    # F
    .param p5, "bottom"    # F
    .param p6, "contentDescription"    # Ljava/lang/String;

    .line 301
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p6

    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v3, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v3

    .line 302
    .local v3, "imageId":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_32

    .line 303
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v4, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v3

    .line 304
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    invoke-interface {v4, v1}, Lcom/android/internal/widget/remotecompose/core/Platform;->imageToByteArray(Ljava/lang/Object;)[B

    move-result-object v4

    .line 305
    .local v4, "data":[B
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    invoke-interface {v5, v1}, Lcom/android/internal/widget/remotecompose/core/Platform;->getImageWidth(Ljava/lang/Object;)I

    move-result v11

    .line 306
    .local v11, "imageWidth":I
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    invoke-interface {v5, v1}, Lcom/android/internal/widget/remotecompose/core/Platform;->getImageHeight(Ljava/lang/Object;)I

    move-result v12

    .line 308
    .local v12, "imageHeight":I
    sget-object v5, Lcom/android/internal/widget/remotecompose/core/operations/BitmapData;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/BitmapData$Companion;

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v7, v3

    move v8, v11

    move v9, v12

    move-object v10, v4

    invoke-virtual/range {v5 .. v10}, Lcom/android/internal/widget/remotecompose/core/operations/BitmapData$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;III[B)V

    .line 310
    .end local v4    # "data":[B
    .end local v11    # "imageWidth":I
    .end local v12    # "imageHeight":I
    :cond_32
    const/4 v4, 0x0

    .line 311
    .local v4, "contentDescriptionId":I
    if-eqz v2, :cond_39

    .line 312
    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v4

    .line 314
    :cond_39
    sget-object v13, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;

    iget-object v14, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v15, v3

    move/from16 v16, p2

    move/from16 v17, p3

    move/from16 v18, p4

    move/from16 v19, p5

    move/from16 v20, v4

    invoke-virtual/range {v13 .. v20}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFFFFI)V

    .line 317
    return-void
.end method

.method public blacklist addDrawCircle(FFF)V
    .registers 6
    .param p1, "centerX"    # F
    .param p2, "centerY"    # F
    .param p3, "radius"    # F

    .line 328
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawCircle;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFF)V

    .line 329
    return-void
.end method

.method public blacklist addDrawLine(FFFF)V
    .registers 11
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 341
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 342
    return-void
.end method

.method public blacklist addDrawOval(FFFF)V
    .registers 11
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 353
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 354
    return-void
.end method

.method public blacklist addDrawPath(I)V
    .registers 4
    .param p1, "pathId"    # I

    .line 378
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawPath;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawPath$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawPath$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I)V

    .line 379
    return-void
.end method

.method public blacklist addDrawPath(Ljava/lang/Object;)V
    .registers 4
    .param p1, "path"    # Ljava/lang/Object;

    .line 365
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v0

    .line 366
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    .line 367
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addPathData(Ljava/lang/Object;)I

    move-result v0

    .line 369
    :cond_d
    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addDrawPath(I)V

    .line 370
    return-void
.end method

.method public blacklist addDrawRect(FFFF)V
    .registers 11
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 390
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRect;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 391
    return-void
.end method

.method public blacklist addDrawRoundRect(FFFFFF)V
    .registers 15
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F
    .param p5, "radiusX"    # F
    .param p6, "radiusY"    # F

    .line 405
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFFFF)V

    .line 406
    return-void
.end method

.method public blacklist addDrawTextOnPath(Ljava/lang/String;Ljava/lang/Object;FF)V
    .registers 13
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/Object;
    .param p3, "hOffset"    # F
    .param p4, "vOffset"    # F

    .line 417
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v0

    .line 418
    .local v0, "pathId":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    .line 419
    invoke-virtual {p0, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addPathData(Ljava/lang/Object;)I

    move-result v0

    .line 421
    :cond_d
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v7

    .line 422
    .local v7, "textId":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextOnPath;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawTextOnPath$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v3, v7

    move v4, v0

    move v5, p3

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextOnPath$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIFF)V

    .line 423
    return-void
.end method

.method public blacklist addDrawTextRun(IIIIIFFZ)V
    .registers 20
    .param p1, "textId"    # I
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "contextStart"    # I
    .param p5, "contextEnd"    # I
    .param p6, "x"    # F
    .param p7, "y"    # F
    .param p8, "rtl"    # Z

    .line 473
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawText;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawText$Companion;

    move-object v10, p0

    iget-object v1, v10, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v0 .. v9}, Lcom/android/internal/widget/remotecompose/core/operations/DrawText$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIIIIFFZ)V

    .line 476
    return-void
.end method

.method public blacklist addDrawTextRun(Ljava/lang/String;IIIIFFZ)V
    .registers 21
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "contextStart"    # I
    .param p5, "contextEnd"    # I
    .param p6, "x"    # F
    .param p7, "y"    # F
    .param p8, "rtl"    # Z

    .line 446
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v10

    .line 447
    .local v10, "textId":I
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawText;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawText$Companion;

    move-object v11, p0

    iget-object v1, v11, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, v10

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v0 .. v9}, Lcom/android/internal/widget/remotecompose/core/operations/DrawText$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIIIIFFZ)V

    .line 450
    return-void
.end method

.method public blacklist addDrawTweenPath(IIFFF)V
    .registers 13
    .param p1, "path1Id"    # I
    .param p2, "path2Id"    # I
    .param p3, "tween"    # F
    .param p4, "start"    # F
    .param p5, "stop"    # F

    .line 641
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawTweenPath;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawTweenPath$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/widget/remotecompose/core/operations/DrawTweenPath$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIFFF)V

    .line 644
    return-void
.end method

.method public blacklist addDrawTweenPath(Ljava/lang/Object;Ljava/lang/Object;FFF)V
    .registers 14
    .param p1, "path1"    # Ljava/lang/Object;
    .param p2, "path2"    # Ljava/lang/Object;
    .param p3, "tween"    # F
    .param p4, "start"    # F
    .param p5, "stop"    # F

    .line 616
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v0

    .line 617
    .local v0, "path1Id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    .line 618
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addPathData(Ljava/lang/Object;)I

    move-result v0

    .line 620
    :cond_d
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v2, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v2

    .line 621
    .local v2, "path2Id":I
    if-ne v2, v1, :cond_1b

    .line 622
    invoke-virtual {p0, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addPathData(Ljava/lang/Object;)I

    move-result v2

    move v1, v2

    goto :goto_1c

    .line 621
    :cond_1b
    move v1, v2

    .line 624
    .end local v2    # "path2Id":I
    .local v1, "path2Id":I
    :goto_1c
    move-object v2, p0

    move v3, v0

    move v4, v1

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addDrawTweenPath(IIFFF)V

    .line 625
    return-void
.end method

.method public blacklist addFloat(F)F
    .registers 5
    .param p1, "value"    # F

    .line 872
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cacheFloat(F)I

    move-result v0

    .line 873
    .local v0, "id":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/FloatConstant;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/FloatConstant$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1, v2, v0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/FloatConstant$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IF)V

    .line 874
    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->asNan(I)F

    move-result v1

    return v1
.end method

.method public blacklist addMatrixRestore()V
    .registers 3

    .line 789
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 790
    return-void
.end method

.method public blacklist addMatrixRotate(FFF)V
    .registers 6
    .param p1, "angle"    # F
    .param p2, "centerX"    # F
    .param p3, "centerY"    # F

    .line 812
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRotate;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFF)V

    .line 813
    return-void
.end method

.method public blacklist addMatrixSave()V
    .registers 3

    .line 801
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 802
    return-void
.end method

.method public blacklist addMatrixScale(FF)V
    .registers 9
    .param p1, "scaleX"    # F
    .param p2, "scaleY"    # F

    .line 832
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixScale;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/high16 v5, 0x7fc00000    # Float.NaN

    move v2, p1

    move v3, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 833
    return-void
.end method

.method public blacklist addMatrixScale(FFFF)V
    .registers 11
    .param p1, "scaleX"    # F
    .param p2, "scaleY"    # F
    .param p3, "centerX"    # F
    .param p4, "centerY"    # F

    .line 844
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixScale;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 845
    return-void
.end method

.method public blacklist addMatrixSkew(FF)V
    .registers 5
    .param p1, "skewX"    # F
    .param p2, "skewY"    # F

    .line 780
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FF)V

    .line 781
    return-void
.end method

.method public blacklist addMatrixTranslate(FF)V
    .registers 5
    .param p1, "dx"    # F
    .param p2, "dy"    # F

    .line 822
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixTranslate;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase2$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase2$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FF)V

    .line 823
    return-void
.end method

.method public blacklist addPaint(Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;)V
    .registers 4
    .param p1, "paint"    # Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;

    .line 664
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/PaintData;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/PaintData$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/remotecompose/core/operations/PaintData$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;)V

    .line 665
    return-void
.end method

.method public blacklist addPathData(Ljava/lang/Object;)I
    .registers 6
    .param p1, "path"    # Ljava/lang/Object;

    .line 653
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    invoke-interface {v0, p1}, Lcom/android/internal/widget/remotecompose/core/Platform;->pathToFloatArray(Ljava/lang/Object;)[F

    move-result-object v0

    .line 654
    .local v0, "pathData":[F
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    .line 655
    .local v1, "id":I
    sget-object v2, Lcom/android/internal/widget/remotecompose/core/operations/PathData;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/PathData$Companion;

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v2, v3, v1, v0}, Lcom/android/internal/widget/remotecompose/core/operations/PathData$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I[F)V

    .line 656
    return v1
.end method

.method public blacklist addText(Ljava/lang/String;)I
    .registers 5
    .param p1, "text"    # Ljava/lang/String;

    .line 194
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v0

    .line 195
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_16

    .line 196
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v0

    .line 197
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/TextData;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/TextData$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1, v2, v0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/TextData$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;ILjava/lang/String;)V

    .line 199
    :cond_16
    return v0
.end method

.method blacklist copy()Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 4

    .line 684
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 685
    .local v0, "operations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->inflateFromBuffer(Ljava/util/ArrayList;)V

    .line 686
    new-instance v1, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-direct {v1, v2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;-><init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V

    .line 687
    .local v1, "buffer":Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    invoke-virtual {p0, v0, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->copyFromOperations(Ljava/util/ArrayList;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    move-result-object v2

    return-object v2
.end method

.method blacklist copyFromOperations(Ljava/util/ArrayList;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 6
    .param p2, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;",
            "Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;",
            ")",
            "Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;"
        }
    .end annotation

    .line 723
    .local p1, "operations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/Operation;

    .line 724
    .local v1, "operation":Lcom/android/internal/widget/remotecompose/core/Operation;
    iget-object v2, p2, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-interface {v1, v2}, Lcom/android/internal/widget/remotecompose/core/Operation;->write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 725
    .end local v1    # "operation":Lcom/android/internal/widget/remotecompose/core/Operation;
    goto :goto_4

    .line 726
    :cond_16
    return-object p2
.end method

.method public blacklist createTextFromFloat(FSSI)I
    .registers 14
    .param p1, "value"    # F
    .param p2, "digitsBefore"    # S
    .param p3, "digitsAfter"    # S
    .param p4, "flags"    # I

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 555
    .local v0, "placeHolder":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v1

    .line 556
    .local v1, "id":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_42

    .line 557
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v2, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v1

    .line 560
    :cond_42
    sget-object v2, Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat$Companion;

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v4, v1

    move v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    invoke-virtual/range {v2 .. v8}, Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFSSI)V

    .line 562
    return v1
.end method

.method public blacklist createTextId(Ljava/lang/String;)I
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 520
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist drawBitmap(Ljava/lang/Object;IIIIIIIIIILjava/lang/String;)V
    .registers 32
    .param p1, "image"    # Ljava/lang/Object;
    .param p2, "imageWidth"    # I
    .param p3, "imageHeight"    # I
    .param p4, "srcLeft"    # I
    .param p5, "srcTop"    # I
    .param p6, "srcRight"    # I
    .param p7, "srcBottom"    # I
    .param p8, "dstLeft"    # I
    .param p9, "dstTop"    # I
    .param p10, "dstRight"    # I
    .param p11, "dstBottom"    # I
    .param p12, "contentDescription"    # Ljava/lang/String;

    .line 171
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p12

    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v3, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->dataGetId(Ljava/lang/Object;)I

    move-result v3

    .line 172
    .local v3, "imageId":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_28

    .line 173
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v4, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->cache(Ljava/lang/Object;)I

    move-result v3

    .line 174
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    invoke-interface {v4, v1}, Lcom/android/internal/widget/remotecompose/core/Platform;->imageToByteArray(Ljava/lang/Object;)[B

    move-result-object v4

    .line 175
    .local v4, "data":[B
    sget-object v5, Lcom/android/internal/widget/remotecompose/core/operations/BitmapData;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/BitmapData$Companion;

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v7, v3

    move/from16 v8, p2

    move/from16 v9, p3

    move-object v10, v4

    invoke-virtual/range {v5 .. v10}, Lcom/android/internal/widget/remotecompose/core/operations/BitmapData$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;III[B)V

    .line 177
    .end local v4    # "data":[B
    :cond_28
    const/4 v4, 0x0

    .line 178
    .local v4, "contentDescriptionId":I
    if-eqz v2, :cond_2f

    .line 179
    invoke-virtual {v0, v2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v4

    .line 181
    :cond_2f
    sget-object v7, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmapInt;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmapInt$Companion;

    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v9, v3

    move/from16 v10, p4

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v13, p7

    move/from16 v14, p8

    move/from16 v15, p9

    move/from16 v16, p10

    move/from16 v17, p11

    move/from16 v18, v4

    invoke-virtual/range {v7 .. v18}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmapInt$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIIIIIIIII)V

    .line 185
    return-void
.end method

.method public blacklist drawTextAnchored(IFFFFI)V
    .registers 15
    .param p1, "textId"    # I
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "panX"    # F
    .param p5, "panY"    # F
    .param p6, "flags"    # I

    .line 593
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFFFFI)V

    .line 598
    return-void
.end method

.method public blacklist drawTextAnchored(Ljava/lang/String;FFFFI)V
    .registers 16
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "panX"    # F
    .param p5, "panY"    # F
    .param p6, "flags"    # I

    .line 505
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v8

    .line 506
    .local v8, "textId":I
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, v8

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawTextAnchored$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFFFFI)V

    .line 511
    return-void
.end method

.method public blacklist fromFile(Ljava/io/File;Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .registers 4
    .param p1, "file"    # Ljava/io/File;
    .param p2, "remoteComposeState"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;

    invoke-direct {v0, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;-><init>(Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;)V

    .line 709
    .local v0, "buffer":Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    invoke-static {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->read(Ljava/io/File;Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;)V

    .line 710
    return-object v0
.end method

.method public blacklist getBuffer()Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    return-object v0
.end method

.method public blacklist getPlatform()Lcom/android/internal/widget/remotecompose/core/Platform;
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    return-object v0
.end method

.method public blacklist header(IILjava/lang/String;)V
    .registers 10
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "contentDescription"    # Ljava/lang/String;

    .line 148
    const-wide/16 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->header(IILjava/lang/String;J)V

    .line 149
    return-void
.end method

.method public blacklist header(IILjava/lang/String;J)V
    .registers 12
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "contentDescription"    # Ljava/lang/String;
    .param p4, "capabilities"    # J

    .line 132
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/Header;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/Header$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/Header$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIJ)V

    .line 133
    const/4 v0, 0x0

    .line 134
    .local v0, "contentDescriptionId":I
    if-eqz p3, :cond_18

    .line 135
    invoke-virtual {p0, p3}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v0

    .line 136
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1, v2, v0}, Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I)V

    .line 138
    :cond_18
    return-void
.end method

.method public blacklist inflateFromBuffer(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;)V"
        }
    .end annotation

    .line 669
    .local p1, "operations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->setIndex(I)V

    .line 670
    :goto_6
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->available()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 671
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readByte()I

    move-result v0

    .line 675
    .local v0, "opId":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/Operations;->map:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/widget/remotecompose/core/CompanionOperation;

    .line 676
    .local v1, "operation":Lcom/android/internal/widget/remotecompose/core/CompanionOperation;
    if-eqz v1, :cond_24

    .line 679
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-interface {v1, v2, p1}, Lcom/android/internal/widget/remotecompose/core/CompanionOperation;->read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V

    .line 680
    .end local v0    # "opId":I
    .end local v1    # "operation":Lcom/android/internal/widget/remotecompose/core/CompanionOperation;
    goto :goto_6

    .line 677
    .restart local v0    # "opId":I
    .restart local v1    # "operation":Lcom/android/internal/widget/remotecompose/core/CompanionOperation;
    :cond_24
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown operation encountered "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 681
    .end local v0    # "opId":I
    .end local v1    # "operation":Lcom/android/internal/widget/remotecompose/core/CompanionOperation;
    :cond_3d
    return-void
.end method

.method public blacklist reset(I)V
    .registers 3
    .param p1, "expectedSize"    # I

    .line 99
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->reset(I)V

    .line 100
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mRemoteComposeState:Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;

    invoke-virtual {v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeState;->reset()V

    .line 101
    return-void
.end method

.method public blacklist setBuffer(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 2
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 116
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 117
    return-void
.end method

.method public blacklist setPlatform(Lcom/android/internal/widget/remotecompose/core/Platform;)V
    .registers 2
    .param p1, "platform"    # Lcom/android/internal/widget/remotecompose/core/Platform;

    .line 108
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mPlatform:Lcom/android/internal/widget/remotecompose/core/Platform;

    .line 109
    return-void
.end method

.method public blacklist setRootContentBehavior(IIII)V
    .registers 11
    .param p1, "scroll"    # I
    .param p2, "alignment"    # I
    .param p3, "sizing"    # I
    .param p4, "mode"    # I

    .line 254
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/RootContentBehavior;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/RootContentBehavior$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/RootContentBehavior$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IIII)V

    .line 255
    return-void
.end method

.method public blacklist setTheme(I)V
    .registers 4
    .param p1, "theme"    # I

    .line 691
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/Theme;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/Theme$Companion;

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/remotecompose/core/operations/Theme$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I)V

    .line 692
    return-void
.end method

.method public blacklist textMerge(II)I
    .registers 6
    .param p1, "id1"    # I
    .param p2, "id2"    # I

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->addText(Ljava/lang/String;)I

    move-result v0

    .line 531
    .local v0, "textId":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/TextMerge;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/TextMerge$Companion;

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1, v2, v0, p1, p2}, Lcom/android/internal/widget/remotecompose/core/operations/TextMerge$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;III)V

    .line 532
    return v0
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;Ljava/io/File;)V
    .registers 7
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;
    .param p2, "file"    # Ljava/io/File;

    .line 731
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 732
    .local v0, "fd":Ljava/io/FileOutputStream;
    iget-object v1, p1, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->getBuffer()[B

    move-result-object v1

    iget-object v2, p1, Lcom/android/internal/widget/remotecompose/core/RemoteComposeBuffer;->mBuffer:Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    invoke-virtual {v2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->getSize()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V

    .line 733
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 734
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 737
    .end local v0    # "fd":Ljava/io/FileOutputStream;
    goto :goto_20

    .line 735
    :catch_1c
    move-exception v0

    .line 736
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 738
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_20
    return-void
.end method
