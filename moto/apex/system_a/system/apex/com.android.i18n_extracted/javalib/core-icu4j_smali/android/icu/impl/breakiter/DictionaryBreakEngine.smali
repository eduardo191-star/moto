.class public abstract Landroid/icu/impl/breakiter/DictionaryBreakEngine;
.super Ljava/lang/Object;
.source "DictionaryBreakEngine.java"

# interfaces
.implements Landroid/icu/impl/breakiter/LanguageBreakEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;,
        Landroid/icu/impl/breakiter/DictionaryBreakEngine$PossibleWord;
    }
.end annotation


# instance fields
.field blacklist fSet:Landroid/icu/text/UnicodeSet;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0}, Landroid/icu/text/UnicodeSet;-><init>()V

    iput-object v0, p0, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    .line 182
    return-void
.end method


# virtual methods
.method abstract blacklist divideUpDictionaryRange(Ljava/text/CharacterIterator;IILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;Z)I
.end method

.method public blacklist findBreaks(Ljava/text/CharacterIterator;IILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;Z)I
    .registers 16
    .param p1, "text"    # Ljava/text/CharacterIterator;
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I
    .param p4, "foundBreaks"    # Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;
    .param p5, "isPhraseBreaking"    # Z

    .line 192
    const/4 v0, 0x0

    .line 198
    .local v0, "result":I
    invoke-interface {p1}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v7

    .line 202
    .local v7, "start":I
    invoke-static {p1}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v1

    move v8, v1

    .line 203
    .local v8, "c":I
    :goto_a
    invoke-interface {p1}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v1

    move v9, v1

    .local v9, "current":I
    if-ge v1, p3, :cond_21

    iget-object v1, p0, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v1, v8}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 204
    invoke-static {p1}, Landroid/icu/impl/CharacterIteration;->next32(Ljava/text/CharacterIterator;)I

    .line 205
    invoke-static {p1}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v8

    goto :goto_a

    .line 207
    :cond_21
    move v3, v7

    .line 208
    .local v3, "rangeStart":I
    move v4, v9

    .line 210
    .local v4, "rangeEnd":I
    move-object v1, p0

    move-object v2, p1

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->divideUpDictionaryRange(Ljava/text/CharacterIterator;IILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;Z)I

    move-result v0

    .line 211
    invoke-interface {p1, v9}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 213
    return v0
.end method

.method public blacklist handles(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 186
    iget-object v0, p0, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v0, p1}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v0

    return v0
.end method

.method blacklist setCharacters(Landroid/icu/text/UnicodeSet;)V
    .registers 3
    .param p1, "set"    # Landroid/icu/text/UnicodeSet;

    .line 217
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0, p1}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    iput-object v0, p0, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    .line 218
    iget-object v0, p0, Landroid/icu/impl/breakiter/DictionaryBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->compact()Landroid/icu/text/UnicodeSet;

    .line 219
    return-void
.end method
