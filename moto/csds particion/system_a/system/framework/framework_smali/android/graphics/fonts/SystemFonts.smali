.class public final Landroid/graphics/fonts/SystemFonts;
.super Ljava/lang/Object;
.source "SystemFonts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;
    }
.end annotation


# static fields
.field private static final blacklist FONTS_XML:Ljava/lang/String; = "/system/etc/font_fallback.xml"

.field private static final blacklist LEGACY_FONTS_XML:Ljava/lang/String; = "/system/etc/fonts.xml"

.field private static final blacklist LOCK:Ljava/lang/Object;

.field public static final blacklist OEM_FONT_DIR:Ljava/lang/String; = "/product/fonts/"

.field private static final blacklist OEM_XML:Ljava/lang/String; = "/product/etc/fonts_customization.xml"

.field public static final blacklist SYSTEM_FONT_DIR:Ljava/lang/String; = "/system/fonts/"

.field private static final blacklist TAG:Ljava/lang/String; = "SystemFonts"

.field private static blacklist sAvailableFonts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/graphics/fonts/Font;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/graphics/fonts/SystemFonts;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist appendNamedFamilyList(Landroid/text/FontConfig$NamedFamilyList;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V
    .registers 15
    .param p0, "namedFamilyList"    # Landroid/text/FontConfig$NamedFamilyList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/FontConfig$NamedFamilyList;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/nio/ByteBuffer;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;",
            ">;)V"
        }
    .end annotation

    .line 277
    .local p1, "bufferCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/nio/ByteBuffer;>;"
    .local p2, "fallbackListMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;>;"
    invoke-virtual {p0}, Landroid/text/FontConfig$NamedFamilyList;->getName()Ljava/lang/String;

    move-result-object v0

    .line 278
    .local v0, "familyName":Ljava/lang/String;
    new-instance v1, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;-><init>(Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet-IA;)V

    .line 279
    .local v1, "familyListSet":Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;
    invoke-virtual {p0}, Landroid/text/FontConfig$NamedFamilyList;->getFamilies()Ljava/util/List;

    move-result-object v3

    .line 280
    .local v3, "xmlFamilies":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$FontFamily;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_f
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4b

    .line 281
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/text/FontConfig$FontFamily;

    .line 282
    .local v5, "xmlFamily":Landroid/text/FontConfig$FontFamily;
    nop

    .line 283
    invoke-virtual {v5}, Landroid/text/FontConfig$FontFamily;->getFontList()Ljava/util/List;

    move-result-object v6

    .line 284
    invoke-virtual {v5}, Landroid/text/FontConfig$FontFamily;->getLocaleList()Landroid/os/LocaleList;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Landroid/text/FontConfig$FontFamily;->getVariant()I

    move-result v8

    .line 285
    invoke-static {v5, v2}, Landroid/graphics/fonts/SystemFonts;->resolveVarFamilyType(Landroid/text/FontConfig$FontFamily;Ljava/lang/String;)I

    move-result v9

    .line 282
    const/4 v10, 0x1

    move-object v11, p1

    invoke-static/range {v6 .. v11}, Landroid/graphics/fonts/SystemFonts;->createFontFamily(Ljava/util/List;Ljava/lang/String;IIZLjava/util/Map;)Landroid/graphics/fonts/FontFamily;

    move-result-object v6

    .line 289
    .local v6, "family":Landroid/graphics/fonts/FontFamily;
    if-nez v6, :cond_39

    .line 290
    return-void

    .line 292
    :cond_39
    iget-object v7, v1, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->familyList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 293
    iget-object v7, v1, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->seenXmlFamilies:Landroid/util/SparseIntArray;

    invoke-static {v5}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v8

    const/4 v9, 0x1

    invoke-virtual {v7, v8, v9}, Landroid/util/SparseIntArray;->append(II)V

    .line 280
    .end local v5    # "xmlFamily":Landroid/text/FontConfig$FontFamily;
    .end local v6    # "family":Landroid/graphics/fonts/FontFamily;
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 295
    .end local v4    # "i":I
    :cond_4b
    invoke-virtual {p2, v0, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    return-void
.end method

.method public static blacklist buildSystemFallback(Landroid/text/FontConfig;)Ljava/util/Map;
    .registers 2
    .param p0, "fontConfig"    # Landroid/text/FontConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/FontConfig;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Landroid/graphics/fonts/FontFamily;",
            ">;"
        }
    .end annotation

    .line 388
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    invoke-static {p0, v0}, Landroid/graphics/fonts/SystemFonts;->buildSystemFallback(Landroid/text/FontConfig;Landroid/util/ArrayMap;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist buildSystemFallback(Landroid/text/FontConfig;Landroid/util/ArrayMap;)Ljava/util/Map;
    .registers 16
    .param p0, "fontConfig"    # Landroid/text/FontConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/FontConfig;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/nio/ByteBuffer;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Landroid/graphics/fonts/FontFamily;",
            ">;"
        }
    .end annotation

    .line 401
    .local p1, "outBufferCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/nio/ByteBuffer;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 402
    .local v0, "fallbackListMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;>;"
    nop

    .line 403
    invoke-virtual {p0}, Landroid/text/FontConfig;->getLocaleFallbackCustomizations()Ljava/util/List;

    move-result-object v1

    .line 405
    .local v1, "localeFallbacks":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$Customization$LocaleFallback;>;"
    invoke-virtual {p0}, Landroid/text/FontConfig;->getNamedFamilyLists()Ljava/util/List;

    move-result-object v2

    .line 406
    .local v2, "namedFamilies":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$NamedFamilyList;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_21

    .line 407
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/text/FontConfig$NamedFamilyList;

    .line 408
    .local v4, "namedFamilyList":Landroid/text/FontConfig$NamedFamilyList;
    invoke-static {v4, p1, v0}, Landroid/graphics/fonts/SystemFonts;->appendNamedFamilyList(Landroid/text/FontConfig$NamedFamilyList;Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 406
    .end local v4    # "namedFamilyList":Landroid/text/FontConfig$NamedFamilyList;
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 412
    .end local v3    # "i":I
    :cond_21
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 413
    .local v3, "customizations":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$Customization$LocaleFallback;>;"
    invoke-virtual {p0}, Landroid/text/FontConfig;->getFontFamilies()Ljava/util/List;

    move-result-object v4

    .line 414
    .local v4, "xmlFamilies":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$FontFamily;>;"
    new-instance v5, Landroid/util/SparseIntArray;

    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    .line 415
    .local v5, "seenCustomization":Landroid/util/SparseIntArray;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_30
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_d9

    .line 416
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/text/FontConfig$FontFamily;

    .line 418
    .local v7, "xmlFamily":Landroid/text/FontConfig$FontFamily;
    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 419
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_40
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x1

    if-ge v8, v9, :cond_6c

    .line 420
    const/4 v9, -0x1

    invoke-virtual {v5, v8, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v11

    if-eq v11, v9, :cond_4f

    .line 421
    goto :goto_69

    .line 423
    :cond_4f
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/text/FontConfig$Customization$LocaleFallback;

    .line 424
    .local v9, "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    invoke-virtual {v7}, Landroid/text/FontConfig$FontFamily;->getLocaleList()Landroid/os/LocaleList;

    move-result-object v11

    invoke-virtual {v9}, Landroid/text/FontConfig$Customization$LocaleFallback;->getScript()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/graphics/fonts/SystemFonts;->scriptMatch(Landroid/os/LocaleList;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_69

    .line 425
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    invoke-virtual {v5, v8, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 419
    .end local v9    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    :cond_69
    :goto_69
    add-int/lit8 v8, v8, 0x1

    goto :goto_40

    .line 430
    .end local v8    # "j":I
    :cond_6c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_76

    .line 431
    invoke-static {v7, v0, p1}, Landroid/graphics/fonts/SystemFonts;->pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V

    goto :goto_d5

    .line 433
    :cond_76
    const/4 v8, 0x0

    .restart local v8    # "j":I
    :goto_77
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_93

    .line 434
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/text/FontConfig$Customization$LocaleFallback;

    .line 435
    .restart local v9    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    invoke-virtual {v9}, Landroid/text/FontConfig$Customization$LocaleFallback;->getOperation()I

    move-result v11

    if-nez v11, :cond_90

    .line 436
    invoke-virtual {v9}, Landroid/text/FontConfig$Customization$LocaleFallback;->getFamily()Landroid/text/FontConfig$FontFamily;

    move-result-object v11

    invoke-static {v11, v0, p1}, Landroid/graphics/fonts/SystemFonts;->pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V

    .line 433
    .end local v9    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    :cond_90
    add-int/lit8 v8, v8, 0x1

    goto :goto_77

    .line 440
    .end local v8    # "j":I
    :cond_93
    const/4 v8, 0x0

    .line 441
    .local v8, "isReplaced":Z
    const/4 v9, 0x0

    .local v9, "j":I
    :goto_95
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_b3

    .line 442
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/text/FontConfig$Customization$LocaleFallback;

    .line 443
    .local v11, "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    invoke-virtual {v11}, Landroid/text/FontConfig$Customization$LocaleFallback;->getOperation()I

    move-result v12

    const/4 v13, 0x2

    if-ne v12, v13, :cond_b0

    .line 444
    invoke-virtual {v11}, Landroid/text/FontConfig$Customization$LocaleFallback;->getFamily()Landroid/text/FontConfig$FontFamily;

    move-result-object v12

    invoke-static {v12, v0, p1}, Landroid/graphics/fonts/SystemFonts;->pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V

    .line 446
    const/4 v8, 0x1

    .line 441
    .end local v11    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    :cond_b0
    add-int/lit8 v9, v9, 0x1

    goto :goto_95

    .line 449
    .end local v9    # "j":I
    :cond_b3
    if-nez v8, :cond_b8

    .line 450
    invoke-static {v7, v0, p1}, Landroid/graphics/fonts/SystemFonts;->pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V

    .line 452
    :cond_b8
    const/4 v9, 0x0

    .restart local v9    # "j":I
    :goto_b9
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_d5

    .line 453
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/text/FontConfig$Customization$LocaleFallback;

    .line 454
    .restart local v11    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    invoke-virtual {v11}, Landroid/text/FontConfig$Customization$LocaleFallback;->getOperation()I

    move-result v12

    if-ne v12, v10, :cond_d2

    .line 455
    invoke-virtual {v11}, Landroid/text/FontConfig$Customization$LocaleFallback;->getFamily()Landroid/text/FontConfig$FontFamily;

    move-result-object v12

    invoke-static {v12, v0, p1}, Landroid/graphics/fonts/SystemFonts;->pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V

    .line 452
    .end local v11    # "localeFallback":Landroid/text/FontConfig$Customization$LocaleFallback;
    :cond_d2
    add-int/lit8 v9, v9, 0x1

    goto :goto_b9

    .line 415
    .end local v7    # "xmlFamily":Landroid/text/FontConfig$FontFamily;
    .end local v8    # "isReplaced":Z
    .end local v9    # "j":I
    :cond_d5
    :goto_d5
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_30

    .line 463
    .end local v6    # "i":I
    :cond_d9
    new-instance v6, Landroid/util/ArrayMap;

    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    .line 464
    .local v6, "fallbackMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[Landroid/graphics/fonts/FontFamily;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_df
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v8

    if-ge v7, v8, :cond_102

    .line 465
    invoke-virtual {v0, v7}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 466
    .local v8, "fallbackName":Ljava/lang/String;
    invoke-virtual {v0, v7}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;

    iget-object v9, v9, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->familyList:Ljava/util/List;

    .line 467
    .local v9, "familyList":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/fonts/FontFamily;>;"
    const/4 v10, 0x0

    new-array v10, v10, [Landroid/graphics/fonts/FontFamily;

    invoke-interface {v9, v10}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Landroid/graphics/fonts/FontFamily;

    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    .end local v8    # "fallbackName":Ljava/lang/String;
    .end local v9    # "familyList":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/fonts/FontFamily;>;"
    add-int/lit8 v7, v7, 0x1

    goto :goto_df

    .line 470
    .end local v7    # "i":I
    :cond_102
    return-object v6
.end method

.method public static blacklist buildSystemTypefaces(Landroid/text/FontConfig;Ljava/util/Map;)Ljava/util/Map;
    .registers 4
    .param p0, "fontConfig"    # Landroid/text/FontConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/FontConfig;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Landroid/graphics/fonts/FontFamily;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation

    .line 481
    .local p1, "fallbackMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[Landroid/graphics/fonts/FontFamily;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 482
    .local v0, "result":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/graphics/Typeface;>;"
    invoke-virtual {p0}, Landroid/text/FontConfig;->getAliases()Ljava/util/List;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/graphics/Typeface;->initSystemDefaultTypefaces(Ljava/util/Map;Ljava/util/List;Ljava/util/Map;)V

    .line 483
    return-object v0
.end method

.method private static blacklist createFontFamily(Ljava/util/List;Ljava/lang/String;IIZLjava/util/Map;)Landroid/graphics/fonts/FontFamily;
    .registers 15
    .param p1, "languageTags"    # Ljava/lang/String;
    .param p2, "variant"    # I
    .param p3, "varFamilyType"    # I
    .param p4, "isDefaultFallback"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/text/FontConfig$Font;",
            ">;",
            "Ljava/lang/String;",
            "IIZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/ByteBuffer;",
            ">;)",
            "Landroid/graphics/fonts/FontFamily;"
        }
    .end annotation

    .line 232
    .local p0, "fonts":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$Font;>;"
    .local p5, "cache":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/nio/ByteBuffer;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 233
    return-object v1

    .line 236
    :cond_8
    const/4 v0, 0x0

    .line 237
    .local v0, "b":Landroid/graphics/fonts/FontFamily$Builder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_84

    .line 238
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/FontConfig$Font;

    .line 239
    .local v3, "fontConfig":Landroid/text/FontConfig$Font;
    invoke-virtual {v3}, Landroid/text/FontConfig$Font;->getFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 240
    .local v4, "fullPath":Ljava/lang/String;
    invoke-interface {p5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 241
    .local v5, "buffer":Ljava/nio/ByteBuffer;
    if-nez v5, :cond_37

    .line 242
    invoke-interface {p5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 243
    goto :goto_7a

    .line 245
    :cond_2d
    invoke-static {v4}, Landroid/graphics/fonts/SystemFonts;->mmap(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 246
    invoke-interface {p5, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    if-nez v5, :cond_37

    .line 248
    goto :goto_7a

    .line 254
    :cond_37
    :try_start_37
    new-instance v6, Landroid/graphics/fonts/Font$Builder;

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v5, v7, p1}, Landroid/graphics/fonts/Font$Builder;-><init>(Ljava/nio/ByteBuffer;Ljava/io/File;Ljava/lang/String;)V

    .line 255
    invoke-virtual {v3}, Landroid/text/FontConfig$Font;->getStyle()Landroid/graphics/fonts/FontStyle;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/fonts/FontStyle;->getWeight()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/fonts/Font$Builder;->setWeight(I)Landroid/graphics/fonts/Font$Builder;

    move-result-object v6

    .line 256
    invoke-virtual {v3}, Landroid/text/FontConfig$Font;->getStyle()Landroid/graphics/fonts/FontStyle;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/fonts/FontStyle;->getSlant()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/fonts/Font$Builder;->setSlant(I)Landroid/graphics/fonts/Font$Builder;

    move-result-object v6

    .line 257
    invoke-virtual {v3}, Landroid/text/FontConfig$Font;->getTtcIndex()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/fonts/Font$Builder;->setTtcIndex(I)Landroid/graphics/fonts/Font$Builder;

    move-result-object v6

    .line 258
    invoke-virtual {v3}, Landroid/text/FontConfig$Font;->getFontVariationSettings()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    move-result-object v6

    .line 259
    invoke-virtual {v6}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object v6
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_6d} :catch_7d

    .line 262
    .local v6, "font":Landroid/graphics/fonts/Font;
    nop

    .line 264
    if-nez v0, :cond_77

    .line 265
    new-instance v7, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v7, v6}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    move-object v0, v7

    goto :goto_7a

    .line 267
    :cond_77
    invoke-virtual {v0, v6}, Landroid/graphics/fonts/FontFamily$Builder;->addFont(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/FontFamily$Builder;

    .line 237
    .end local v3    # "fontConfig":Landroid/text/FontConfig$Font;
    .end local v4    # "fullPath":Ljava/lang/String;
    .end local v5    # "buffer":Ljava/nio/ByteBuffer;
    .end local v6    # "font":Landroid/graphics/fonts/Font;
    :goto_7a
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 260
    .restart local v3    # "fontConfig":Landroid/text/FontConfig$Font;
    .restart local v4    # "fullPath":Ljava/lang/String;
    .restart local v5    # "buffer":Ljava/nio/ByteBuffer;
    :catch_7d
    move-exception v1

    .line 261
    .local v1, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v6

    .line 270
    .end local v1    # "e":Ljava/io/IOException;
    .end local v2    # "i":I
    .end local v3    # "fontConfig":Landroid/text/FontConfig$Font;
    .end local v4    # "fullPath":Ljava/lang/String;
    .end local v5    # "buffer":Ljava/nio/ByteBuffer;
    :cond_84
    if-nez v0, :cond_87

    goto :goto_91

    :cond_87
    const/4 v6, 0x0

    move-object v3, v0

    move-object v4, p1

    move v5, p2

    move v7, p4

    move v8, p3

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/fonts/FontFamily$Builder;->build(Ljava/lang/String;IZZI)Landroid/graphics/fonts/FontFamily;

    move-result-object v1

    :goto_91
    return-object v1
.end method

.method public static whitelist getAvailableFonts()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/graphics/fonts/Font;",
            ">;"
        }
    .end annotation

    .line 76
    sget-object v0, Landroid/graphics/fonts/SystemFonts;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 77
    :try_start_3
    sget-object v1, Landroid/graphics/fonts/SystemFonts;->sAvailableFonts:Ljava/util/Set;

    if-nez v1, :cond_d

    .line 78
    invoke-static {}, Landroid/graphics/fonts/Font;->getAvailableFonts()Ljava/util/Set;

    move-result-object v1

    sput-object v1, Landroid/graphics/fonts/SystemFonts;->sAvailableFonts:Ljava/util/Set;

    .line 80
    :cond_d
    sget-object v1, Landroid/graphics/fonts/SystemFonts;->sAvailableFonts:Ljava/util/Set;

    monitor-exit v0

    return-object v1

    .line 81
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static blacklist getSystemFontConfig(Ljava/util/Map;JI)Landroid/text/FontConfig;
    .registers 13
    .param p1, "lastModifiedDate"    # J
    .param p3, "configVersion"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;JI)",
            "Landroid/text/FontConfig;"
        }
    .end annotation

    .line 310
    .local p0, "updatableFontMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    invoke-static {}, Lcom/android/text/flags/Flags;->newFontsFallbackXml()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 311
    const-string v0, "/system/etc/font_fallback.xml"

    .local v0, "fontsXml":Ljava/lang/String;
    goto :goto_b

    .line 313
    .end local v0    # "fontsXml":Ljava/lang/String;
    :cond_9
    const-string v0, "/system/etc/fonts.xml"

    .line 315
    .restart local v0    # "fontsXml":Ljava/lang/String;
    :goto_b
    const-string v3, "/product/etc/fonts_customization.xml"

    const-string v4, "/product/fonts/"

    const-string v2, "/system/fonts/"

    move-object v1, v0

    move-object v5, p0

    move-wide v6, p1

    move v8, p3

    invoke-static/range {v1 .. v8}, Landroid/graphics/fonts/SystemFonts;->getSystemFontConfigInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getSystemFontConfigForTesting(Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;
    .registers 13
    .param p0, "fontsXml"    # Ljava/lang/String;
    .param p2, "lastModifiedDate"    # J
    .param p4, "configVersion"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;JI)",
            "Landroid/text/FontConfig;"
        }
    .end annotation

    .line 331
    .local p1, "updatableFontMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    const-string v2, "/product/etc/fonts_customization.xml"

    const-string v3, "/product/fonts/"

    const-string v1, "/system/fonts/"

    move-object v0, p0

    move-object v4, p1

    move-wide v5, p2

    move v7, p4

    invoke-static/range {v0 .. v7}, Landroid/graphics/fonts/SystemFonts;->getSystemFontConfigInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;

    move-result-object v0

    return-object v0
.end method

.method static blacklist getSystemFontConfigInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;
    .registers 20
    .param p0, "fontsXml"    # Ljava/lang/String;
    .param p1, "systemFontDir"    # Ljava/lang/String;
    .param p2, "oemXml"    # Ljava/lang/String;
    .param p3, "productFontDir"    # Ljava/lang/String;
    .param p5, "lastModifiedDate"    # J
    .param p7, "configVersion"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;JI)",
            "Landroid/text/FontConfig;"
        }
    .end annotation

    .line 368
    .local p4, "updatableFontMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    const-string v1, "SystemFonts"

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loading font config from "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_d} :catch_43
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_d} :catch_22

    move-object v2, p0

    :try_start_e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    invoke-static/range {p0 .. p7}, Landroid/graphics/FontListParser;->parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;

    move-result-object v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_1d} :catch_20
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_1d} :catch_1e

    return-object v0

    .line 375
    :catch_1e
    move-exception v0

    goto :goto_24

    .line 371
    :catch_20
    move-exception v0

    goto :goto_45

    .line 375
    :catch_22
    move-exception v0

    move-object v2, p0

    .line 376
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_24
    const-string v3, "Failed to parse the system font configuration."

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 377
    new-instance v1, Landroid/text/FontConfig;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    .line 378
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v11}, Landroid/text/FontConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;JI)V

    .line 377
    return-object v1

    .line 371
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :catch_43
    move-exception v0

    move-object v2, p0

    .line 372
    .local v0, "e":Ljava/io/IOException;
    :goto_45
    const-string v3, "Failed to open/read system font configurations."

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 373
    new-instance v1, Landroid/text/FontConfig;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    .line 374
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v11}, Landroid/text/FontConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;JI)V

    .line 373
    return-object v1
