.class Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;
.super Ljava/lang/Object;
.source "RuleBasedBreakIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/text/RuleBasedBreakIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DictionaryCache"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field greylist-max-o fBoundary:I

.field blacklist fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

.field greylist-max-o fFirstRuleStatusIndex:I

.field greylist-max-o fLimit:I

.field greylist-max-o fOtherRuleStatusIndex:I

.field greylist-max-o fPositionInCache:I

.field greylist-max-o fStart:I

.field greylist-max-o fStatusIndex:I

.field final synthetic blacklist this$0:Landroid/icu/text/RuleBasedBreakIterator;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1065
    const-class v0, Landroid/icu/text/RuleBasedBreakIterator;

    return-void
.end method

.method constructor blacklist <init>(Landroid/icu/text/RuleBasedBreakIterator;)V
    .registers 3
    .param p1, "this$0"    # Landroid/icu/text/RuleBasedBreakIterator;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1244
    iput-object p1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1245
    const/4 v0, -0x1

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1246
    new-instance v0, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-direct {v0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;-><init>()V

    iput-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    .line 1247
    return-void
.end method

.method constructor blacklist <init>(Landroid/icu/text/RuleBasedBreakIterator;Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;)V
    .registers 5
    .param p1, "this$0"    # Landroid/icu/text/RuleBasedBreakIterator;
    .param p2, "src"    # Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1254
    iput-object p1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1256
    :try_start_5
    iget-object v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iput-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;
    :try_end_f
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_5 .. :try_end_f} :catch_2d

    .line 1260
    nop

    .line 1261
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1262
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    .line 1263
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    .line 1264
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    .line 1265
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    .line 1266
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    .line 1267
    iget v0, p2, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    .line 1268
    return-void

    .line 1258
    :catch_2d
    move-exception v0

    .line 1259
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method greylist-max-o following(I)Z
    .registers 8
    .param p1, "fromPos"    # I

    .line 1077
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ge p1, v0, :cond_6e

    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    if-ge p1, v0, :cond_b

    goto :goto_6e

    .line 1084
    :cond_b
    const/4 v0, 0x0

    .line 1085
    .local v0, "r":I
    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    const/4 v4, 0x1

    if-ltz v3, :cond_47

    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    iget-object v5, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v5

    if-ge v3, v5, :cond_47

    iget-object v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v5, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v3, v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v3

    if-ne v3, p1, :cond_47

    .line 1086
    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    add-int/2addr v3, v4

    iput v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1087
    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    iget-object v5, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v5

    if-lt v3, v5, :cond_37

    .line 1088
    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1089
    return v2

    .line 1091
    :cond_37
    iget-object v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v2, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v1, v2}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v0

    .line 1092
    nop

    .line 1093
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    .line 1094
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    .line 1095
    return v4

    .line 1100
    :cond_47
    iput v2, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    :goto_49
    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    iget-object v5, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v5

    if-ge v3, v5, :cond_6a

    .line 1101
    iget-object v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v5, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v3, v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v0

    .line 1102
    if-le v0, p1, :cond_64

    .line 1103
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    .line 1104
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    .line 1105
    return v4

    .line 1100
    :cond_64
    iget v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    add-int/2addr v3, v4

    iput v3, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    goto :goto_49

    .line 1110
    :cond_6a
    nop

    .line 1111
    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1112
    return v2

    .line 1078
    .end local v0    # "r":I
    :cond_6e
    :goto_6e
    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1079
    return v2
.end method

