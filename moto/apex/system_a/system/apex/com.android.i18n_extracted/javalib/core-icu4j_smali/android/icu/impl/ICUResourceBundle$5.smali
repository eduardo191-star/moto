.class Landroid/icu/impl/ICUResourceBundle$5;
.super Landroid/icu/impl/ICUResourceBundle$Loader;
.source "ICUResourceBundle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$baseName:Ljava/lang/String;

.field final synthetic blacklist val$defaultID:Ljava/lang/String;

.field final synthetic blacklist val$fullName:Ljava/lang/String;

.field final synthetic blacklist val$localeID:Ljava/lang/String;

.field final synthetic blacklist val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

.field final synthetic blacklist val$origLocaleID:Ljava/lang/String;

.field final synthetic blacklist val$root:Ljava/lang/ClassLoader;


# direct methods
.method constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 1410
    iput-object p1, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$fullName:Ljava/lang/String;

    iput-object p2, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iput-object p3, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$localeID:Ljava/lang/String;

    iput-object p4, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    iput-object p5, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    iput-object p6, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iput-object p7, p0, Landroid/icu/impl/ICUResourceBundle$5;->val$origLocaleID:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/icu/impl/ICUResourceBundle$Loader;-><init>(Landroid/icu/impl/ICUResourceBundle$Loader-IA;)V

    return-void
.end method