.end method

.method public static blacklist getSystemPreinstalledFontConfig()Landroid/text/FontConfig;
    .registers 9

    .line 341
    invoke-static {}, Lcom/android/text/flags/Flags;->newFontsFallbackXml()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 342
    const-string v0, "/system/etc/font_fallback.xml"

    .local v0, "fontsXml":Ljava/lang/String;
    goto :goto_b

    .line 344
    .end local v0    # "fontsXml":Ljava/lang/String;
    :cond_9
    const-string v0, "/system/etc/fonts.xml"

    .line 346
    .restart local v0    # "fontsXml":Ljava/lang/String;
    :goto_b
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const-string v2, "/system/fonts/"

    const-string v3, "/product/etc/fonts_customization.xml"

    const-string v4, "/product/fonts/"

    const/4 v5, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v8}, Landroid/graphics/fonts/SystemFonts;->getSystemFontConfigInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getSystemPreinstalledFontConfigFromLegacyXml()Landroid/text/FontConfig;
    .registers 8

    .line 354
    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const-string v0, "/system/etc/fonts.xml"

    const-string v1, "/system/fonts/"

    const-string v2, "/product/etc/fonts_customization.xml"

    const-string v3, "/product/fonts/"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v7}, Landroid/graphics/fonts/SystemFonts;->getSystemFontConfigInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JI)Landroid/text/FontConfig;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist mmap(Ljava/lang/String;)Ljava/nio/ByteBuffer;
    .registers 8
    .param p0, "fullPath"    # Ljava/lang/String;

    .line 94
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_23

    .line 95
    .local v0, "file":Ljava/io/FileInputStream;
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 96
    .local v1, "fileChannel":Ljava/nio/channels/FileChannel;
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    .line 97
    .local v5, "fontSize":J
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v2
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_19

    .line 98
    :try_start_15
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_23

    .line 97
    return-object v2

    .line 94
    .end local v1    # "fileChannel":Ljava/nio/channels/FileChannel;
    .end local v5    # "fontSize":J
    :catchall_19
    move-exception v1

    :try_start_1a
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception v2

    :try_start_1f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "fullPath":Ljava/lang/String;
    :goto_22
    throw v1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_23} :catch_23

    .line 98
    .end local v0    # "file":Ljava/io/FileInputStream;
    .restart local p0    # "fullPath":Ljava/lang/String;
    :catch_23
    move-exception v0

    .line 99
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    return-object v1
.end method