.method greylist-max-o populateDictionary(IIII)V
    .registers 25
    .param p1, "startPos"    # I
    .param p2, "endPos"    # I
    .param p3, "firstRuleStatus"    # I
    .param p4, "otherRuleStatus"    # I

    .line 1166
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    sub-int v3, v2, v1

    const/4 v4, 0x1

    if-gt v3, v4, :cond_c

    .line 1167
    return-void

    .line 1170
    :cond_c
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->reset()V

    .line 1171
    move/from16 v3, p3

    iput v3, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    .line 1172
    move/from16 v4, p4

    iput v4, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    .line 1174
    move/from16 v11, p1

    .line 1175
    .local v11, "rangeStart":I
    move/from16 v12, p2

    .line 1179
    .local v12, "rangeEnd":I
    const/4 v5, 0x0

    .line 1185
    .local v5, "foundBreakCount":I
    iget-object v6, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v6}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v6

    invoke-interface {v6, v11}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1186
    iget-object v6, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v6}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v6

    invoke-static {v6}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v6

    .line 1187
    .local v6, "c":I
    iget-object v7, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    iget-object v7, v7, Landroid/icu/text/RuleBasedBreakIterator;->fRData:Landroid/icu/impl/RBBIDataWrapper;

    iget-object v7, v7, Landroid/icu/impl/RBBIDataWrapper;->fTrie:Landroid/icu/util/CodePointTrie;

    invoke-virtual {v7, v6}, Landroid/icu/util/CodePointTrie;->get(I)I

    move-result v7

    int-to-short v7, v7

    .line 1188
    .local v7, "category":I
    iget-object v8, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    iget-object v8, v8, Landroid/icu/text/RuleBasedBreakIterator;->fRData:Landroid/icu/impl/RBBIDataWrapper;

    iget-object v8, v8, Landroid/icu/impl/RBBIDataWrapper;->fFTable:Landroid/icu/impl/RBBIDataWrapper$RBBIStateTable;

    iget v13, v8, Landroid/icu/impl/RBBIDataWrapper$RBBIStateTable;->fDictCategoriesStart:I

    move v14, v5

    move v15, v6

    move v10, v7

    .line 1191
    .end local v5    # "foundBreakCount":I
    .end local v6    # "c":I
    .end local v7    # "category":I
    .local v10, "category":I
    .local v13, "dictStart":I
    .local v14, "foundBreakCount":I
    .local v15, "c":I
    :goto_45
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v5

    move v9, v5

    .local v9, "current":I
    if-ge v5, v12, :cond_6a

    if-ge v10, v13, :cond_6a

    .line 1192
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v5

    invoke-static {v5}, Landroid/icu/impl/CharacterIteration;->next32(Ljava/text/CharacterIterator;)I

    move-result v15

    .line 1193
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    iget-object v5, v5, Landroid/icu/text/RuleBasedBreakIterator;->fRData:Landroid/icu/impl/RBBIDataWrapper;

    iget-object v5, v5, Landroid/icu/impl/RBBIDataWrapper;->fTrie:Landroid/icu/util/CodePointTrie;

    invoke-virtual {v5, v15}, Landroid/icu/util/CodePointTrie;->get(I)I

    move-result v5

    int-to-short v10, v5

    goto :goto_45

    .line 1195
    :cond_6a
    if-lt v9, v12, :cond_9e

    .line 1196
    nop

    .line 1219
    if-lez v14, :cond_9d

    .line 1220
    nop

    .line 1221
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v5

    if-ge v1, v5, :cond_7e

    .line 1226
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5, v1}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->offer(I)V

    .line 1228
    :cond_7e
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->peek()I

    move-result v5

    if-le v2, v5, :cond_8b

    .line 1229
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5, v2}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->push(I)V

    .line 1231
    :cond_8b
    iput v6, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1233
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5, v6}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v5

    iput v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    .line 1234
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v5}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->peek()I

    move-result v5

    iput v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    .line 1241
    :cond_9d
    return-void

    .line 1201
    :cond_9e
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5, v15}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$mgetLanguageBreakEngine(Landroid/icu/text/RuleBasedBreakIterator;I)Landroid/icu/impl/breakiter/LanguageBreakEngine;

    move-result-object v16

    .line 1205
    .local v16, "lbe":Landroid/icu/impl/breakiter/LanguageBreakEngine;
    if-eqz v16, :cond_c8

    .line 1206
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v6

    iget-object v8, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfPhraseBreaking(Landroid/icu/text/RuleBasedBreakIterator;)Z

    move-result v17

    move-object/from16 v5, v16

    move v7, v11

    move-object/from16 v18, v8

    move v8, v12

    move/from16 v19, v9

    .end local v9    # "current":I
    .local v19, "current":I
    move-object/from16 v9, v18

    move/from16 v18, v10

    .end local v10    # "category":I
    .local v18, "category":I
    move/from16 v10, v17

    invoke-interface/range {v5 .. v10}, Landroid/icu/impl/breakiter/LanguageBreakEngine;->findBreaks(Ljava/text/CharacterIterator;IILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;Z)I

    move-result v5

    add-int/2addr v14, v5

    goto :goto_cc

    .line 1205
    .end local v18    # "category":I
    .end local v19    # "current":I
    .restart local v9    # "current":I
    .restart local v10    # "category":I
    :cond_c8
    move/from16 v19, v9

    move/from16 v18, v10

    .line 1210
    .end local v9    # "current":I
    .end local v10    # "category":I
    .restart local v18    # "category":I
    .restart local v19    # "current":I
    :goto_cc
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    invoke-static {v5}, Landroid/icu/text/RuleBasedBreakIterator;->-$$Nest$fgetfText(Landroid/icu/text/RuleBasedBreakIterator;)Ljava/text/CharacterIterator;

    move-result-object v5

    invoke-static {v5}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v15

    .line 1211
    iget-object v5, v0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->this$0:Landroid/icu/text/RuleBasedBreakIterator;

    iget-object v5, v5, Landroid/icu/text/RuleBasedBreakIterator;->fRData:Landroid/icu/impl/RBBIDataWrapper;

    iget-object v5, v5, Landroid/icu/impl/RBBIDataWrapper;->fTrie:Landroid/icu/util/CodePointTrie;

    invoke-virtual {v5, v15}, Landroid/icu/util/CodePointTrie;->get(I)I

    move-result v5

    int-to-short v10, v5

    .line 1212
    .end local v16    # "lbe":Landroid/icu/impl/breakiter/LanguageBreakEngine;
    .end local v18    # "category":I
    .restart local v10    # "category":I
    goto/16 :goto_45
