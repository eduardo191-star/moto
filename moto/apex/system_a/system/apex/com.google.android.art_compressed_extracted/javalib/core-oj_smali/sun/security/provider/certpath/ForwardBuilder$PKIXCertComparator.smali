.class Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;
.super Ljava/lang/Object;
.source "ForwardBuilder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/security/provider/certpath/ForwardBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PKIXCertComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/security/cert/X509Certificate;",
        ">;"
    }
.end annotation


# static fields
.field static final blacklist METHOD_NME:Ljava/lang/String; = "PKIXCertComparator.compare()"


# instance fields
.field private final blacklist certSkidSelector:Ljava/security/cert/X509CertSelector;

.field private final blacklist trustedSubjectDNs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljavax/security/auth/x500/X500Principal;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/util/Set;Lsun/security/x509/X509CertImpl;)V
    .registers 4
    .param p2, "previousCert"    # Lsun/security/x509/X509CertImpl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljavax/security/auth/x500/X500Principal;",
            ">;",
            "Lsun/security/x509/X509CertImpl;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 446
    .local p1, "trustedSubjectDNs":Ljava/util/Set;, "Ljava/util/Set<Ljavax/security/auth/x500/X500Principal;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 447
    iput-object p1, p0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    .line 448
    invoke-direct {p0, p2}, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->getSelector(Lsun/security/x509/X509CertImpl;)Ljava/security/cert/X509CertSelector;

    move-result-object v0

    iput-object v0, p0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->certSkidSelector:Ljava/security/cert/X509CertSelector;

    .line 449
    return-void
.end method

