.class public Lorg/apache/xalan/templates/AVT;
.super Ljava/lang/Object;
.source "AVT.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lorg/apache/xalan/templates/XSLTVisitable;


# static fields
.field private static final greylist INIT_BUFFER_CHUNK_BITS:I = 0x8

.field private static final greylist USE_OBJECT_POOL:Z = false

.field static final whitelist serialVersionUID:J = 0x47b707542b5c3003L


# instance fields
.field private greylist m_name:Ljava/lang/String;

.field private greylist m_parts:Ljava/util/Vector;

.field private greylist m_rawName:Ljava/lang/String;

.field private greylist m_simpleString:Ljava/lang/String;

.field private greylist m_uri:Ljava/lang/String;


# direct methods
.method public constructor greylist <init>(Lorg/apache/xalan/processor/StylesheetHandler;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/apache/xalan/templates/ElemTemplateElement;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    .line 166
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x0

    .line 61
    iput-object v4, v0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    .line 67
    iput-object v4, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    move-object/from16 v5, p2

    .line 168
    iput-object v5, v0, Lorg/apache/xalan/templates/AVT;->m_uri:Ljava/lang/String;

    .line 169
    iput-object v2, v0, Lorg/apache/xalan/templates/AVT;->m_name:Ljava/lang/String;

    move-object/from16 v5, p4

    .line 170
    iput-object v5, v0, Lorg/apache/xalan/templates/AVT;->m_rawName:Ljava/lang/String;

    .line 172
    new-instance v5, Ljava/util/StringTokenizer;

    const-string v6, "{}\"\'"

    const/4 v7, 0x1

    invoke-direct {v5, v3, v6, v7}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 174
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v6

    const/4 v8, 0x2

    if-ge v6, v8, :cond_2d

    .line 178
    iput-object v3, v0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    goto/16 :goto_197

    .line 188
    :cond_2d
    new-instance v8, Lorg/apache/xml/utils/FastStringBuffer;

    const/4 v9, 0x6

    invoke-direct {v8, v9}, Lorg/apache/xml/utils/FastStringBuffer;-><init>(I)V

    .line 189
    new-instance v10, Lorg/apache/xml/utils/FastStringBuffer;

    invoke-direct {v10, v9}, Lorg/apache/xml/utils/FastStringBuffer;-><init>(I)V

    .line 193
    new-instance v9, Ljava/util/Vector;

    add-int/2addr v6, v7

    invoke-direct {v9, v6}, Ljava/util/Vector;-><init>(I)V

    iput-object v9, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    move-object v6, v4

    move-object v9, v6

    .line 199
    :goto_42
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_180

    if-eqz v6, :cond_4d

    move-object v11, v4

    goto :goto_56

    .line 207
    :cond_4d
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v16, v11

    move-object v11, v6

    move-object/from16 v6, v16

    .line 209
    :goto_56
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v13, v7, :cond_160

    .line 211
    invoke-virtual {v6, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v14, 0x22

    if-eq v13, v14, :cond_159

    const/16 v15, 0x27

    if-eq v13, v15, :cond_159

    const/16 v15, 0x7d

    const/16 v14, 0x7b

    if-eq v13, v14, :cond_a1

    if-eq v13, v15, :cond_78

    .line 387
    invoke-virtual {v8, v6}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    move-object/from16 v7, p6

    move-object v13, v4

    goto/16 :goto_14c

    .line 353
    :cond_78
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v6

    .line 355
    const-string v11, "}"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8d

    .line 359
    invoke-virtual {v8, v6}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    :goto_87
    move-object/from16 v7, p6

    move-object v6, v4

    move-object v13, v6

    goto/16 :goto_167

    .line 369
    :cond_8d
    :try_start_8d
    const-string v13, "WG_FOUND_CURLYBRACE"

    invoke-virtual {v1, v13, v4}, Lorg/apache/xalan/processor/StylesheetHandler;->warn(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_92
    .catch Lorg/xml/sax/SAXException; {:try_start_8d .. :try_end_92} :catch_9a
    .catchall {:try_start_8d .. :try_end_92} :catchall_173

    .line 376
    invoke-virtual {v8, v11}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    move-object/from16 v7, p6

    move-object v13, v4

    goto/16 :goto_167

    :catch_9a
    move-exception v0

    .line 373
    new-instance v1, Ljavax/xml/transform/TransformerException;

    invoke-direct {v1, v0}, Ljavax/xml/transform/TransformerException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 228
    :cond_a1
    :try_start_a1
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v11

    .line 230
    const-string v6, "{"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b6

    .line 234
    invoke-virtual {v8, v11}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_87

    :catch_b1
    move-object/from16 v7, p6

    move-object v13, v4

    goto/16 :goto_14e

    .line 251
    :cond_b6
    invoke-virtual {v8}, Lorg/apache/xml/utils/FastStringBuffer;->length()I

    move-result v6

    if-lez v6, :cond_d3

    .line 253
    iget-object v6, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    new-instance v13, Lorg/apache/xalan/templates/AVTPartSimple;
    :try_end_c0
    .catch Ljava/util/NoSuchElementException; {:try_start_a1 .. :try_end_c0} :catch_b1
    .catchall {:try_start_a1 .. :try_end_c0} :catchall_173

    :try_start_c0
    invoke-virtual {v8}, Lorg/apache/xml/utils/FastStringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v13, v4}, Lorg/apache/xalan/templates/AVTPartSimple;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 254
    invoke-virtual {v8, v12}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    goto :goto_d3

    :catch_ce
    move-object/from16 v7, p6

    :catch_d0
    const/4 v13, 0x0

    goto/16 :goto_14e

    .line 257
    :cond_d3
    :goto_d3
    invoke-virtual {v10, v12}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    :goto_d6
    if-eqz v11, :cond_149

    .line 261
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v7, :cond_13e

    .line 263
    invoke-virtual {v11, v12}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x22

    if-eq v4, v6, :cond_11c

    const/16 v13, 0x27

    if-eq v4, v13, :cond_11c

    if-eq v4, v14, :cond_110

    if-eq v4, v15, :cond_f6

    .line 321
    invoke-virtual {v10, v11}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    .line 323
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v11

    goto :goto_d6

    .line 306
    :cond_f6
    invoke-virtual {v8, v12}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    .line 309
    invoke-virtual {v10}, Lorg/apache/xml/utils/FastStringBuffer;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_fd
    .catch Ljava/util/NoSuchElementException; {:try_start_c0 .. :try_end_fd} :catch_ce
    .catchall {:try_start_c0 .. :try_end_fd} :catchall_173

    move-object/from16 v7, p6

    :try_start_ff
    invoke-virtual {v1, v4, v7}, Lorg/apache/xalan/processor/StylesheetHandler;->createXPath(Ljava/lang/String;Lorg/apache/xalan/templates/ElemTemplateElement;)Lorg/apache/xpath/XPath;

    move-result-object v4

    .line 311
    iget-object v6, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    new-instance v13, Lorg/apache/xalan/templates/AVTPartXPath;

    invoke-direct {v13, v4}, Lorg/apache/xalan/templates/AVTPartXPath;-><init>(Lorg/apache/xpath/XPath;)V

    invoke-virtual {v6, v13}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const/4 v7, 0x1

    const/4 v11, 0x0

    goto :goto_d6

    :cond_110
    move-object/from16 v7, p6

    .line 294
    const-string v4, "ER_NO_CURLYBRACE"
    :try_end_114
    .catch Ljava/util/NoSuchElementException; {:try_start_ff .. :try_end_114} :catch_d0
    .catchall {:try_start_ff .. :try_end_114} :catchall_173

    const/4 v13, 0x0

    :try_start_115
    invoke-static {v4, v13}, Lorg/apache/xalan/res/XSLMessages;->createMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    move-object v11, v13

    :goto_11a
    const/4 v7, 0x1

    goto :goto_d6

    :cond_11c
    move-object/from16 v7, p6

    const/4 v13, 0x0

    .line 270
    invoke-virtual {v10, v11}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    .line 275
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v4
    :try_end_126
    .catch Ljava/util/NoSuchElementException; {:try_start_115 .. :try_end_126} :catch_14e
    .catchall {:try_start_115 .. :try_end_126} :catchall_173

    .line 277
    :goto_126
    :try_start_126
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_136

    .line 279
    invoke-virtual {v10, v4}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    .line 281
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v4

    goto :goto_126

    :catch_134
    move-object v11, v4

    goto :goto_14e

    .line 284
    :cond_136
    invoke-virtual {v10, v4}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v11
    :try_end_13d
    .catch Ljava/util/NoSuchElementException; {:try_start_126 .. :try_end_13d} :catch_134
    .catchall {:try_start_126 .. :try_end_13d} :catchall_173

    goto :goto_11a

    :cond_13e
    move-object/from16 v7, p6

    const/4 v13, 0x0

    .line 331
    :try_start_141
    invoke-virtual {v10, v11}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    .line 333
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v11
    :try_end_148
    .catch Ljava/util/NoSuchElementException; {:try_start_141 .. :try_end_148} :catch_14e
    .catchall {:try_start_141 .. :try_end_148} :catchall_173

    goto :goto_11a

    :cond_149
    move-object/from16 v7, p6

    const/4 v13, 0x0

    :goto_14c
    move-object v6, v11

    goto :goto_167

    .line 347
    :catch_14e
    :goto_14e
    const-string v4, "ER_ILLEGAL_ATTRIBUTE_VALUE"

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v6}, Lorg/apache/xalan/res/XSLMessages;->createMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    goto :goto_14c

    :cond_159
    move-object/from16 v7, p6

    move-object v13, v4

    .line 218
    invoke-virtual {v8, v6}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_14c

    :cond_160
    move-object/from16 v7, p6

    move-object v13, v4

    .line 395
    invoke-virtual {v8, v6}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_14c

    :goto_167
    if-eqz v9, :cond_17c

    .line 402
    :try_start_169
    const-string v2, "WG_ATTR_TEMPLATE"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/apache/xalan/processor/StylesheetHandler;->warn(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_172
    .catch Lorg/xml/sax/SAXException; {:try_start_169 .. :try_end_172} :catch_175
    .catchall {:try_start_169 .. :try_end_172} :catchall_173

    goto :goto_180

    :catchall_173
    move-exception v0

    .line 429
    throw v0

    :catch_175
    move-exception v0

    .line 407
    new-instance v1, Ljavax/xml/transform/TransformerException;

    invoke-direct {v1, v0}, Ljavax/xml/transform/TransformerException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_17c
    move-object v4, v13

    const/4 v7, 0x1

    goto/16 :goto_42

    .line 414
    :cond_180
    :goto_180
    invoke-virtual {v8}, Lorg/apache/xml/utils/FastStringBuffer;->length()I

    move-result v1

    if-lez v1, :cond_197

    .line 416
    iget-object v1, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    new-instance v2, Lorg/apache/xalan/templates/AVTPartSimple;

    invoke-virtual {v8}, Lorg/apache/xml/utils/FastStringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/xalan/templates/AVTPartSimple;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 417
    invoke-virtual {v8, v12}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    .line 432
    :cond_197
    :goto_197
    iget-object v1, v0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    if-nez v1, :cond_1a3

    iget-object v1, v0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    if-nez v1, :cond_1a3

    .line 436
    const-string v1, ""

    iput-object v1, v0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    :cond_1a3
    return-void
.end method

.method private final greylist getBuffer()Lorg/apache/xml/utils/FastStringBuffer;
    .registers 2

    .line 611
    new-instance p0, Lorg/apache/xml/utils/FastStringBuffer;

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lorg/apache/xml/utils/FastStringBuffer;-><init>(I)V

    return-object p0
.end method


# virtual methods
.method public greylist callVisitors(Lorg/apache/xalan/templates/XSLTVisitor;)V
    .registers 5

    .line 586
    invoke-virtual {p1, p0}, Lorg/apache/xalan/templates/XSLTVisitor;->visitAVT(Lorg/apache/xalan/templates/AVT;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    if-eqz v0, :cond_1f

    .line 588
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1f

    .line 592
    iget-object v2, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/xalan/templates/AVTPart;

    .line 594
    invoke-interface {v2, p1}, Lorg/apache/xalan/templates/XSLTVisitable;->callVisitors(Lorg/apache/xalan/templates/XSLTVisitor;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1f
    return-void
.end method

.method public greylist canTraverseOutsideSubtree()Z
    .registers 5

    .line 540
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 542
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    move v2, v1

    :goto_a
    if-ge v2, v0, :cond_1f

    .line 546
    iget-object v3, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/xalan/templates/AVTPart;

    .line 548
    invoke-virtual {v3}, Lorg/apache/xalan/templates/AVTPart;->canTraverseOutsideSubtree()Z

    move-result v3

    if-eqz v3, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1f
    return v1
.end method

.method public greylist evaluate(Lorg/apache/xpath/XPathContext;ILorg/apache/xml/utils/PrefixResolver;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    .line 490
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 492
    :cond_5
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    if-eqz v0, :cond_33

    .line 493
    invoke-direct {p0}, Lorg/apache/xalan/templates/AVT;->getBuffer()Lorg/apache/xml/utils/FastStringBuffer;

    move-result-object v0

    .line 495
    iget-object v1, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_27

    .line 498
    :try_start_17
    iget-object v4, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/xalan/templates/AVTPart;

    .line 499
    invoke-virtual {v4, p1, v0, p2, p3}, Lorg/apache/xalan/templates/AVTPart;->evaluate(Lorg/apache/xpath/XPathContext;Lorg/apache/xml/utils/FastStringBuffer;ILorg/apache/xml/utils/PrefixResolver;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 501
    :cond_27
    invoke-virtual {v0}, Lorg/apache/xml/utils/FastStringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_25

    .line 506
    invoke-virtual {v0, v2}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    return-object p0

    :goto_2f
    invoke-virtual {v0, v2}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    .line 508
    throw p0

    .line 511
    :cond_33
    const-string p0, ""

    return-object p0
.end method

.method public greylist fixupVariables(Ljava/util/Vector;I)V
    .registers 6

    .line 568
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    if-eqz v0, :cond_19

    .line 570
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_19

    .line 574
    iget-object v2, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/xalan/templates/AVTPart;

    .line 576
    invoke-virtual {v2, p1, p2}, Lorg/apache/xalan/templates/AVTPart;->fixupVariables(Ljava/util/Vector;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_19
    return-void
.end method

.method public greylist getName()Ljava/lang/String;
    .registers 1

    .line 110
    iget-object p0, p0, Lorg/apache/xalan/templates/AVT;->m_name:Ljava/lang/String;

    return-object p0
.end method

.method public greylist getRawName()Ljava/lang/String;
    .registers 1

    .line 84
    iget-object p0, p0, Lorg/apache/xalan/templates/AVT;->m_rawName:Ljava/lang/String;

    return-object p0
.end method

.method public greylist getSimpleString()Ljava/lang/String;
    .registers 6

    .line 448
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 451
    :cond_5
    iget-object v0, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    if-eqz v0, :cond_37

    .line 452
    invoke-direct {p0}, Lorg/apache/xalan/templates/AVT;->getBuffer()Lorg/apache/xml/utils/FastStringBuffer;

    move-result-object v0

    .line 455
    iget-object v1, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_2b

    .line 458
    :try_start_17
    iget-object v4, p0, Lorg/apache/xalan/templates/AVT;->m_parts:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/xalan/templates/AVTPart;

    .line 459
    invoke-virtual {v4}, Lorg/apache/xalan/templates/AVTPart;->getSimpleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/apache/xml/utils/FastStringBuffer;->append(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :catchall_29
    move-exception p0

    goto :goto_33

    .line 461
    :cond_2b
    invoke-virtual {v0}, Lorg/apache/xml/utils/FastStringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_29

    .line 466
    invoke-virtual {v0, v2}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    return-object p0

    :goto_33
    invoke-virtual {v0, v2}, Lorg/apache/xml/utils/FastStringBuffer;->setLength(I)V

    .line 468
    throw p0

    .line 471
    :cond_37
    const-string p0, ""

    return-object p0
.end method

.method public greylist getURI()Ljava/lang/String;
    .registers 1

    .line 136
    iget-object p0, p0, Lorg/apache/xalan/templates/AVT;->m_uri:Ljava/lang/String;

    return-object p0
.end method

.method public greylist isContextInsensitive()Z
    .registers 1

    .line 528
    iget-object p0, p0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public greylist isSimple()Z
    .registers 1

    .line 604
    iget-object p0, p0, Lorg/apache/xalan/templates/AVT;->m_simpleString:Ljava/lang/String;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public greylist setName(Ljava/lang/String;)V
    .registers 2

    .line 120
    iput-object p1, p0, Lorg/apache/xalan/templates/AVT;->m_name:Ljava/lang/String;

    return-void
.end method

.method public greylist setRawName(Ljava/lang/String;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lorg/apache/xalan/templates/AVT;->m_rawName:Ljava/lang/String;

    return-void
.end method

.method public greylist setURI(Ljava/lang/String;)V
    .registers 2

    .line 146
    iput-object p1, p0, Lorg/apache/xalan/templates/AVT;->m_uri:Ljava/lang/String;

    return-void
.end method
