.class public final Landroid/icu/util/ULocale$Builder;
.super Ljava/lang/Object;
.source "ULocale.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/util/ULocale;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final greylist-max-o _locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;


# direct methods
.method public constructor whitelist test-api <init>()V
    .registers 2

    .line 3373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3374
    new-instance v0, Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-direct {v0}, Landroid/icu/impl/locale/InternalLocaleBuilder;-><init>()V

    iput-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    .line 3375
    return-void
.end method


# virtual methods
.method public whitelist test-api addUnicodeLocaleAttribute(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "attribute"    # Ljava/lang/String;

    .line 3593
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->addUnicodeLocaleAttribute(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3596
    nop

    .line 3597
    return-object p0

    .line 3594
    :catch_7
    move-exception v0

    .line 3595
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api build()Landroid/icu/util/ULocale;
    .registers 3

    .line 3651
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0}, Landroid/icu/impl/locale/InternalLocaleBuilder;->getBaseLocale()Landroid/icu/impl/locale/BaseLocale;

    move-result-object v0

    iget-object v1, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->getLocaleExtensions()Landroid/icu/impl/locale/LocaleExtensions;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/icu/util/ULocale;->-$$Nest$smgetInstance(Landroid/icu/impl/locale/BaseLocale;Landroid/icu/impl/locale/LocaleExtensions;)Landroid/icu/util/ULocale;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api clear()Landroid/icu/util/ULocale$Builder;
    .registers 2

    .line 3628
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0}, Landroid/icu/impl/locale/InternalLocaleBuilder;->clear()Landroid/icu/impl/locale/InternalLocaleBuilder;

    .line 3629
    return-object p0
.end method

.method public whitelist test-api clearExtensions()Landroid/icu/util/ULocale$Builder;
    .registers 2

    .line 3640
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0}, Landroid/icu/impl/locale/InternalLocaleBuilder;->clearExtensions()Landroid/icu/impl/locale/InternalLocaleBuilder;

    .line 3641
    return-object p0
.end method

.method public whitelist test-api removeUnicodeLocaleAttribute(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "attribute"    # Ljava/lang/String;

    .line 3615
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->removeUnicodeLocaleAttribute(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3618
    nop

    .line 3619
    return-object p0

    .line 3616
    :catch_7
    move-exception v0

    .line 3617
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setExtension(CLjava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 7
    .param p1, "key"    # C
    .param p2, "value"    # Ljava/lang/String;

    .line 3544
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1, p2}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setExtension(CLjava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3547
    nop

    .line 3548
    return-object p0

    .line 3545
    :catch_7
    move-exception v0

    .line 3546
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setLanguage(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "language"    # Ljava/lang/String;

    .line 3444
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setLanguage(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3447
    nop

    .line 3448
    return-object p0

    .line 3445
    :catch_7
    move-exception v0

    .line 3446
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setLanguageTag(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 7
    .param p1, "languageTag"    # Ljava/lang/String;

    .line 3419
    new-instance v0, Landroid/icu/impl/locale/ParseStatus;

    invoke-direct {v0}, Landroid/icu/impl/locale/ParseStatus;-><init>()V

    .line 3420
    .local v0, "sts":Landroid/icu/impl/locale/ParseStatus;
    invoke-static {p1, v0}, Landroid/icu/impl/locale/LanguageTag;->parse(Ljava/lang/String;Landroid/icu/impl/locale/ParseStatus;)Landroid/icu/impl/locale/LanguageTag;

    move-result-object v1

    .line 3421
    .local v1, "tag":Landroid/icu/impl/locale/LanguageTag;
    invoke-virtual {v0}, Landroid/icu/impl/locale/ParseStatus;->isError()Z

    move-result v2

    if-nez v2, :cond_15

    .line 3424
    iget-object v2, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v2, v1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setLanguageTag(Landroid/icu/impl/locale/LanguageTag;)Landroid/icu/impl/locale/InternalLocaleBuilder;

    .line 3426
    return-object p0

    .line 3422
    :cond_15
    new-instance v2, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/ParseStatus;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/icu/impl/locale/ParseStatus;->getErrorIndex()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public whitelist test-api setLocale(Landroid/icu/util/ULocale;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "locale"    # Landroid/icu/util/ULocale;

    .line 3394
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-static {p1}, Landroid/icu/util/ULocale;->-$$Nest$mbase(Landroid/icu/util/ULocale;)Landroid/icu/impl/locale/BaseLocale;

    move-result-object v1

    invoke-static {p1}, Landroid/icu/util/ULocale;->-$$Nest$mextensions(Landroid/icu/util/ULocale;)Landroid/icu/impl/locale/LocaleExtensions;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setLocale(Landroid/icu/impl/locale/BaseLocale;Landroid/icu/impl/locale/LocaleExtensions;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_d
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_d} :catch_f

    .line 3397
    nop

    .line 3398
    return-object p0

    .line 3395
    :catch_f
    move-exception v0

    .line 3396
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setRegion(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "region"    # Ljava/lang/String;

    .line 3488
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setRegion(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3491
    nop

    .line 3492
    return-object p0

    .line 3489
    :catch_7
    move-exception v0

    .line 3490
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setScript(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "script"    # Ljava/lang/String;

    .line 3464
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setScript(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3467
    nop

    .line 3468
    return-object p0

    .line 3465
    :catch_7
    move-exception v0

    .line 3466
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setUnicodeLocaleKeyword(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;

    .line 3573
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1, p2}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setUnicodeLocaleKeyword(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3576
    nop

    .line 3577
    return-object p0

    .line 3574
    :catch_7
    move-exception v0

    .line 3575
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public whitelist test-api setVariant(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;
    .registers 6
    .param p1, "variant"    # Ljava/lang/String;

    .line 3513
    :try_start_0
    iget-object v0, p0, Landroid/icu/util/ULocale$Builder;->_locbld:Landroid/icu/impl/locale/InternalLocaleBuilder;

    invoke-virtual {v0, p1}, Landroid/icu/impl/locale/InternalLocaleBuilder;->setVariant(Ljava/lang/String;)Landroid/icu/impl/locale/InternalLocaleBuilder;
    :try_end_5
    .catch Landroid/icu/impl/locale/LocaleSyntaxException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3516
    nop

    .line 3517
    return-object p0

    .line 3514
    :catch_7
    move-exception v0

    .line 3515
    .local v0, "e":Landroid/icu/impl/locale/LocaleSyntaxException;
    new-instance v1, Landroid/icu/util/IllformedLocaleException;

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/icu/impl/locale/LocaleSyntaxException;->getErrorIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/util/IllformedLocaleException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method
