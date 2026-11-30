.class public Landroid/icu/impl/units/ConversionRates$ConversionRatesSink;
.super Landroid/icu/impl/UResource$Sink;
.source "ConversionRates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/impl/units/ConversionRates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConversionRatesSink"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mapToConversionRate:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/icu/impl/units/ConversionRates$ConversionRateInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 162
    const-class v0, Landroid/icu/impl/units/ConversionRates;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 162
    invoke-direct {p0}, Landroid/icu/impl/UResource$Sink;-><init>()V

    .line 166
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/impl/units/ConversionRates$ConversionRatesSink;->mapToConversionRate:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public blacklist getMapToConversionRate()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/icu/impl/units/ConversionRates$ConversionRateInfo;",
            ">;"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Landroid/icu/impl/units/ConversionRates$ConversionRatesSink;->mapToConversionRate:Ljava/util/HashMap;

    return-object v0
.end method

.method public blacklist put(Landroid/icu/impl/UResource$Key;Landroid/icu/impl/UResource$Value;Z)V
    .registers 22
    .param p1, "key"    # Landroid/icu/impl/UResource$Key;
    .param p2, "value"    # Landroid/icu/impl/UResource$Value;
    .param p3, "noFallback"    # Z

    .line 170
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 172
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/UResource$Value;->getTable()Landroid/icu/impl/UResource$Table;

    move-result-object v2

    .line 173
    .local v2, "conversionRateTable":Landroid/icu/impl/UResource$Table;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_9
    invoke-interface {v2, v3, v0, v1}, Landroid/icu/impl/UResource$Table;->getKeyAndValue(ILandroid/icu/impl/UResource$Key;Landroid/icu/impl/UResource$Value;)Z

    move-result v4

    if-eqz v4, :cond_9e

    .line 174
    nop

    .line 176
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/UResource$Key;->toString()Ljava/lang/String;

    move-result-object v4

    .line 178
    .local v4, "simpleUnit":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/UResource$Value;->getTable()Landroid/icu/impl/UResource$Table;

    move-result-object v12

    .line 179
    .local v12, "simpleUnitConversionInfo":Landroid/icu/impl/UResource$Table;
    const/4 v5, 0x0

    .line 180
    .local v5, "target":Ljava/lang/String;
    const/4 v6, 0x0

    .line 181
    .local v6, "factor":Ljava/lang/String;
    const-string v7, "0"

    .line 182
    .local v7, "offset":Ljava/lang/String;
    const/4 v8, 0x0

    .line 183
    .local v8, "special":Ljava/lang/String;
    const/4 v9, 0x0

    .line 184
    .local v9, "systems":Ljava/lang/String;
    const/4 v10, 0x0

    move-object v13, v5

    move-object v14, v6

    move-object v15, v7

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v5    # "target":Ljava/lang/String;
    .end local v6    # "factor":Ljava/lang/String;
    .end local v7    # "offset":Ljava/lang/String;
    .end local v8    # "special":Ljava/lang/String;
    .end local v9    # "systems":Ljava/lang/String;
    .local v10, "j":I
    .local v13, "target":Ljava/lang/String;
    .local v14, "factor":Ljava/lang/String;
    .local v15, "offset":Ljava/lang/String;
    .local v16, "special":Ljava/lang/String;
    .local v17, "systems":Ljava/lang/String;
    :goto_26
    invoke-interface {v12, v10, v0, v1}, Landroid/icu/impl/UResource$Table;->getKeyAndValue(ILandroid/icu/impl/UResource$Key;Landroid/icu/impl/UResource$Value;)Z

    move-result v5

    if-eqz v5, :cond_7d

    .line 185
    nop

    .line 188
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/UResource$Key;->toString()Ljava/lang/String;

    move-result-object v5

    .line 189
    .local v5, "keyString":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/UResource$Value;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, " "

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 190
    .local v6, "valueString":Ljava/lang/String;
    const-string v7, "target"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    .line 191
    move-object v7, v6

    move-object v13, v7

    .end local v13    # "target":Ljava/lang/String;
    .local v7, "target":Ljava/lang/String;
    goto :goto_7a

    .line 192
    .end local v7    # "target":Ljava/lang/String;
    .restart local v13    # "target":Ljava/lang/String;
    :cond_48
    const-string v7, "factor"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 193
    move-object v7, v6

    move-object v14, v7

    .end local v14    # "factor":Ljava/lang/String;
    .local v7, "factor":Ljava/lang/String;
    goto :goto_7a

    .line 194
    .end local v7    # "factor":Ljava/lang/String;
    .restart local v14    # "factor":Ljava/lang/String;
    :cond_53
    const-string v7, "offset"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5e

    .line 195
    move-object v7, v6

    move-object v15, v7

    .end local v15    # "offset":Ljava/lang/String;
    .local v7, "offset":Ljava/lang/String;
    goto :goto_7a

    .line 196
    .end local v7    # "offset":Ljava/lang/String;
    .restart local v15    # "offset":Ljava/lang/String;
    :cond_5e
    const-string v7, "special"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6a

    .line 197
    move-object v7, v6

    move-object/from16 v16, v7

    .end local v16    # "special":Ljava/lang/String;
    .local v7, "special":Ljava/lang/String;
    goto :goto_7a

    .line 198
    .end local v7    # "special":Ljava/lang/String;
    .restart local v16    # "special":Ljava/lang/String;
    :cond_6a
    const-string v7, "systems"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_79

    .line 199
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/UResource$Value;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v17, v7

    .end local v17    # "systems":Ljava/lang/String;
    .local v7, "systems":Ljava/lang/String;
    goto :goto_7a

    .line 201
    .end local v7    # "systems":Ljava/lang/String;
    .restart local v17    # "systems":Ljava/lang/String;
    :cond_79
    nop

    .line 184
    .end local v5    # "keyString":Ljava/lang/String;
    .end local v6    # "valueString":Ljava/lang/String;
    :goto_7a
    add-int/lit8 v10, v10, 0x1

    goto :goto_26

    .line 206
    .end local v10    # "j":I
    :cond_7d
    nop

    .line 207
    nop

    .line 209
    move-object/from16 v11, p0

    iget-object v10, v11, Landroid/icu/impl/units/ConversionRates$ConversionRatesSink;->mapToConversionRate:Ljava/util/HashMap;

    new-instance v9, Landroid/icu/impl/units/ConversionRates$ConversionRateInfo;

    move-object v5, v9

    move-object v6, v4

    move-object v7, v13

    move-object v8, v14

    move-object v0, v9

    move-object v9, v15

    move-object v1, v10

    move-object/from16 v10, v16

    move-object/from16 v11, v17

    invoke-direct/range {v5 .. v11}, Landroid/icu/impl/units/ConversionRates$ConversionRateInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    .end local v4    # "simpleUnit":Ljava/lang/String;
    .end local v12    # "simpleUnitConversionInfo":Landroid/icu/impl/UResource$Table;
    .end local v13    # "target":Ljava/lang/String;
    .end local v14    # "factor":Ljava/lang/String;
    .end local v15    # "offset":Ljava/lang/String;
    .end local v16    # "special":Ljava/lang/String;
    .end local v17    # "systems":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    goto/16 :goto_9

    .line 213
    .end local v3    # "i":I
    :cond_9e
    return-void
.end method
