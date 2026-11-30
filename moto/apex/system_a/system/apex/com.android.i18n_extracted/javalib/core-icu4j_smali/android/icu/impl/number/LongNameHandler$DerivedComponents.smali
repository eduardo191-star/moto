.class Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
.super Ljava/lang/Object;
.source "LongNameHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/impl/number/LongNameHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DerivedComponents"
.end annotation


# instance fields
.field private blacklist value0:Ljava/lang/String;

.field private blacklist value1:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "structure"    # Ljava/lang/String;

    .line 511
    const-string v0, "compound"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 558
    const-string v1, ""

    iput-object v1, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0:Ljava/lang/String;

    iput-object v1, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1:Ljava/lang/String;

    .line 513
    :try_start_b
    const-string v1, "android/icu/impl/data/icudt75b"

    const-string v2, "grammaticalFeatures"

    .line 514
    invoke-static {v1, v2}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 516
    .local v1, "derivationsBundle":Landroid/icu/impl/ICUResourceBundle;
    const-string v2, "grammaticalData"

    invoke-virtual {v1, v2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/ICUResourceBundle;

    move-object v1, v2

    .line 517
    const-string v2, "derivations"

    invoke-virtual {v1, v2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/ICUResourceBundle;
    :try_end_26
    .catch Ljava/util/MissingResourceException; {:try_start_b .. :try_end_26} :catch_76

    move-object v1, v2

    .line 523
    :try_start_27
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/ICUResourceBundle;
    :try_end_31
    .catch Ljava/util/MissingResourceException; {:try_start_27 .. :try_end_31} :catch_32

    .line 526
    .local v2, "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    goto :goto_3c

    .line 524
    .end local v2    # "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    :catch_32
    move-exception v2

    .line 525
    .local v2, "e":Ljava/util/MissingResourceException;
    :try_start_33
    const-string v3, "root"

    invoke-virtual {v1, v3}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/ICUResourceBundle;

    move-object v2, v3

    .line 528
    .local v2, "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    :goto_3c
    const-string v3, "component"

    invoke-virtual {v2, v3}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/ICUResourceBundle;

    move-object v2, v3

    .line 529
    invoke-virtual {v2, p2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/ICUResourceBundle;

    move-object v2, v3

    .line 530
    invoke-virtual {v2, p3}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/ICUResourceBundle;

    move-object v2, v3

    .line 532
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/icu/impl/ICUResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 533
    .local v3, "value":Ljava/lang/String;
    invoke-virtual {v3, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_62

    .line 534
    iput-object v5, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0:Ljava/lang/String;

    goto :goto_64

    .line 536
    :cond_62
    iput-object v3, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0:Ljava/lang/String;

    .line 539
    :goto_64
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/icu/impl/ICUResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 540
    invoke-virtual {v3, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_73

    .line 541
    iput-object v5, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1:Ljava/lang/String;

    goto :goto_75

    .line 543
    :cond_73
    iput-object v3, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1:Ljava/lang/String;
    :try_end_75
    .catch Ljava/util/MissingResourceException; {:try_start_33 .. :try_end_75} :catch_76

    .line 547
    .end local v1    # "derivationsBundle":Landroid/icu/impl/ICUResourceBundle;
    .end local v2    # "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    .end local v3    # "value":Ljava/lang/String;
    :goto_75
    goto :goto_77

    .line 545
    :catch_76
    move-exception v0

    .line 548
    :goto_77
    return-void
.end method


# virtual methods
.method blacklist value0(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "compoundValue"    # Ljava/lang/String;

    .line 551
    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0:Ljava/lang/String;

    goto :goto_8

    :cond_7
    move-object v0, p1

    :goto_8
    return-object v0
.end method

.method blacklist value1(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "compoundValue"    # Ljava/lang/String;

    .line 555
    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1:Ljava/lang/String;

    goto :goto_8

    :cond_7
    move-object v0, p1

    :goto_8
    return-object v0
.end method