# virtual methods
.method public blacklist load()Landroid/icu/impl/ICUResourceBundle;
    .registers 21

    .line 1413
    move-object/from16 v0, p0

    invoke-static {}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sfgetDEBUG()Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creating "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$fullName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1421
    :cond_22
    iget-object v1, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_30

    const-string v1, "root"

    goto :goto_32

    :cond_30
    const-string v1, ""

    .line 1422
    .local v1, "rootLocale":Ljava/lang/String;
    :goto_32
    iget-object v3, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$localeID:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3c

    move-object v3, v1

    goto :goto_3e

    :cond_3c
    iget-object v3, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$localeID:Ljava/lang/String;

    .line 1423
    .local v3, "localeName":Ljava/lang/String;
    :goto_3e
    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v5, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    invoke-static {v4, v3, v5}, Landroid/icu/impl/ICUResourceBundle;->createBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v9

    .line 1425
    .local v9, "b":Landroid/icu/impl/ICUResourceBundle;
    invoke-static {}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sfgetDEBUG()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_86

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "The bundle created is: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " and openType="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " and bundle.getNoFallback="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v9, :cond_7a

    invoke-static {v9}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$mgetNoFallback(Landroid/icu/impl/ICUResourceBundle;)Z

    move-result v7

    if-eqz v7, :cond_7a

    const/4 v7, 0x1

    goto :goto_7b

    :cond_7a
    move v7, v5

    :goto_7b
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1426
    :cond_86
    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    sget-object v6, Landroid/icu/impl/ICUResourceBundle$OpenType;->DIRECT:Landroid/icu/impl/ICUResourceBundle$OpenType;

    if-eq v4, v6, :cond_158

    if-eqz v9, :cond_96

    invoke-static {v9}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$mgetNoFallback(Landroid/icu/impl/ICUResourceBundle;)Z

    move-result v4

    if-eqz v4, :cond_96

    goto/16 :goto_158

    .line 1442
    :cond_96
    if-nez v9, :cond_f9

    .line 1443
    iget-object v2, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    .line 1444
    .local v2, "localOpenType":Landroid/icu/impl/ICUResourceBundle$OpenType;
    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    sget-object v5, Landroid/icu/impl/ICUResourceBundle$OpenType;->LOCALE_DEFAULT_ROOT:Landroid/icu/impl/ICUResourceBundle$OpenType;

    if-ne v4, v5, :cond_aa

    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_aa

    .line 1445
    sget-object v2, Landroid/icu/impl/ICUResourceBundle$OpenType;->LOCALE_ROOT:Landroid/icu/impl/ICUResourceBundle$OpenType;

    .line 1447
    :cond_aa
    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$origLocaleID:Ljava/lang/String;

    if-eqz v4, :cond_b1

    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$origLocaleID:Ljava/lang/String;

    goto :goto_b2

    :cond_b1
    move-object v4, v3

    .line 1448
    .local v4, "origLocaleName":Ljava/lang/String;
    :goto_b2
    iget-object v5, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    invoke-static {v3, v4, v5}, Landroid/icu/impl/ICUResourceBundle;->getParentLocaleID(Ljava/lang/String;Ljava/lang/String;Landroid/icu/impl/ICUResourceBundle$OpenType;)Ljava/lang/String;

    move-result-object v5

    .line 1449
    .local v5, "fallbackLocaleID":Ljava/lang/String;
    if-eqz v5, :cond_c9

    .line 1450
    iget-object v10, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v13, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v14, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    move-object v11, v5

    move-object v12, v4

    move-object v15, v2

    invoke-static/range {v10 .. v15}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sminstantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v6

    move-object v9, v6

    .end local v9    # "b":Landroid/icu/impl/ICUResourceBundle;
    .local v6, "b":Landroid/icu/impl/ICUResourceBundle;
    goto :goto_f8

    .line 1452
    .end local v6    # "b":Landroid/icu/impl/ICUResourceBundle;
    .restart local v9    # "b":Landroid/icu/impl/ICUResourceBundle;
    :cond_c9
    sget-object v6, Landroid/icu/impl/ICUResourceBundle$OpenType;->LOCALE_DEFAULT_ROOT:Landroid/icu/impl/ICUResourceBundle$OpenType;

    if-ne v2, v6, :cond_e5

    iget-object v6, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    .line 1453
    invoke-static {v6, v3}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$smlocaleIDStartsWithLangSubtag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_e5

    .line 1455
    iget-object v10, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v11, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v13, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v14, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    const/4 v12, 0x0

    move-object v15, v2

    invoke-static/range {v10 .. v15}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sminstantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v6

    move-object v9, v6

    .end local v9    # "b":Landroid/icu/impl/ICUResourceBundle;
    .restart local v6    # "b":Landroid/icu/impl/ICUResourceBundle;
    goto :goto_f8

    .line 1456
    .end local v6    # "b":Landroid/icu/impl/ICUResourceBundle;
    .restart local v9    # "b":Landroid/icu/impl/ICUResourceBundle;
    :cond_e5
    sget-object v6, Landroid/icu/impl/ICUResourceBundle$OpenType;->LOCALE_ONLY:Landroid/icu/impl/ICUResourceBundle$OpenType;

    if-eq v2, v6, :cond_f8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_f8

    .line 1458
    iget-object v6, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v7, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    invoke-static {v6, v1, v7}, Landroid/icu/impl/ICUResourceBundle;->createBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v6

    move-object v9, v6

    .line 1461
    .end local v2    # "localOpenType":Landroid/icu/impl/ICUResourceBundle$OpenType;
    .end local v4    # "origLocaleName":Ljava/lang/String;
    .end local v5    # "fallbackLocaleID":Ljava/lang/String;
    :cond_f8
    :goto_f8
    goto :goto_157

    .line 1462
    :cond_f9
    const/4 v10, 0x0

    .line 1463
    .local v10, "parent":Landroid/icu/util/UResourceBundle;
    invoke-virtual {v9}, Landroid/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object v11

    .line 1464
    .end local v3    # "localeName":Ljava/lang/String;
    .local v11, "localeName":Ljava/lang/String;
    const/16 v3, 0x5f

    invoke-virtual {v11, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v12

    .line 1467
    .local v12, "i":I
    move-object v3, v9

    check-cast v3, Landroid/icu/impl/ICUResourceBundleImpl$ResourceTable;

    const-string v4, "%%Parent"

    invoke-virtual {v3, v4}, Landroid/icu/impl/ICUResourceBundleImpl$ResourceTable;->findString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 1468
    .local v19, "parentLocaleName":Ljava/lang/String;
    if-eqz v19, :cond_125

    .line 1469
    iget-object v13, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v2, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v3, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    iget-object v4, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    const/4 v15, 0x0

    move-object/from16 v14, v19

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    invoke-static/range {v13 .. v18}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sminstantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v10

    goto :goto_14d

    .line 1470
    :cond_125
    if-eq v12, v2, :cond_139

    .line 1471
    iget-object v2, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    invoke-virtual {v11, v5, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v6, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    iget-object v7, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sminstantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v10

    goto :goto_14d

    .line 1472
    :cond_139
    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14d

    .line 1473
    iget-object v3, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$baseName:Ljava/lang/String;

    iget-object v6, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$defaultID:Ljava/lang/String;

    iget-object v7, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$root:Ljava/lang/ClassLoader;

    iget-object v8, v0, Landroid/icu/impl/ICUResourceBundle$5;->val$openType:Landroid/icu/impl/ICUResourceBundle$OpenType;

    const/4 v5, 0x0

    move-object v4, v1

    invoke-static/range {v3 .. v8}, Landroid/icu/impl/ICUResourceBundle;->-$$Nest$sminstantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/icu/impl/ICUResourceBundle$OpenType;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v10

    .line 1476
    :cond_14d
    :goto_14d
    invoke-virtual {v9, v10}, Landroid/icu/impl/ICUResourceBundle;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_156

    .line 1477
    invoke-virtual {v9, v10}, Landroid/icu/impl/ICUResourceBundle;->setParent(Ljava/util/ResourceBundle;)V

    .line 1480
    .end local v10    # "parent":Landroid/icu/util/UResourceBundle;
    .end local v12    # "i":I
    .end local v19    # "parentLocaleName":Ljava/lang/String;
    :cond_156
    move-object v3, v11

    .end local v11    # "localeName":Ljava/lang/String;
    .restart local v3    # "localeName":Ljava/lang/String;
    :goto_157
    return-object v9

    .line 1438
    :cond_158
    :goto_158
    return-object v9
.end method