.method private blacklist getSelector(Lsun/security/x509/X509CertImpl;)Ljava/security/cert/X509CertSelector;
    .registers 5
    .param p1, "previousCert"    # Lsun/security/x509/X509CertImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 457
    if-eqz p1, :cond_18

    .line 458
    nop

    .line 459
    invoke-virtual {p1}, Lsun/security/x509/X509CertImpl;->getAuthorityKeyIdentifierExtension()Lsun/security/x509/AuthorityKeyIdentifierExtension;

    move-result-object v0

    .line 460
    .local v0, "akidExt":Lsun/security/x509/AuthorityKeyIdentifierExtension;
    if-eqz v0, :cond_18

    .line 461
    invoke-virtual {v0}, Lsun/security/x509/AuthorityKeyIdentifierExtension;->getEncodedKeyIdentifier()[B

    move-result-object v1

    .line 462
    .local v1, "skid":[B
    if-eqz v1, :cond_18

    .line 463
    new-instance v2, Ljava/security/cert/X509CertSelector;

    invoke-direct {v2}, Ljava/security/cert/X509CertSelector;-><init>()V

    .line 464
    .local v2, "selector":Ljava/security/cert/X509CertSelector;
    invoke-virtual {v2, v1}, Ljava/security/cert/X509CertSelector;->setSubjectKeyIdentifier([B)V

    .line 465
    return-object v2

    .line 469
    .end local v0    # "akidExt":Lsun/security/x509/AuthorityKeyIdentifierExtension;
    .end local v1    # "skid":[B
    .end local v2    # "selector":Ljava/security/cert/X509CertSelector;
    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic whitelist test-api compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 438
    check-cast p1, Ljava/security/cert/X509Certificate;

    check-cast p2, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0, p1, p2}, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->compare(Ljava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;)I

    move-result p1

    return p1
.end method

.method public blacklist compare(Ljava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;)I
    .registers 22
    .param p1, "oCert1"    # Ljava/security/cert/X509Certificate;
    .param p2, "oCert2"    # Ljava/security/cert/X509Certificate;

    .line 491
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p2}, Ljava/security/cert/Certificate;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    return v1

    .line 494
    :cond_a
    iget-object v1, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->certSkidSelector:Ljava/security/cert/X509CertSelector;

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz v1, :cond_26

    .line 495
    iget-object v1, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->certSkidSelector:Ljava/security/cert/X509CertSelector;

    move-object/from16 v4, p1

    invoke-virtual {v1, v4}, Ljava/security/cert/X509CertSelector;->match(Ljava/security/cert/Certificate;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 496
    return v3

    .line 498
    :cond_1b
    iget-object v1, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->certSkidSelector:Ljava/security/cert/X509CertSelector;

    move-object/from16 v5, p2

    invoke-virtual {v1, v5}, Ljava/security/cert/X509CertSelector;->match(Ljava/security/cert/Certificate;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 499
    return v2

    .line 494
    :cond_26
    move-object/from16 v4, p1

    move-object/from16 v5, p2

    .line 503
    :cond_2a
    invoke-virtual {v4}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v1

    .line 504
    .local v1, "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v6

    .line 505
    .local v6, "cIssuer2":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v1}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v7

    .line 506
    .local v7, "cIssuer1Name":Lsun/security/x509/X500Name;
    invoke-static {v6}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v8

    .line 508
    .local v8, "cIssuer2Name":Lsun/security/x509/X500Name;
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v9

    if-eqz v9, :cond_70

    .line 509
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "PKIXCertComparator.compare() o1 Issuer:  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 510
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "PKIXCertComparator.compare() o2 Issuer:  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 516
    :cond_70
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v9

    if-eqz v9, :cond_7f

    .line 517
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v9

    const-string v10, "PKIXCertComparator.compare() MATCH TRUSTED SUBJECT TEST..."

    invoke-virtual {v9, v10}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 520
    :cond_7f
    iget-object v9, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    invoke-interface {v9, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 521
    .local v9, "m1":Z
    iget-object v10, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    invoke-interface {v10, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 522
    .local v10, "m2":Z
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v11

    if-eqz v11, :cond_c1

    .line 523
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "PKIXCertComparator.compare() m1: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 524
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "PKIXCertComparator.compare() m2: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 526
    :cond_c1
    if-eqz v9, :cond_c6

    if-eqz v10, :cond_c6

    .line 527
    return v3

    .line 528
    :cond_c6
    if-eqz v9, :cond_c9

    .line 529
    return v3

    .line 530
    :cond_c9
    if-eqz v10, :cond_cc

    .line 531
    return v2

    .line 537
    :cond_cc
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v11

    if-eqz v11, :cond_db

    .line 538
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v11

    const-string v12, "PKIXCertComparator.compare() NAMING DESCENDANT TEST..."

    invoke-virtual {v11, v12}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 540
    :cond_db
    iget-object v11, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_e1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const-string v13, "PKIXCertComparator.compare() distanceTto2: "

    const-string v14, "PKIXCertComparator.compare() distanceTto1: "

    if-eqz v12, :cond_159

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljavax/security/auth/x500/X500Principal;

    .line 541
    .local v12, "tSubject":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v12}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v15

    .line 542
    .local v15, "tSubjectName":Lsun/security/x509/X500Name;
    nop

    .line 543
    move/from16 v16, v2

    invoke-static {v15, v7, v3}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v2

    .line 544
    .local v2, "distanceTto1":I
    nop

    .line 545
    move-object/from16 v17, v1

    .end local v1    # "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    .local v17, "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v15, v8, v3}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v1

    .line 546
    .local v1, "distanceTto2":I
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v18

    if-eqz v18, :cond_138

    .line 547
    move/from16 v18, v3

    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 548
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    goto :goto_13a

    .line 546
    :cond_138
    move/from16 v18, v3

    .line 550
    :goto_13a
    if-gtz v2, :cond_13e

    if-lez v1, :cond_13f

    :cond_13e
    goto :goto_148

    .line 563
    .end local v1    # "distanceTto2":I
    .end local v2    # "distanceTto1":I
    .end local v12    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v15    # "tSubjectName":Lsun/security/x509/X500Name;
    :cond_13f
    move-object/from16 v4, p1

    move/from16 v2, v16

    move-object/from16 v1, v17

    move/from16 v3, v18

    goto :goto_e1

    .line 551
    .restart local v1    # "distanceTto2":I
    .restart local v2    # "distanceTto1":I
    .restart local v12    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .restart local v15    # "tSubjectName":Lsun/security/x509/X500Name;
    :goto_148
    if-ne v2, v1, :cond_14b

    .line 552
    return v18

    .line 553
    :cond_14b
    if-lez v2, :cond_150

    if-gtz v1, :cond_150

    .line 554
    return v18

    .line 555
    :cond_150
    if-gtz v2, :cond_155

    if-lez v1, :cond_155

    .line 556
    return v16

    .line 557
    :cond_155
    if-ge v2, v1, :cond_158

    .line 558
    return v18

    .line 560
    :cond_158
    return v16

    .line 568
    .end local v2    # "distanceTto1":I
    .end local v12    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v15    # "tSubjectName":Lsun/security/x509/X500Name;
    .end local v17    # "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    .local v1, "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    :cond_159
    move-object/from16 v17, v1

    move/from16 v16, v2

    move/from16 v18, v3

    .end local v1    # "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    .restart local v17    # "cIssuer1":Ljavax/security/auth/x500/X500Principal;
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v1

    if-eqz v1, :cond_16e

    .line 569
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v1

    const-string v2, "PKIXCertComparator.compare() NAMING ANCESTOR TEST..."

    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 571
    :cond_16e
    iget-object v1, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_174
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const v3, 0x7fffffff

    if-eqz v2, :cond_1da

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/security/auth/x500/X500Principal;

    .line 572
    .local v2, "tSubject":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v2}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v4

    .line 574
    .local v4, "tSubjectName":Lsun/security/x509/X500Name;
    nop

    .line 575
    invoke-static {v4, v7, v3}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v11

    .line 576
    .local v11, "distanceTto1":I
    nop

    .line 577
    invoke-static {v4, v8, v3}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v3

    .line 578
    .local v3, "distanceTto2":I
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    if-eqz v12, :cond_1c3

    .line 579
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 580
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 582
    :cond_1c3
    if-ltz v11, :cond_1c7

    if-gez v3, :cond_1c8

    :cond_1c7
    goto :goto_1c9

    .line 595
    .end local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v3    # "distanceTto2":I
    .end local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .end local v11    # "distanceTto1":I
    :cond_1c8
    goto :goto_174

    .line 583
    .restart local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .restart local v3    # "distanceTto2":I
    .restart local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .restart local v11    # "distanceTto1":I
    :goto_1c9
    if-ne v11, v3, :cond_1cc

    .line 584
    return v18

    .line 585
    :cond_1cc
    if-gez v11, :cond_1d1

    if-ltz v3, :cond_1d1

    .line 586
    return v18

    .line 587
    :cond_1d1
    if-ltz v11, :cond_1d6

    if-gez v3, :cond_1d6

    .line 588
    return v16

    .line 589
    :cond_1d6
    if-le v11, v3, :cond_1d9

    .line 590
    return v18

    .line 592
    :cond_1d9
    return v16

    .line 601
    .end local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v3    # "distanceTto2":I
    .end local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .end local v11    # "distanceTto1":I
    :cond_1da
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v1

    if-eqz v1, :cond_1e9

    .line 602
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v1

    const-string v2, "PKIXCertComparator.compare() SAME NAMESPACE AS TRUSTED TEST..."

    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 604
    :cond_1e9
    iget-object v1, v0, Lsun/security/provider/certpath/ForwardBuilder$PKIXCertComparator;->trustedSubjectDNs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1ef
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/security/auth/x500/X500Principal;

    .line 605
    .restart local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v2}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v4

    .line 606
    .restart local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    invoke-virtual {v4, v7}, Lsun/security/x509/X500Name;->commonAncestor(Lsun/security/x509/X500Name;)Lsun/security/x509/X500Name;

    move-result-object v11

    .line 607
    .local v11, "tAo1":Lsun/security/x509/X500Name;
    invoke-virtual {v4, v8}, Lsun/security/x509/X500Name;->commonAncestor(Lsun/security/x509/X500Name;)Lsun/security/x509/X500Name;

    move-result-object v12

    .line 608
    .local v12, "tAo2":Lsun/security/x509/X500Name;
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v13

    if-eqz v13, :cond_245

    .line 609
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "PKIXCertComparator.compare() tAo1: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 610
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "PKIXCertComparator.compare() tAo2: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 612
    :cond_245
    if-nez v11, :cond_249

    if-eqz v12, :cond_290

    .line 613
    :cond_249
    if-eqz v11, :cond_29b

    if-eqz v12, :cond_29b

    .line 614
    nop

    .line 615
    invoke-static {v4, v7, v3}, Lsun/security/provider/certpath/Builder;->hops(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v13

    .line 616
    .local v13, "hopsTto1":I
    nop

    .line 617
    invoke-static {v4, v8, v3}, Lsun/security/provider/certpath/Builder;->hops(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v14

    .line 618
    .local v14, "hopsTto2":I
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v15

    if-eqz v15, :cond_28d

    .line 619
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PKIXCertComparator.compare() hopsTto1: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 620
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "PKIXCertComparator.compare() hopsTto2: "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 622
    :cond_28d
    if-ne v13, v14, :cond_297

    .line 628
    .end local v13    # "hopsTto1":I
    .end local v14    # "hopsTto2":I
    nop

    .line 634
    .end local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .end local v11    # "tAo1":Lsun/security/x509/X500Name;
    .end local v12    # "tAo2":Lsun/security/x509/X500Name;
    :cond_290
    const v3, 0x7fffffff

    move-object/from16 v0, p0

    goto/16 :goto_1ef

    .line 623
    .restart local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .restart local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .restart local v11    # "tAo1":Lsun/security/x509/X500Name;
    .restart local v12    # "tAo2":Lsun/security/x509/X500Name;
    .restart local v13    # "hopsTto1":I
    .restart local v14    # "hopsTto2":I
    :cond_297
    if-le v13, v14, :cond_29a

    .line 624
    return v16

    .line 626
    :cond_29a
    return v18

    .line 628
    .end local v13    # "hopsTto1":I
    .end local v14    # "hopsTto2":I
    :cond_29b
    if-nez v11, :cond_29e

    .line 629
    return v16

    .line 631
    :cond_29e
    return v18

    .line 640
    .end local v2    # "tSubject":Ljavax/security/auth/x500/X500Principal;
    .end local v4    # "tSubjectName":Lsun/security/x509/X500Name;
    .end local v11    # "tAo1":Lsun/security/x509/X500Name;
    .end local v12    # "tAo2":Lsun/security/x509/X500Name;
    :cond_29f
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v0

    if-eqz v0, :cond_2ae

    .line 641
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v0

    const-string v1, "PKIXCertComparator.compare() CERT ISSUER/SUBJECT COMPARISON TEST..."

    invoke-virtual {v0, v1}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 643
    :cond_2ae
    invoke-virtual/range {p1 .. p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v0

    .line 644
    .local v0, "cSubject1":Ljavax/security/auth/x500/X500Principal;
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v1

    .line 645
    .local v1, "cSubject2":Ljavax/security/auth/x500/X500Principal;
    invoke-static {v0}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v2

    .line 646
    .local v2, "cSubject1Name":Lsun/security/x509/X500Name;
    invoke-static {v1}, Lsun/security/x509/X500Name;->asX500Name(Ljavax/security/auth/x500/X500Principal;)Lsun/security/x509/X500Name;

    move-result-object v3

    .line 648
    .local v3, "cSubject2Name":Lsun/security/x509/X500Name;
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v4

    if-eqz v4, :cond_2f4

    .line 649
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "PKIXCertComparator.compare() o1 Subject: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 650
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "PKIXCertComparator.compare() o2 Subject: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 652
    :cond_2f4
    nop

    .line 653
    const v4, 0x7fffffff

    invoke-static {v2, v7, v4}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v11

    .line 654
    .local v11, "distanceStoI1":I
    nop

    .line 655
    invoke-static {v3, v8, v4}, Lsun/security/provider/certpath/Builder;->distance(Lsun/security/x509/GeneralNameInterface;Lsun/security/x509/GeneralNameInterface;I)I

    move-result v4

    .line 656
    .local v4, "distanceStoI2":I
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    if-eqz v12, :cond_337

    .line 657
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "PKIXCertComparator.compare() distanceStoI1: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 658
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "PKIXCertComparator.compare() distanceStoI2: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 660
    :cond_337
    if-le v4, v11, :cond_33a

    .line 661
    return v18

    .line 662
    :cond_33a
    if-ge v4, v11, :cond_33d

    .line 663
    return v16

    .line 668
    :cond_33d
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    if-eqz v12, :cond_34c

    .line 669
    invoke-static {}, Lsun/security/provider/certpath/ForwardBuilder;->-$$Nest$sfgetdebug()Lsun/security/util/Debug;

    move-result-object v12

    const-string v13, "PKIXCertComparator.compare() no tests matched; RETURN 0"

    invoke-virtual {v12, v13}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 671
    :cond_34c
    return v18
.end method
