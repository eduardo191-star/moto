.class final Landroid/icu/impl/UCharacterProperty$LayoutProps;
.super Ljava/lang/Object;
.source "UCharacterProperty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/impl/UCharacterProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LayoutProps"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DATA_FORMAT:I = 0x4c61796f

.field static final blacklist INSTANCE:Landroid/icu/impl/UCharacterProperty$LayoutProps;

.field private static final blacklist IS_ACCEPTABLE:Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;

.field private static final blacklist IX_INPC_TRIE_TOP:I = 0x1

.field private static final blacklist IX_INSC_TRIE_TOP:I = 0x2

.field private static final blacklist IX_MAX_VALUES:I = 0x9

.field private static final blacklist IX_VO_TRIE_TOP:I = 0x3

.field private static final blacklist MAX_INPC_SHIFT:I = 0x18

.field private static final blacklist MAX_INSC_SHIFT:I = 0x10

.field private static final blacklist MAX_VO_SHIFT:I = 0x8


# instance fields
.field blacklist inpcTrie:Landroid/icu/util/CodePointTrie;

.field blacklist inscTrie:Landroid/icu/util/CodePointTrie;

.field blacklist maxInpcValue:I

.field blacklist maxInscValue:I

.field blacklist maxVoValue:I

.field blacklist voTrie:Landroid/icu/util/CodePointTrie;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 121
    const-class v0, Landroid/icu/impl/UCharacterProperty;

    .line 128
    new-instance v0, Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;-><init>(Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable-IA;)V

    sput-object v0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->IS_ACCEPTABLE:Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;

    .line 152
    new-instance v0, Landroid/icu/impl/UCharacterProperty$LayoutProps;

    invoke-direct {v0}, Landroid/icu/impl/UCharacterProperty$LayoutProps;-><init>()V

    sput-object v0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->INSTANCE:Landroid/icu/impl/UCharacterProperty$LayoutProps;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 12

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inpcTrie:Landroid/icu/util/CodePointTrie;

    .line 155
    iput-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inscTrie:Landroid/icu/util/CodePointTrie;

    .line 156
    iput-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->voTrie:Landroid/icu/util/CodePointTrie;

    .line 158
    const/4 v1, 0x0

    iput v1, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxInpcValue:I

    .line 159
    iput v1, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxInscValue:I

    .line 160
    iput v1, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxVoValue:I

    .line 163
    const-string v2, "ulayout.icu"

    invoke-static {v2}, Landroid/icu/impl/ICUBinary;->getRequiredData(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 165
    .local v2, "bytes":Ljava/nio/ByteBuffer;
    :try_start_17
    sget-object v3, Landroid/icu/impl/UCharacterProperty$LayoutProps;->IS_ACCEPTABLE:Landroid/icu/impl/UCharacterProperty$LayoutProps$IsAcceptable;

    const v4, 0x4c61796f    # 5.9106748E7f

    invoke-static {v2, v4, v3}, Landroid/icu/impl/ICUBinary;->readHeaderAndDataVersion(Ljava/nio/ByteBuffer;ILandroid/icu/impl/ICUBinary$Authenticate;)Landroid/icu/util/VersionInfo;

    .line 166
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    .line 167
    .local v3, "startPos":I
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 168
    .local v4, "indexesLength":I
    const/16 v5, 0xc

    if-lt v4, v5, :cond_a1

    .line 172
    new-array v5, v4, [I

    .line 173
    .local v5, "inIndexes":[I
    aput v4, v5, v1

    .line 174
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_30
    if-ge v1, v4, :cond_3b

    .line 175
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    aput v6, v5, v1

    .line 174
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 178
    .end local v1    # "i":I
    :cond_3b
    mul-int/lit8 v1, v4, 0x4

    .line 179
    .local v1, "offset":I
    const/4 v6, 0x1

    aget v6, v5, v6

    .line 180
    .local v6, "top":I
    sub-int v7, v6, v1

    .line 181
    .local v7, "trieSize":I
    const/16 v8, 0x10

    if-lt v7, v8, :cond_4c

    .line 182
    invoke-static {v0, v0, v2}, Landroid/icu/util/CodePointTrie;->fromBinary(Landroid/icu/util/CodePointTrie$Type;Landroid/icu/util/CodePointTrie$ValueWidth;Ljava/nio/ByteBuffer;)Landroid/icu/util/CodePointTrie;

    move-result-object v9

    iput-object v9, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inpcTrie:Landroid/icu/util/CodePointTrie;

    .line 184
    :cond_4c
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    sub-int/2addr v9, v3

    .line 185
    .local v9, "pos":I
    nop

    .line 186
    sub-int v10, v6, v9

    invoke-static {v2, v10}, Landroid/icu/impl/ICUBinary;->skipBytes(Ljava/nio/ByteBuffer;I)V

    .line 187
    move v1, v6

    .line 188
    const/4 v10, 0x2

    aget v10, v5, v10

    move v6, v10

    .line 189
    sub-int v7, v6, v1

    .line 190
    if-lt v7, v8, :cond_66

    .line 191
    invoke-static {v0, v0, v2}, Landroid/icu/util/CodePointTrie;->fromBinary(Landroid/icu/util/CodePointTrie$Type;Landroid/icu/util/CodePointTrie$ValueWidth;Ljava/nio/ByteBuffer;)Landroid/icu/util/CodePointTrie;

    move-result-object v10

    iput-object v10, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inscTrie:Landroid/icu/util/CodePointTrie;

    .line 193
    :cond_66
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v10

    sub-int/2addr v10, v3

    .line 194
    .end local v9    # "pos":I
    .local v10, "pos":I
    nop

    .line 195
    sub-int v9, v6, v10

    invoke-static {v2, v9}, Landroid/icu/impl/ICUBinary;->skipBytes(Ljava/nio/ByteBuffer;I)V

    .line 196
    move v1, v6

    .line 197
    const/4 v9, 0x3

    aget v9, v5, v9

    move v6, v9

    .line 198
    sub-int v7, v6, v1

    .line 199
    if-lt v7, v8, :cond_80

    .line 200
    invoke-static {v0, v0, v2}, Landroid/icu/util/CodePointTrie;->fromBinary(Landroid/icu/util/CodePointTrie$Type;Landroid/icu/util/CodePointTrie$ValueWidth;Ljava/nio/ByteBuffer;)Landroid/icu/util/CodePointTrie;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->voTrie:Landroid/icu/util/CodePointTrie;

    .line 202
    :cond_80
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v0, v3

    .line 203
    .end local v10    # "pos":I
    .local v0, "pos":I
    nop

    .line 204
    sub-int v8, v6, v0

    invoke-static {v2, v8}, Landroid/icu/impl/ICUBinary;->skipBytes(Ljava/nio/ByteBuffer;I)V

    .line 206
    const/16 v8, 0x9

    aget v8, v5, v8

    .line 207
    .local v8, "maxValues":I
    ushr-int/lit8 v9, v8, 0x18

    iput v9, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxInpcValue:I

    .line 208
    shr-int/lit8 v9, v8, 0x10

    and-int/lit16 v9, v9, 0xff

    iput v9, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxInscValue:I

    .line 209
    shr-int/lit8 v9, v8, 0x8

    and-int/lit16 v9, v9, 0xff

    iput v9, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->maxVoValue:I

    .line 212
    .end local v0    # "pos":I
    .end local v1    # "offset":I
    .end local v3    # "startPos":I
    .end local v4    # "indexesLength":I
    .end local v5    # "inIndexes":[I
    .end local v6    # "top":I
    .end local v7    # "trieSize":I
    .end local v8    # "maxValues":I
    nop

    .line 213
    return-void

    .line 169
    .restart local v3    # "startPos":I
    .restart local v4    # "indexesLength":I
    :cond_a1
    new-instance v0, Landroid/icu/util/ICUUncheckedIOException;

    const-string v1, "Text layout properties data: not enough indexes"

    invoke-direct {v0, v1}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "bytes":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/icu/impl/UCharacterProperty$LayoutProps;
    throw v0
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_a9} :catch_a9

    .line 210
    .end local v3    # "startPos":I
    .end local v4    # "indexesLength":I
    .restart local v2    # "bytes":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/icu/impl/UCharacterProperty$LayoutProps;
    :catch_a9
    move-exception v0

    .line 211
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public blacklist addPropertyStarts(ILandroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 8
    .param p1, "src"    # I
    .param p2, "set"    # Landroid/icu/text/UnicodeSet;

    .line 217
    packed-switch p1, :pswitch_data_4a

    .line 228
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 225
    :pswitch_9
    iget-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->voTrie:Landroid/icu/util/CodePointTrie;

    .line 226
    .local v0, "trie":Landroid/icu/util/CodePointTrie;
    goto :goto_12

    .line 222
    .end local v0    # "trie":Landroid/icu/util/CodePointTrie;
    :pswitch_c
    iget-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inscTrie:Landroid/icu/util/CodePointTrie;

    .line 223
    .restart local v0    # "trie":Landroid/icu/util/CodePointTrie;
    goto :goto_12

    .line 219
    .end local v0    # "trie":Landroid/icu/util/CodePointTrie;
    :pswitch_f
    iget-object v0, p0, Landroid/icu/impl/UCharacterProperty$LayoutProps;->inpcTrie:Landroid/icu/util/CodePointTrie;

    .line 220
    .restart local v0    # "trie":Landroid/icu/util/CodePointTrie;
    nop

    .line 231
    :goto_12
    if-eqz v0, :cond_2c

    .line 238
    new-instance v1, Landroid/icu/util/CodePointMap$Range;

    invoke-direct {v1}, Landroid/icu/util/CodePointMap$Range;-><init>()V

    .line 239
    .local v1, "range":Landroid/icu/util/CodePointMap$Range;
    const/4 v2, 0x0

    .line 240
    .local v2, "start":I
    :goto_1a
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/icu/util/CodePointTrie;->getRange(ILandroid/icu/util/CodePointMap$ValueFilter;Landroid/icu/util/CodePointMap$Range;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 241
    invoke-virtual {p2, v2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 242
    invoke-virtual {v1}, Landroid/icu/util/CodePointMap$Range;->getEnd()I

    move-result v3

    add-int/lit8 v2, v3, 0x1

    goto :goto_1a

    .line 244
    :cond_2b
    return-object p2

    .line 232
    .end local v1    # "range":Landroid/icu/util/CodePointMap$Range;
    .end local v2    # "start":I
    :cond_2c
    new-instance v1, Ljava/util/MissingResourceException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no data for one of the text layout properties; src="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LayoutProps"

    const-string v4, ""

    invoke-direct {v1, v2, v3, v4}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_4a
    .packed-switch 0xc
        :pswitch_f
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method