.method private static blacklist pushFamilyToFallback(Landroid/text/FontConfig$FontFamily;Landroid/util/ArrayMap;Ljava/util/Map;)V
    .registers 21
    .param p0, "xmlFamily"    # Landroid/text/FontConfig$FontFamily;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/FontConfig$FontFamily;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    .line 171
    .local p1, "fallbackMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;>;"
    .local p2, "cache":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/nio/ByteBuffer;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Landroid/text/FontConfig$FontFamily;->getLocaleList()Landroid/os/LocaleList;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v2

    .line 172
    .local v2, "languageTags":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/text/FontConfig$FontFamily;->getVariant()I

    move-result v9

    .line 174
    .local v9, "variant":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v3

    .line 175
    .local v10, "defaultFonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;"
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    move-object v11, v3

    .line 179
    .local v11, "specificFallbackFonts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;>;"
    invoke-virtual/range {p0 .. p0}, Landroid/text/FontConfig$FontFamily;->getFonts()[Landroid/text/FontConfig$Font;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_22
    if-ge v5, v4, :cond_47

    aget-object v6, v3, v5

    .line 180
    .local v6, "font":Landroid/text/FontConfig$Font;
    invoke-virtual {v6}, Landroid/text/FontConfig$Font;->getFontFamilyName()Ljava/lang/String;

    move-result-object v7

    .line 181
    .local v7, "fallbackName":Ljava/lang/String;
    if-nez v7, :cond_30

    .line 182
    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_44

    .line 184
    :cond_30
    invoke-virtual {v11, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    .line 185
    .local v8, "fallback":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;"
    if-nez v8, :cond_41

    .line 186
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v12

    .line 187
    invoke-virtual {v11, v7, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    :cond_41
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    .end local v6    # "font":Landroid/text/FontConfig$Font;
    .end local v7    # "fallbackName":Ljava/lang/String;
    .end local v8    # "fallback":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;"
    :goto_44
    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    .line 193
    :cond_47
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4f

    goto :goto_5d

    .line 194
    :cond_4f
    invoke-static {v0, v4}, Landroid/graphics/fonts/SystemFonts;->resolveVarFamilyType(Landroid/text/FontConfig$FontFamily;Ljava/lang/String;)I

    move-result v6

    .line 193
    const/4 v7, 0x0

    move-object v3, v10

    move-object v4, v2

    move v5, v9

    move-object/from16 v8, p2

    invoke-static/range {v3 .. v8}, Landroid/graphics/fonts/SystemFonts;->createFontFamily(Ljava/util/List;Ljava/lang/String;IIZLjava/util/Map;)Landroid/graphics/fonts/FontFamily;

    move-result-object v4

    :goto_5d
    move-object v12, v4

    .line 197
    .local v12, "defaultFamily":Landroid/graphics/fonts/FontFamily;
    const/4 v3, 0x0

    move v13, v3

    .local v13, "i":I
    :goto_60
    invoke-virtual/range {p1 .. p1}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v13, v3, :cond_be

    .line 198
    invoke-virtual {v1, v13}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Ljava/lang/String;

    .line 199
    .local v14, "name":Ljava/lang/String;
    invoke-virtual {v1, v13}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;

    .line 200
    .local v15, "familyListSet":Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v8

    .line 201
    .local v8, "identityHash":I
    iget-object v3, v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->seenXmlFamilies:Landroid/util/SparseIntArray;

    const/4 v4, -0x1

    invoke-virtual {v3, v8, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v3

    if-eq v3, v4, :cond_82

    .line 202
    goto :goto_bb

    .line 204
    :cond_82
    iget-object v3, v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->seenXmlFamilies:Landroid/util/SparseIntArray;

    const/4 v4, 0x1

    invoke-virtual {v3, v8, v4}, Landroid/util/SparseIntArray;->append(II)V

    .line 206
    invoke-virtual {v11, v14}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Ljava/util/ArrayList;

    .line 207
    .local v16, "fallback":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;"
    if-nez v16, :cond_9a

    .line 208
    if-eqz v12, :cond_bb

    .line 209
    iget-object v3, v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->familyList:Ljava/util/List;

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 212
    :cond_9a
    nop

    .line 213
    invoke-static {v0, v14}, Landroid/graphics/fonts/SystemFonts;->resolveVarFamilyType(Landroid/text/FontConfig$FontFamily;Ljava/lang/String;)I

    move-result v6

    .line 212
    const/4 v7, 0x0

    move-object/from16 v3, v16

    move-object v4, v2

    move v5, v9

    move/from16 v17, v8

    .end local v8    # "identityHash":I
    .local v17, "identityHash":I
    move-object/from16 v8, p2

    invoke-static/range {v3 .. v8}, Landroid/graphics/fonts/SystemFonts;->createFontFamily(Ljava/util/List;Ljava/lang/String;IIZLjava/util/Map;)Landroid/graphics/fonts/FontFamily;

    move-result-object v3

    .line 214
    .local v3, "family":Landroid/graphics/fonts/FontFamily;
    if-eqz v3, :cond_b4

    .line 215
    iget-object v4, v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->familyList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 216
    :cond_b4
    if-eqz v12, :cond_bb

    .line 217
    iget-object v4, v15, Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;->familyList:Ljava/util/List;

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    .end local v3    # "family":Landroid/graphics/fonts/FontFamily;
    .end local v14    # "name":Ljava/lang/String;
    .end local v15    # "familyListSet":Landroid/graphics/fonts/SystemFonts$NativeFamilyListSet;
    .end local v16    # "fallback":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/text/FontConfig$Font;>;"
    .end local v17    # "identityHash":I
    :cond_bb
    :goto_bb
    add-int/lit8 v13, v13, 0x1

    goto :goto_60

    .line 223
    .end local v13    # "i":I
    :cond_be
    return-void
.end method

.method public static blacklist resetAvailableFonts()V
    .registers 2

    .line 88
    sget-object v0, Landroid/graphics/fonts/SystemFonts;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Landroid/graphics/fonts/SystemFonts;->sAvailableFonts:Ljava/util/Set;

    .line 90
    monitor-exit v0

    .line 91
    return-void

    .line 90
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public static blacklist resolveVarFamilyType(Landroid/text/FontConfig$FontFamily;Ljava/lang/String;)I
    .registers 12
    .param p0, "xmlFamily"    # Landroid/text/FontConfig$FontFamily;
    .param p1, "familyName"    # Ljava/lang/String;

    .line 108
    const/4 v0, 0x0

    .line 109
    .local v0, "wghtCount":I
    const/4 v1, 0x0

    .line 110
    .local v1, "italCount":I
    const/4 v2, 0x0

    .line 111
    .local v2, "targetFonts":I
    const/4 v3, 0x0

    .line 113
    .local v3, "hasItalicFont":Z
    invoke-virtual {p0}, Landroid/text/FontConfig$FontFamily;->getFontList()Ljava/util/List;

    move-result-object v4

    .line 114
    .local v4, "fonts":Ljava/util/List;, "Ljava/util/List<Landroid/text/FontConfig$Font;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v5, v6, :cond_4e

    .line 115
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/text/FontConfig$Font;

    .line 117
    .local v6, "font":Landroid/text/FontConfig$Font;
    if-nez p1, :cond_20

    .line 118
    invoke-virtual {v6}, Landroid/text/FontConfig$Font;->getFontFamilyName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2b

    .line 119
    goto :goto_4b

    .line 122
    :cond_20
    invoke-virtual {v6}, Landroid/text/FontConfig$Font;->getFontFamilyName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2b

    .line 123
    goto :goto_4b

    .line 127
    :cond_2b
    invoke-virtual {v6}, Landroid/text/FontConfig$Font;->getVarTypeAxes()I

    move-result v9

    .line 128
    .local v9, "varTypeAxes":I
    if-nez v9, :cond_32

    .line 130
    return v7

    .line 133
    :cond_32
    and-int/lit8 v7, v9, 0x1

    if-eqz v7, :cond_38

    .line 134
    add-int/lit8 v0, v0, 0x1

    .line 137
    :cond_38
    and-int/lit8 v7, v9, 0x2

    if-eqz v7, :cond_3e

    .line 138
    add-int/lit8 v1, v1, 0x1

    .line 141
    :cond_3e
    invoke-virtual {v6}, Landroid/text/FontConfig$Font;->getStyle()Landroid/graphics/fonts/FontStyle;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/fonts/FontStyle;->getSlant()I

    move-result v7

    if-ne v7, v8, :cond_49

    .line 142
    const/4 v3, 0x1

    .line 144
    :cond_49
    add-int/lit8 v2, v2, 0x1

    .line 114
    .end local v6    # "font":Landroid/text/FontConfig$Font;
    .end local v9    # "varTypeAxes":I
    :goto_4b
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 147
    .end local v5    # "i":I
    :cond_4e
    const/4 v5, 0x2

    if-nez v1, :cond_5e

    .line 148
    if-ne v2, v8, :cond_56

    if-ne v0, v8, :cond_56

    .line 151
    return v8

    .line 152
    :cond_56
    if-ne v2, v5, :cond_65

    if-ne v0, v5, :cond_65

    if-eqz v3, :cond_65

    .line 156
    const/4 v5, 0x3

    return v5

    .line 158
    :cond_5e
    if-ne v1, v8, :cond_65

    .line 160
    if-ne v0, v8, :cond_65

    if-ne v2, v8, :cond_65

    .line 161
    return v5

    .line 165
    :cond_65
    return v7
.end method

.method private static blacklist scriptMatch(Landroid/os/LocaleList;Ljava/lang/String;)Z
    .registers 10
    .param p0, "localeList"    # Landroid/os/LocaleList;
    .param p1, "targetScript"    # Ljava/lang/String;

    .line 487
    const/4 v0, 0x0

    if-eqz p0, :cond_91

    invoke-virtual {p0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_91

    .line 490
    :cond_b
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    invoke-virtual {p0}, Landroid/os/LocaleList;->size()I

    move-result v2

    if-ge v1, v2, :cond_90

    .line 491
    invoke-virtual {p0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v2

    .line 492
    .local v2, "locale":Ljava/util/Locale;
    if-nez v2, :cond_1a

    .line 493
    goto/16 :goto_8b

    .line 495
    :cond_1a
    invoke-static {v2}, Landroid/text/FontConfig;->resolveScript(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 496
    .local v3, "baseScript":Ljava/lang/String;
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_26

    .line 497
    return v5

    .line 501
    :cond_26
    const-string v4, "Bopo"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "Hanb"

    if-eqz v4, :cond_37

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    .line 503
    return v5

    .line 504
    :cond_37
    const-string v4, "Hani"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v7, "Jpan"

    if-eqz v4, :cond_66

    .line 505
    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    const-string v4, "Hans"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    .line 506
    const-string v4, "Hant"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    const-string v4, "Kore"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    .line 507
    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    .line 510
    :cond_65
    return v5

    .line 512
    :cond_66
    const-string v4, "Hira"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "Hrkt"

    if-nez v4, :cond_7e

    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7e

    .line 513
    const-string v4, "Kana"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    .line 514
    :cond_7e
    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8f

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    goto :goto_8f

    .line 490
    .end local v2    # "locale":Ljava/util/Locale;
    .end local v3    # "baseScript":Ljava/lang/String;
    :cond_8b
    :goto_8b
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_c

    .line 517
    .restart local v2    # "locale":Ljava/util/Locale;
    .restart local v3    # "baseScript":Ljava/lang/String;
    :cond_8f
    :goto_8f
    return v5

    .line 521
    .end local v1    # "i":I
    .end local v2    # "locale":Ljava/util/Locale;
    .end local v3    # "baseScript":Ljava/lang/String;
    :cond_90
    return v0

    .line 488
    :cond_91
    :goto_91
    return v0
.end method
