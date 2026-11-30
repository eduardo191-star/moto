.class public final Landroid/icu/impl/coll/CollationCompare;
.super Ljava/lang/Object;
.source "CollationCompare.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 22
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist compareUpToQuaternary(Landroid/icu/impl/coll/CollationIterator;Landroid/icu/impl/coll/CollationIterator;Landroid/icu/impl/coll/CollationSettings;)I
    .registers 39
    .param p0, "left"    # Landroid/icu/impl/coll/CollationIterator;
    .param p1, "right"    # Landroid/icu/impl/coll/CollationIterator;
    .param p2, "settings"    # Landroid/icu/impl/coll/CollationSettings;

    .line 25
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v2, Landroid/icu/impl/coll/CollationSettings;->options:I

    .line 27
    .local v3, "options":I
    and-int/lit8 v4, v3, 0xc

    const-wide/16 v5, 0x1

    if-nez v4, :cond_11

    .line 28
    const-wide/16 v7, 0x0

    .local v7, "variableTop":J
    goto :goto_14

    .line 31
    .end local v7    # "variableTop":J
    :cond_11
    iget-wide v7, v2, Landroid/icu/impl/coll/CollationSettings;->variableTop:J

    add-long/2addr v7, v5

    .line 33
    .restart local v7    # "variableTop":J
    :goto_14
    const/4 v4, 0x0

    .line 40
    .local v4, "anyVariable":Z
    :goto_15
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v9

    .line 41
    .local v9, "ce":J
    const/16 v11, 0x20

    ushr-long v12, v9, v11

    .line 42
    .local v12, "leftPrimary":J
    cmp-long v14, v12, v7

    const-wide v15, -0x100000000L

    const-wide/32 v17, 0x2000000

    if-gez v14, :cond_4b

    cmp-long v14, v12, v17

    if-lez v14, :cond_4b

    .line 45
    const/4 v4, 0x1

    .line 48
    :cond_2e
    and-long v5, v9, v15

    invoke-virtual {v0, v5, v6}, Landroid/icu/impl/coll/CollationIterator;->setCurrentCE(J)V

    .line 50
    :goto_33
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v9

    .line 51
    ushr-long v12, v9, v11

    .line 52
    const-wide/16 v5, 0x0

    cmp-long v14, v12, v5

    if-nez v14, :cond_43

    .line 53
    invoke-virtual {v0, v5, v6}, Landroid/icu/impl/coll/CollationIterator;->setCurrentCE(J)V

    goto :goto_33

    .line 58
    :cond_43
    cmp-long v5, v12, v7

    if-gez v5, :cond_4b

    cmp-long v5, v12, v17

    if-gtz v5, :cond_2e

    .line 60
    .end local v9    # "ce":J
    :cond_4b
    const-wide/16 v5, 0x0

    cmp-long v9, v12, v5

    if-eqz v9, :cond_34c

    .line 64
    :goto_51
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v5

    .line 65
    .local v5, "ce":J
    ushr-long v9, v5, v11

    .line 66
    .local v9, "rightPrimary":J
    cmp-long v14, v9, v7

    if-gez v14, :cond_87

    cmp-long v14, v9, v17

    if-lez v14, :cond_87

    .line 69
    const/4 v4, 0x1

    .line 72
    :goto_60
    move-wide/from16 v23, v12

    .end local v12    # "leftPrimary":J
    .local v23, "leftPrimary":J
    and-long v11, v5, v15

    invoke-virtual {v1, v11, v12}, Landroid/icu/impl/coll/CollationIterator;->setCurrentCE(J)V

    .line 74
    :goto_67
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v5

    .line 75
    const/16 v11, 0x20

    ushr-long v9, v5, v11

    .line 76
    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-nez v13, :cond_79

    .line 77
    invoke-virtual {v1, v11, v12}, Landroid/icu/impl/coll/CollationIterator;->setCurrentCE(J)V

    goto :goto_67

    .line 82
    :cond_79
    cmp-long v11, v9, v7

    if-gez v11, :cond_89

    cmp-long v11, v9, v17

    if-gtz v11, :cond_82

    goto :goto_89

    :cond_82
    move-wide/from16 v12, v23

    const/16 v11, 0x20

    goto :goto_60

    .line 66
    .end local v23    # "leftPrimary":J
    .restart local v12    # "leftPrimary":J
    :cond_87
    move-wide/from16 v23, v12

    .line 84
    .end local v5    # "ce":J
    .end local v12    # "leftPrimary":J
    .restart local v23    # "leftPrimary":J
    :cond_89
    :goto_89
    const-wide/16 v5, 0x0

    cmp-long v11, v9, v5

    if-eqz v11, :cond_33e

    .line 86
    cmp-long v5, v23, v9

    const/4 v11, 0x1

    if-eqz v5, :cond_af

    .line 88
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/coll/CollationSettings;->hasReordering()Z

    move-result v5

    if-eqz v5, :cond_a5

    .line 89
    move-wide/from16 v12, v23

    .end local v23    # "leftPrimary":J
    .restart local v12    # "leftPrimary":J
    invoke-virtual {v2, v12, v13}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v12

    .line 90
    invoke-virtual {v2, v9, v10}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v9

    goto :goto_a7

    .line 88
    .end local v12    # "leftPrimary":J
    .restart local v23    # "leftPrimary":J
    :cond_a5
    move-wide/from16 v12, v23

    .line 92
    .end local v23    # "leftPrimary":J
    .restart local v12    # "leftPrimary":J
    :goto_a7
    cmp-long v5, v12, v9

    if-gez v5, :cond_ad

    const/4 v6, -0x1

    goto :goto_ae

    :cond_ad
    move v6, v11

    :goto_ae
    return v6

    .line 94
    .end local v12    # "leftPrimary":J
    .restart local v23    # "leftPrimary":J
    :cond_af
    move-wide/from16 v12, v23

    .end local v23    # "leftPrimary":J
    .restart local v12    # "leftPrimary":J
    const-wide/16 v15, 0x1

    cmp-long v5, v12, v15

    if-nez v5, :cond_336

    .line 95
    nop

    .line 102
    .end local v9    # "rightPrimary":J
    .end local v12    # "leftPrimary":J
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v5

    const/16 v15, 0x100

    if-lt v5, v11, :cond_18e

    .line 103
    and-int/lit16 v5, v3, 0x800

    if-nez v5, :cond_f8

    .line 104
    const/4 v5, 0x0

    .line 105
    .local v5, "leftIndex":I
    const/4 v9, 0x0

    .line 109
    .local v9, "rightIndex":I
    :goto_c6
    add-int/lit8 v10, v5, 0x1

    .end local v5    # "leftIndex":I
    .local v10, "leftIndex":I
    invoke-virtual {v0, v5}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v12

    long-to-int v5, v12

    ushr-int/lit8 v5, v5, 0x10

    .line 110
    .local v5, "leftSecondary":I
    if-eqz v5, :cond_f4

    .line 114
    :goto_d1
    add-int/lit8 v12, v9, 0x1

    move-wide/from16 v23, v7

    .end local v7    # "variableTop":J
    .end local v9    # "rightIndex":I
    .local v12, "rightIndex":I
    .local v23, "variableTop":J
    invoke-virtual {v1, v9}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v6

    long-to-int v6, v6

    ushr-int/lit8 v6, v6, 0x10

    .line 115
    .local v6, "rightSecondary":I
    if-eqz v6, :cond_f0

    .line 117
    if-eq v5, v6, :cond_e6

    .line 118
    if-ge v5, v6, :cond_e4

    const/4 v8, -0x1

    goto :goto_e5

    :cond_e4
    move v8, v11

    :goto_e5
    return v8

    .line 120
    :cond_e6
    if-ne v5, v15, :cond_eb

    .line 121
    nop

    .line 124
    .end local v5    # "leftSecondary":I
    .end local v6    # "rightSecondary":I
    .end local v10    # "leftIndex":I
    .end local v12    # "rightIndex":I
    goto/16 :goto_190

    .line 123
    .restart local v10    # "leftIndex":I
    .restart local v12    # "rightIndex":I
    :cond_eb
    move v5, v10

    move v9, v12

    move-wide/from16 v7, v23

    goto :goto_c6

    .line 115
    .restart local v5    # "leftSecondary":I
    .restart local v6    # "rightSecondary":I
    :cond_f0
    move v9, v12

    move-wide/from16 v7, v23

    goto :goto_d1

    .line 110
    .end local v6    # "rightSecondary":I
    .end local v12    # "rightIndex":I
    .end local v23    # "variableTop":J
    .restart local v7    # "variableTop":J
    .restart local v9    # "rightIndex":I
    :cond_f4
    move-wide/from16 v23, v7

    .end local v7    # "variableTop":J
    .restart local v23    # "variableTop":J
    move v5, v10

    goto :goto_c6

    .line 127
    .end local v5    # "leftSecondary":I
    .end local v9    # "rightIndex":I
    .end local v10    # "leftIndex":I
    .end local v23    # "variableTop":J
    .restart local v7    # "variableTop":J
    :cond_f8
    move-wide/from16 v23, v7

    .end local v7    # "variableTop":J
    .restart local v23    # "variableTop":J
    const/4 v5, 0x0

    .line 128
    .local v5, "leftStart":I
    const/4 v6, 0x0

    .line 132
    .local v6, "rightStart":I
    :goto_fc
    move v7, v5

    .line 133
    .local v7, "leftLimit":I
    :goto_fd
    invoke-virtual {v0, v7}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v9

    const/16 v12, 0x20

    ushr-long/2addr v9, v12

    move-wide v12, v9

    .local v12, "p":J
    cmp-long v9, v9, v17

    if-gtz v9, :cond_187

    const-wide/16 v9, 0x0

    cmp-long v16, v12, v9

    if-nez v16, :cond_111

    goto/16 :goto_187

    .line 137
    :cond_111
    move v9, v6

    .line 138
    .local v9, "rightLimit":I
    :goto_112
    invoke-virtual {v1, v9}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v25

    const/16 v10, 0x20

    ushr-long v25, v25, v10

    move-wide/from16 v12, v25

    cmp-long v10, v25, v17

    if-gtz v10, :cond_17d

    const-wide/16 v21, 0x0

    cmp-long v10, v12, v21

    if-nez v10, :cond_129

    move-wide/from16 v28, v12

    goto :goto_17f

    .line 144
    :cond_129
    move v10, v7

    .line 145
    .restart local v10    # "leftIndex":I
    move/from16 v16, v9

    .line 147
    .local v16, "rightIndex":I
    :goto_12c
    const/16 v25, 0x0

    move/from16 v8, v25

    .line 148
    .local v8, "leftSecondary":I
    :goto_130
    if-nez v8, :cond_140

    if-le v10, v5, :cond_140

    .line 149
    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v0, v10}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v14

    long-to-int v14, v14

    ushr-int/lit8 v8, v14, 0x10

    const/16 v15, 0x100

    goto :goto_130

    .line 152
    :cond_140
    const/4 v14, 0x0

    move/from16 v15, v16

    .line 153
    .end local v16    # "rightIndex":I
    .local v14, "rightSecondary":I
    .local v15, "rightIndex":I
    :goto_143
    if-nez v14, :cond_156

    if-le v15, v6, :cond_156

    .line 154
    add-int/lit8 v15, v15, -0x1

    move-wide/from16 v28, v12

    .end local v12    # "p":J
    .local v28, "p":J
    invoke-virtual {v1, v15}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v11

    long-to-int v11, v11

    ushr-int/lit8 v14, v11, 0x10

    move-wide/from16 v12, v28

    const/4 v11, 0x1

    goto :goto_143

    .line 153
    .end local v28    # "p":J
    .restart local v12    # "p":J
    :cond_156
    move-wide/from16 v28, v12

    .line 157
    .end local v12    # "p":J
    .restart local v28    # "p":J
    if-eq v8, v14, :cond_162

    .line 158
    if-ge v8, v14, :cond_15f

    const/16 v16, -0x1

    goto :goto_161

    :cond_15f
    const/16 v16, 0x1

    :goto_161
    return v16

    .line 160
    :cond_162
    if-nez v8, :cond_175

    .line 161
    nop

    .line 168
    .end local v8    # "leftSecondary":I
    .end local v14    # "rightSecondary":I
    nop

    .line 169
    const-wide/16 v11, 0x1

    cmp-long v8, v28, v11

    if-nez v8, :cond_16d

    .line 170
    goto :goto_190

    .line 173
    :cond_16d
    add-int/lit8 v5, v7, 0x1

    .line 174
    add-int/lit8 v6, v9, 0x1

    .line 175
    .end local v7    # "leftLimit":I
    .end local v9    # "rightLimit":I
    .end local v10    # "leftIndex":I
    .end local v15    # "rightIndex":I
    .end local v28    # "p":J
    const/4 v11, 0x1

    const/16 v15, 0x100

    goto :goto_fc

    .line 163
    .restart local v7    # "leftLimit":I
    .restart local v9    # "rightLimit":I
    .restart local v10    # "leftIndex":I
    .restart local v15    # "rightIndex":I
    .restart local v28    # "p":J
    :cond_175
    move/from16 v16, v15

    move-wide/from16 v12, v28

    const/4 v11, 0x1

    const/16 v15, 0x100

    goto :goto_12c

    .line 138
    .end local v10    # "leftIndex":I
    .end local v15    # "rightIndex":I
    .end local v28    # "p":J
    .restart local v12    # "p":J
    :cond_17d
    move-wide/from16 v28, v12

    .line 140
    .end local v12    # "p":J
    .restart local v28    # "p":J
    :goto_17f
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v12, v28

    const/4 v11, 0x1

    const/16 v15, 0x100

    goto :goto_112

    .line 135
    .end local v9    # "rightLimit":I
    .end local v28    # "p":J
    .restart local v12    # "p":J
    :cond_187
    :goto_187
    add-int/lit8 v7, v7, 0x1

    const/4 v11, 0x1

    const/16 v15, 0x100

    goto/16 :goto_fd

    .line 102
    .end local v5    # "leftStart":I
    .end local v6    # "rightStart":I
    .end local v12    # "p":J
    .end local v23    # "variableTop":J
    .local v7, "variableTop":J
    :cond_18e
    move-wide/from16 v23, v7

    .line 179
    .end local v7    # "variableTop":J
    .restart local v23    # "variableTop":J
    :goto_190
    and-int/lit16 v5, v3, 0x400

    const/high16 v6, -0x10000

    const v7, 0xc000

    if-eqz v5, :cond_213

    .line 180
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v5

    .line 181
    .local v5, "strength":I
    const/4 v8, 0x0

    .line 182
    .local v8, "leftIndex":I
    const/4 v9, 0x0

    .line 185
    .local v9, "rightIndex":I
    :goto_19f
    if-nez v5, :cond_1d5

    .line 193
    :goto_1a1
    add-int/lit8 v10, v8, 0x1

    .end local v8    # "leftIndex":I
    .restart local v10    # "leftIndex":I
    invoke-virtual {v0, v8}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v11

    .line 194
    .local v11, "ce":J
    long-to-int v8, v11

    .line 195
    .local v8, "leftCase":I
    const/16 v13, 0x20

    ushr-long v17, v11, v13

    const-wide/16 v21, 0x0

    cmp-long v13, v17, v21

    if-eqz v13, :cond_1d3

    if-eqz v8, :cond_1d3

    .line 196
    move v13, v8

    .line 197
    .local v13, "leftLower32":I
    and-int v15, v8, v7

    .line 200
    .end local v8    # "leftCase":I
    .local v15, "leftCase":I
    :goto_1b7
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "rightIndex":I
    .local v8, "rightIndex":I
    invoke-virtual {v1, v9}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v11

    .line 201
    long-to-int v9, v11

    .line 202
    .local v9, "rightCase":I
    const/16 v14, 0x20

    ushr-long v17, v11, v14

    const-wide/16 v21, 0x0

    cmp-long v17, v17, v21

    if-eqz v17, :cond_1d1

    if-eqz v9, :cond_1d1

    .line 203
    and-int/2addr v9, v7

    .line 204
    .end local v11    # "ce":J
    move/from16 v35, v10

    move v10, v8

    move/from16 v8, v35

    goto :goto_1f4

    .line 200
    .end local v9    # "rightCase":I
    .restart local v11    # "ce":J
    :cond_1d1
    move v9, v8

    goto :goto_1b7

    .line 193
    .end local v8    # "rightIndex":I
    .end local v11    # "ce":J
    .end local v13    # "leftLower32":I
    .end local v15    # "leftCase":I
    .local v9, "rightIndex":I
    :cond_1d3
    move v8, v10

    goto :goto_1a1

    .line 220
    .end local v10    # "leftIndex":I
    .local v8, "leftIndex":I
    :cond_1d5
    :goto_1d5
    add-int/lit8 v10, v8, 0x1

    .end local v8    # "leftIndex":I
    .restart local v10    # "leftIndex":I
    invoke-virtual {v0, v8}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v11

    long-to-int v8, v11

    .line 221
    .local v8, "leftCase":I
    and-int v11, v8, v6

    if-eqz v11, :cond_211

    .line 222
    move v13, v8

    .line 223
    .restart local v13    # "leftLower32":I
    and-int v15, v8, v7

    .line 226
    .end local v8    # "leftCase":I
    .restart local v15    # "leftCase":I
    :goto_1e3
    add-int/lit8 v8, v9, 0x1

    .end local v9    # "rightIndex":I
    .local v8, "rightIndex":I
    invoke-virtual {v1, v9}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v11

    long-to-int v9, v11

    .line 227
    .local v9, "rightCase":I
    and-int v11, v9, v6

    if-eqz v11, :cond_20f

    .line 228
    and-int/2addr v9, v7

    move/from16 v35, v10

    move v10, v8

    move/from16 v8, v35

    .line 234
    .local v8, "leftIndex":I
    .local v10, "rightIndex":I
    :goto_1f4
    if-eq v15, v9, :cond_206

    .line 235
    and-int/lit16 v6, v3, 0x100

    if-nez v6, :cond_200

    .line 236
    if-ge v15, v9, :cond_1fe

    const/4 v6, -0x1

    goto :goto_1ff

    :cond_1fe
    const/4 v6, 0x1

    :goto_1ff
    return v6

    .line 238
    :cond_200
    if-ge v15, v9, :cond_204

    const/4 v6, 0x1

    goto :goto_205

    :cond_204
    const/4 v6, -0x1

    :goto_205
    return v6

    .line 241
    :cond_206
    ushr-int/lit8 v11, v13, 0x10

    const/16 v12, 0x100

    if-ne v11, v12, :cond_20d

    .line 242
    goto :goto_213

    .line 244
    .end local v9    # "rightCase":I
    .end local v13    # "leftLower32":I
    .end local v15    # "leftCase":I
    :cond_20d
    move v9, v10

    goto :goto_19f

    .line 227
    .local v8, "rightIndex":I
    .restart local v9    # "rightCase":I
    .local v10, "leftIndex":I
    .restart local v13    # "leftLower32":I
    .restart local v15    # "leftCase":I
    :cond_20f
    move v9, v8

    goto :goto_1e3

    .line 221
    .end local v13    # "leftLower32":I
    .end local v15    # "leftCase":I
    .local v8, "leftCase":I
    .local v9, "rightIndex":I
    :cond_211
    move v8, v10

    goto :goto_1d5

    .line 246
    .end local v5    # "strength":I
    .end local v8    # "leftCase":I
    .end local v9    # "rightIndex":I
    .end local v10    # "leftIndex":I
    :cond_213
    :goto_213
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v5

    const/4 v8, 0x0

    const/4 v11, 0x1

    if-gt v5, v11, :cond_21c

    .line 247
    return v8

    .line 250
    :cond_21c
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getTertiaryMask(I)I

    move-result v5

    .line 252
    .local v5, "tertiaryMask":I
    const/4 v9, 0x0

    .line 253
    .local v9, "leftIndex":I
    const/4 v10, 0x0

    .line 254
    .local v10, "rightIndex":I
    const/4 v12, 0x0

    .line 258
    .local v12, "anyQuaternaries":I
    :goto_223
    add-int/lit8 v13, v9, 0x1

    .end local v9    # "leftIndex":I
    .local v13, "leftIndex":I
    invoke-virtual {v0, v9}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v14

    long-to-int v9, v14

    .line 259
    .local v9, "leftLower32":I
    or-int/2addr v12, v9

    .line 260
    nop

    .line 261
    and-int v14, v9, v5

    .line 262
    .local v14, "leftTertiary":I
    if-eqz v14, :cond_325

    .line 266
    :goto_230
    add-int/lit8 v15, v10, 0x1

    .end local v10    # "rightIndex":I
    .local v15, "rightIndex":I
    invoke-virtual {v1, v10}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v7

    long-to-int v7, v7

    .line 267
    .local v7, "rightLower32":I
    or-int/2addr v12, v7

    .line 268
    nop

    .line 269
    and-int v8, v7, v5

    .line 270
    .local v8, "rightTertiary":I
    if-eqz v8, :cond_311

    .line 272
    if-eq v14, v8, :cond_269

    .line 273
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->sortsTertiaryUpperCaseFirst(I)Z

    move-result v10

    if-eqz v10, :cond_263

    .line 279
    const/16 v10, 0x100

    if-le v14, v10, :cond_254

    .line 280
    and-int v10, v9, v6

    if-eqz v10, :cond_252

    .line 281
    const v10, 0xc000

    xor-int/2addr v14, v10

    goto :goto_254

    .line 283
    :cond_252
    add-int/lit16 v14, v14, 0x4000

    .line 286
    :cond_254
    :goto_254
    const/16 v10, 0x100

    if-le v8, v10, :cond_263

    .line 287
    and-int/2addr v6, v7

    if-eqz v6, :cond_261

    .line 288
    const v16, 0xc000

    xor-int v8, v8, v16

    goto :goto_263

    .line 290
    :cond_261
    add-int/lit16 v8, v8, 0x4000

    .line 294
    :cond_263
    :goto_263
    if-ge v14, v8, :cond_267

    const/4 v6, -0x1

    goto :goto_268

    :cond_267
    move v6, v11

    :goto_268
    return v6

    .line 296
    :cond_269
    const v16, 0xc000

    const/16 v10, 0x100

    if-ne v14, v10, :cond_301

    .line 297
    nop

    .line 300
    .end local v7    # "rightLower32":I
    .end local v8    # "rightTertiary":I
    .end local v9    # "leftLower32":I
    .end local v14    # "leftTertiary":I
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v6

    const/4 v7, 0x2

    if-gt v6, v7, :cond_27a

    .line 301
    const/4 v6, 0x0

    return v6

    .line 304
    :cond_27a
    const/4 v6, 0x0

    if-nez v4, :cond_282

    and-int/lit16 v7, v12, 0xc0

    if-nez v7, :cond_282

    .line 307
    return v6

    .line 310
    :cond_282
    const/4 v6, 0x0

    .line 311
    .end local v13    # "leftIndex":I
    .local v6, "leftIndex":I
    const/4 v7, 0x0

    .line 315
    .end local v15    # "rightIndex":I
    .local v7, "rightIndex":I
    :goto_284
    add-int/lit8 v8, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v8, "leftIndex":I
    invoke-virtual {v0, v6}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v9

    .line 316
    .local v9, "ce":J
    const-wide/32 v15, 0xffff

    and-long v28, v9, v15

    .line 317
    .local v28, "leftQuaternary":J
    const-wide/16 v30, 0x100

    cmp-long v6, v28, v30

    const-wide v32, 0xffffff3fL

    if-gtz v6, :cond_2a1

    .line 319
    const/16 v6, 0x20

    ushr-long v26, v9, v6

    move-wide/from16 v9, v26

    .end local v28    # "leftQuaternary":J
    .local v26, "leftQuaternary":J
    goto :goto_2a5

    .line 323
    .end local v26    # "leftQuaternary":J
    .restart local v28    # "leftQuaternary":J
    :cond_2a1
    or-long v26, v28, v32

    move-wide/from16 v9, v26

    .line 325
    .end local v28    # "leftQuaternary":J
    .local v9, "leftQuaternary":J
    :goto_2a5
    const-wide/16 v21, 0x0

    cmp-long v6, v9, v21

    if-eqz v6, :cond_2f7

    .line 329
    :goto_2ab
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v6, "rightIndex":I
    invoke-virtual {v1, v7}, Landroid/icu/impl/coll/CollationIterator;->getCE(I)J

    move-result-wide v26

    .line 330
    .local v26, "ce":J
    and-long v28, v26, v15

    .line 331
    .local v28, "rightQuaternary":J
    cmp-long v7, v28, v30

    if-gtz v7, :cond_2bc

    .line 333
    const/16 v34, 0x20

    ushr-long v13, v26, v34

    .end local v28    # "rightQuaternary":J
    .local v13, "rightQuaternary":J
    goto :goto_2c0

    .line 337
    .end local v13    # "rightQuaternary":J
    .restart local v28    # "rightQuaternary":J
    :cond_2bc
    const/16 v34, 0x20

    or-long v13, v28, v32

    .line 339
    .end local v26    # "ce":J
    .end local v28    # "rightQuaternary":J
    .restart local v13    # "rightQuaternary":J
    :goto_2c0
    const-wide/16 v21, 0x0

    cmp-long v7, v13, v21

    if-eqz v7, :cond_2f1

    .line 341
    cmp-long v7, v9, v13

    if-eqz v7, :cond_2e2

    .line 343
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/coll/CollationSettings;->hasReordering()Z

    move-result v7

    if-eqz v7, :cond_2d8

    .line 344
    invoke-virtual {v2, v9, v10}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v9

    .line 345
    invoke-virtual {v2, v13, v14}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v13

    .line 347
    :cond_2d8
    cmp-long v7, v9, v13

    if-gez v7, :cond_2df

    const/16 v25, -0x1

    goto :goto_2e1

    :cond_2df
    move/from16 v25, v11

    :goto_2e1
    return v25

    .line 349
    :cond_2e2
    const-wide/16 v19, 0x1

    cmp-long v7, v9, v19

    if-nez v7, :cond_2ec

    .line 350
    nop

    .line 353
    .end local v9    # "leftQuaternary":J
    .end local v13    # "rightQuaternary":J
    const/16 v17, 0x0

    return v17

    .line 349
    .restart local v9    # "leftQuaternary":J
    .restart local v13    # "rightQuaternary":J
    :cond_2ec
    const/16 v17, 0x0

    .line 352
    .end local v9    # "leftQuaternary":J
    .end local v13    # "rightQuaternary":J
    move v7, v6

    move v6, v8

    goto :goto_284

    .line 339
    .restart local v9    # "leftQuaternary":J
    .restart local v13    # "rightQuaternary":J
    :cond_2f1
    const/16 v17, 0x0

    const-wide/16 v19, 0x1

    move v7, v6

    goto :goto_2ab

    .line 325
    .end local v6    # "rightIndex":I
    .end local v13    # "rightQuaternary":J
    .restart local v7    # "rightIndex":I
    :cond_2f7
    const/16 v17, 0x0

    const-wide/16 v19, 0x1

    const-wide/16 v21, 0x0

    const/16 v34, 0x20

    move v6, v8

    goto :goto_284

    .line 296
    .local v7, "rightLower32":I
    .local v8, "rightTertiary":I
    .local v9, "leftLower32":I
    .local v13, "leftIndex":I
    .restart local v14    # "leftTertiary":I
    .restart local v15    # "rightIndex":I
    :cond_301
    const/16 v17, 0x0

    const-wide/16 v19, 0x1

    const-wide/16 v21, 0x0

    const/16 v34, 0x20

    .line 299
    .end local v7    # "rightLower32":I
    .end local v8    # "rightTertiary":I
    .end local v9    # "leftLower32":I
    .end local v14    # "leftTertiary":I
    move v9, v13

    move v10, v15

    move/from16 v7, v16

    move/from16 v8, v17

    goto/16 :goto_223

    .line 270
    .restart local v7    # "rightLower32":I
    .restart local v8    # "rightTertiary":I
    .restart local v9    # "leftLower32":I
    .restart local v14    # "leftTertiary":I
    :cond_311
    const/16 v10, 0x100

    const v16, 0xc000

    const/16 v17, 0x0

    const-wide/16 v19, 0x1

    const-wide/16 v21, 0x0

    const/16 v34, 0x20

    move v10, v15

    move/from16 v7, v16

    move/from16 v8, v17

    goto/16 :goto_230

    .line 262
    .end local v7    # "rightLower32":I
    .end local v8    # "rightTertiary":I
    .end local v15    # "rightIndex":I
    .restart local v10    # "rightIndex":I
    :cond_325
    move/from16 v16, v7

    move/from16 v17, v8

    const/16 v7, 0x100

    const-wide/16 v19, 0x1

    const-wide/16 v21, 0x0

    const/16 v34, 0x20

    move v9, v13

    move/from16 v7, v16

    goto/16 :goto_223

    .line 94
    .end local v5    # "tertiaryMask":I
    .end local v10    # "rightIndex":I
    .end local v13    # "leftIndex":I
    .end local v14    # "leftTertiary":I
    .end local v23    # "variableTop":J
    .local v7, "variableTop":J
    .local v9, "rightPrimary":J
    .local v12, "leftPrimary":J
    :cond_336
    move-wide/from16 v23, v7

    const-wide/16 v19, 0x1

    .line 97
    .end local v7    # "variableTop":J
    .end local v9    # "rightPrimary":J
    .end local v12    # "leftPrimary":J
    .restart local v23    # "variableTop":J
    move-wide/from16 v5, v19

    goto/16 :goto_15

    .line 84
    .restart local v7    # "variableTop":J
    .restart local v9    # "rightPrimary":J
    .local v23, "leftPrimary":J
    :cond_33e
    move-wide/from16 v12, v23

    const-wide/16 v19, 0x1

    const-wide/16 v21, 0x0

    const/16 v34, 0x20

    move-wide/from16 v23, v7

    .end local v7    # "variableTop":J
    .restart local v12    # "leftPrimary":J
    .local v23, "variableTop":J
    move/from16 v11, v34

    goto/16 :goto_51

    .line 60
    .end local v9    # "rightPrimary":J
    .end local v23    # "variableTop":J
    .restart local v7    # "variableTop":J
    :cond_34c
    move-wide/from16 v23, v7

    const-wide/16 v19, 0x1

    .end local v7    # "variableTop":J
    .restart local v23    # "variableTop":J
    move-wide/from16 v5, v19

    goto/16 :goto_15
.end method