.end method

.method greylist-max-o preceding(I)Z
    .registers 7
    .param p1, "fromPos"    # I

    .line 1116
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-le p1, v0, :cond_89

    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    if-le p1, v0, :cond_c

    goto/16 :goto_89

    .line 1121
    :cond_c
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    const/4 v3, 0x1

    if-ne p1, v0, :cond_1f

    .line 1122
    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1123
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    if-ltz v0, :cond_1f

    .line 1124
    nop

    .line 1129
    :cond_1f
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    if-lez v0, :cond_53

    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    iget-object v4, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v4

    if-ge v0, v4, :cond_53

    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v4, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v0, v4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v0

    if-ne v0, p1, :cond_53

    .line 1130
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    sub-int/2addr v0, v3

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1131
    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v0, v1}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v0

    .line 1132
    .local v0, "r":I
    nop

    .line 1133
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    .line 1134
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    if-ne v0, v1, :cond_4e

    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    goto :goto_50

    :cond_4e
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    :goto_50
    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    .line 1135
    return v3

    .line 1138
    .end local v0    # "r":I
    :cond_53
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    if-nez v0, :cond_5a

    .line 1139
    iput v2, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1140
    return v1

    .line 1143
    :cond_5a
    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    :goto_63
    iget v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    if-ltz v0, :cond_85

    .line 1144
    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    iget v4, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    invoke-virtual {v0, v4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->elementAt(I)I

    move-result v0

    .line 1145
    .restart local v0    # "r":I
    if-ge v0, p1, :cond_7f

    .line 1146
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBoundary:I

    .line 1147
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    if-ne v0, v1, :cond_7a

    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    goto :goto_7c

    :cond_7a
    iget v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    :goto_7c
    iput v1, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStatusIndex:I

    .line 1148
    return v3

    .line 1143
    :cond_7f
    iget v4, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    sub-int/2addr v4, v3

    iput v4, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    goto :goto_63

    .line 1151
    .end local v0    # "r":I
    :cond_85
    nop

    .line 1152
    iput v2, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1153
    return v1

    .line 1117
    :cond_89
    :goto_89
    iput v2, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1118
    return v1
.end method

.method greylist-max-o reset()V
    .registers 2

    .line 1068
    const/4 v0, -0x1

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fPositionInCache:I

    .line 1069
    const/4 v0, 0x0

    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fStart:I

    .line 1070
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fLimit:I

    .line 1071
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fFirstRuleStatusIndex:I

    .line 1072
    iput v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fOtherRuleStatusIndex:I

    .line 1073
    iget-object v0, p0, Landroid/icu/text/RuleBasedBreakIterator$DictionaryCache;->fBreaks:Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;

    invoke-virtual {v0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->removeAllElements()V

    .line 1074
    return-void
.end method
