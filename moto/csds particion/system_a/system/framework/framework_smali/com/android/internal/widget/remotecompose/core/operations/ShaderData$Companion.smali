.class public Lcom/android/internal/widget/remotecompose/core/operations/ShaderData$Companion;
.super Ljava/lang/Object;
.source "ShaderData.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/ShaderData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/ShaderData$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/ShaderData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IILjava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 16
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "shaderID"    # I
    .param p3, "shaderTextId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/widget/remotecompose/core/WireBuffer;",
            "II",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[F>;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[I>;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 203
    .local p4, "floatMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[F>;"
    .local p5, "intMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[I>;"
    .local p6, "bitmapMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 204
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 206
    invoke-virtual {p1, p3}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 207
    const/4 v0, 0x0

    if-nez p4, :cond_10

    move v1, v0

    goto :goto_14

    :cond_10
    invoke-virtual {p4}, Ljava/util/HashMap;->size()I

    move-result v1

    .line 208
    .local v1, "floatSize":I
    :goto_14
    if-nez p5, :cond_18

    move v2, v0

    goto :goto_1c

    :cond_18
    invoke-virtual {p5}, Ljava/util/HashMap;->size()I

    move-result v2

    .line 209
    .local v2, "intSize":I
    :goto_1c
    if-nez p6, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {p6}, Ljava/util/HashMap;->size()I

    move-result v0

    .line 210
    .local v0, "bitmapSize":I
    :goto_23
    shl-int/lit8 v3, v2, 0x8

    or-int/2addr v3, v1

    shl-int/lit8 v4, v0, 0x10

    or-int/2addr v3, v4

    .line 211
    .local v3, "sizes":I
    invoke-virtual {p1, v3}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 213
    if-lez v1, :cond_5c

    .line 215
    invoke-virtual {p4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_36
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 216
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {p1, v5}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeUTF8(Ljava/lang/String;)V

    .line 217
    invoke-virtual {p4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 218
    .local v6, "values":[F
    array-length v7, v6

    invoke-virtual {p1, v7}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 220
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_50
    array-length v8, v6

    if-ge v7, v8, :cond_5b

    .line 221
    aget v8, v6, v7

    invoke-virtual {p1, v8}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 220
    add-int/lit8 v7, v7, 0x1

    goto :goto_50

    .line 223
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "values":[F
    .end local v7    # "i":I
    :cond_5b
    goto :goto_36

    .line 226
    :cond_5c
    if-lez v2, :cond_8c

    .line 227
    invoke-virtual {p5}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_66
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 228
    .restart local v5    # "name":Ljava/lang/String;
    invoke-virtual {p1, v5}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeUTF8(Ljava/lang/String;)V

    .line 229
    invoke-virtual {p5, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    .line 230
    .local v6, "values":[I
    array-length v7, v6

    invoke-virtual {p1, v7}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 231
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_80
    array-length v8, v6

    if-ge v7, v8, :cond_8b

    .line 232
    aget v8, v6, v7

    invoke-virtual {p1, v8}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 231
    add-int/lit8 v7, v7, 0x1

    goto :goto_80

    .line 234
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "values":[I
    .end local v7    # "i":I
    :cond_8b
    goto :goto_66

    .line 236
    :cond_8c
    if-lez v0, :cond_b3

    .line 237
    invoke-virtual {p6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_96
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 238
    .restart local v5    # "name":Ljava/lang/String;
    invoke-virtual {p1, v5}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeUTF8(Ljava/lang/String;)V

    .line 239
    invoke-virtual {p6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 240
    .local v6, "value":I
    invoke-virtual {p1, v6}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 241
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "value":I
    goto :goto_96

    .line 243
    :cond_b3
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 187
    const/16 v0, 0x2d

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 182
    const-string v0, "BitmapData"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 19
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/widget/remotecompose/core/WireBuffer;",
            "Ljava/util/List<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;)V"
        }
    .end annotation

    .line 247
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v6

    .line 248
    .local v6, "shaderID":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v7

    .line 249
    .local v7, "shaderTextId":I
    const/4 v0, 0x0

    .line 250
    .local v0, "floatMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[F>;"
    const/4 v1, 0x0

    .line 251
    .local v1, "intMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[I>;"
    const/4 v2, 0x0

    .line 253
    .local v2, "bitmapMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v8

    .line 255
    .local v8, "sizes":I
    and-int/lit16 v9, v8, 0xff

    .line 256
    .local v9, "floatMapSize":I
    if-lez v9, :cond_3a

    .line 257
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    move-object v0, v3

    .line 258
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1a
    if-ge v3, v9, :cond_38

    .line 259
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readUTF8()Ljava/lang/String;

    move-result-object v4

    .line 260
    .local v4, "name":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v5

    .line 261
    .local v5, "len":I
    new-array v10, v5, [F

    .line 263
    .local v10, "val":[F
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_27
    if-ge v11, v5, :cond_32

    .line 264
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v12

    aput v12, v10, v11

    .line 263
    add-int/lit8 v11, v11, 0x1

    goto :goto_27

    .line 267
    .end local v11    # "j":I
    :cond_32
    invoke-virtual {v0, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "len":I
    .end local v10    # "val":[F
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_38
    move-object v10, v0

    goto :goto_3b

    .line 256
    .end local v3    # "i":I
    :cond_3a
    move-object v10, v0

    .line 270
    .end local v0    # "floatMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[F>;"
    .local v10, "floatMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[F>;"
    :goto_3b
    shr-int/lit8 v0, v8, 0x8

    and-int/lit16 v11, v0, 0xff

    .line 272
    .local v11, "intMapSize":I
    if-lez v11, :cond_68

    .line 274
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v1, v0

    .line 275
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_48
    if-ge v0, v11, :cond_66

    .line 276
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readUTF8()Ljava/lang/String;

    move-result-object v3

    .line 277
    .local v3, "name":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v4

    .line 278
    .local v4, "len":I
    new-array v5, v4, [I

    .line 279
    .local v5, "val":[I
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_55
    if-ge v12, v4, :cond_60

    .line 280
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v13

    aput v13, v5, v12

    .line 279
    add-int/lit8 v12, v12, 0x1

    goto :goto_55

    .line 282
    .end local v12    # "j":I
    :cond_60
    invoke-virtual {v1, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "len":I
    .end local v5    # "val":[I
    add-int/lit8 v0, v0, 0x1

    goto :goto_48

    :cond_66
    move-object v12, v1

    goto :goto_69

    .line 272
    .end local v0    # "i":I
    :cond_68
    move-object v12, v1

    .line 285
    .end local v1    # "intMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[I>;"
    .local v12, "intMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[I>;"
    :goto_69
    shr-int/lit8 v0, v8, 0x10

    and-int/lit16 v13, v0, 0xff

    .line 287
    .local v13, "bitmapMapSize":I
    if-lez v13, :cond_8c

    .line 288
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v2, v0

    .line 289
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_76
    if-ge v0, v13, :cond_8a

    .line 290
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readUTF8()Ljava/lang/String;

    move-result-object v1

    .line 291
    .local v1, "name":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v3

    .line 292
    .local v3, "val":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    .end local v1    # "name":Ljava/lang/String;
    .end local v3    # "val":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_76

    :cond_8a
    move-object v14, v2

    goto :goto_8d

    .line 287
    .end local v0    # "i":I
    :cond_8c
    move-object v14, v2

    .line 295
    .end local v2    # "bitmapMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v14, "bitmapMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    :goto_8d
    new-instance v15, Lcom/android/internal/widget/remotecompose/core/operations/ShaderData;

    move-object v0, v15

    move v1, v6

    move v2, v7

    move-object v3, v10

    move-object v4, v12

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/ShaderData;-><init>(IILjava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V

    move-object/from16 v0, p2

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 297
    return-void
.end method
