.class Lsun/security/provider/certpath/RevocationChecker;
.super Ljava/security/cert/PKIXRevocationChecker;
.source "RevocationChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/security/provider/certpath/RevocationChecker$Mode;,
        Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;,
        Lsun/security/provider/certpath/RevocationChecker$RejectKeySelector;
    }
.end annotation


# static fields
.field private static final blacklist ALL_REASONS:[Z

.field private static final blacklist CRL_SIGN_USAGE:[Z

.field private static final blacklist HEX_DIGITS:Ljava/lang/String; = "0123456789ABCDEFabcdef"

.field private static final blacklist MAX_CLOCK_SKEW:J = 0xdbba0L

.field private static final blacklist debug:Lsun/security/util/Debug;


# instance fields
.field private blacklist anchor:Ljava/security/cert/TrustAnchor;

.field private blacklist certIndex:I

.field private blacklist certStores:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/CertStore;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist crlDP:Z

.field private blacklist crlSignFlag:Z

.field private blacklist issuerCert:Ljava/security/cert/X509Certificate;

.field private blacklist legacy:Z

.field private blacklist mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

.field private blacklist ocspExtensions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/Extension;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist ocspResponses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/security/cert/X509Certificate;",
            "[B>;"
        }
    .end annotation
.end field

.field private blacklist onlyEE:Z

.field private blacklist params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

.field private blacklist prevPubKey:Ljava/security/PublicKey;

.field private blacklist responderCert:Ljava/security/cert/X509Certificate;

.field private blacklist responderURI:Ljava/net/URI;

.field private blacklist softFail:Z

.field private blacklist softFailExceptions:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/security/cert/CertPathValidatorException;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetdebug()Lsun/security/util/Debug;
    .registers 1

    .line 0
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 53
    const-string v0, "certpath"

    invoke-static {v0}, Lsun/security/util/Debug;->getInstance(Ljava/lang/String;)Lsun/security/util/Debug;

    move-result-object v0

    sput-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    .line 798
    const/16 v0, 0x9

    new-array v0, v0, [Z

    fill-array-data v0, :array_1a

    sput-object v0, Lsun/security/provider/certpath/RevocationChecker;->ALL_REASONS:[Z

    .line 928
    const/4 v0, 0x7

    new-array v0, v0, [Z

    fill-array-data v0, :array_24

    sput-object v0, Lsun/security/provider/certpath/RevocationChecker;->CRL_SIGN_USAGE:[Z

    return-void

    :array_1a
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data

    nop

    :array_24
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 88
    invoke-direct {p0}, Ljava/security/cert/PKIXRevocationChecker;-><init>()V

    .line 66
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    .line 76
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker$Mode;->PREFER_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    .line 89
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/security/provider/certpath/RevocationChecker;->legacy:Z

    .line 90
    return-void
.end method

.method constructor blacklist <init>(Ljava/security/cert/TrustAnchor;Lsun/security/provider/certpath/PKIX$ValidatorParams;)V
    .registers 4
    .param p1, "anchor"    # Ljava/security/cert/TrustAnchor;
    .param p2, "params"    # Lsun/security/provider/certpath/PKIX$ValidatorParams;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/security/cert/PKIXRevocationChecker;-><init>()V

    .line 66
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    .line 76
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker$Mode;->PREFER_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    .line 95
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/security/provider/certpath/RevocationChecker;->legacy:Z

    .line 96
    invoke-virtual {p0, p1, p2}, Lsun/security/provider/certpath/RevocationChecker;->init(Ljava/security/cert/TrustAnchor;Lsun/security/provider/certpath/PKIX$ValidatorParams;)V

    .line 97
    return-void
.end method

.method private blacklist buildToNewKey(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/util/Set;)V
    .registers 27
    .param p1, "currCert"    # Ljava/security/cert/X509Certificate;
    .param p2, "prevKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/security/PublicKey;",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509Certificate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 936
    .local p3, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    move-object/from16 v1, p0

    move-object/from16 v9, p2

    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_f

    .line 937
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v2, "RevocationChecker.buildToNewKey() starting work"

    invoke-virtual {v0, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 940
    :cond_f
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v10, v0

    .line 941
    .local v10, "badKeys":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/PublicKey;>;"
    if-eqz v9, :cond_1a

    .line 942
    invoke-interface {v10, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 944
    :cond_1a
    new-instance v0, Lsun/security/provider/certpath/RevocationChecker$RejectKeySelector;

    invoke-direct {v0, v10}, Lsun/security/provider/certpath/RevocationChecker$RejectKeySelector;-><init>(Ljava/util/Set;)V

    move-object v11, v0

    .line 945
    .local v11, "certSel":Ljava/security/cert/X509CertSelector;
    invoke-virtual/range {p1 .. p1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/security/cert/X509CertSelector;->setSubject(Ljavax/security/auth/x500/X500Principal;)V

    .line 946
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->CRL_SIGN_USAGE:[Z

    invoke-virtual {v11, v0}, Ljava/security/cert/X509CertSelector;->setKeyUsage([Z)V

    .line 948
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    if-nez v0, :cond_38

    .line 949
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->trustAnchors()Ljava/util/Set;

    move-result-object v0

    move-object v8, v0

    goto :goto_3f

    .line 950
    :cond_38
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    move-object v8, v0

    :goto_3f
    nop

    .line 954
    .local v8, "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :try_start_40
    new-instance v0, Ljava/security/cert/PKIXBuilderParameters;

    invoke-direct {v0, v8, v11}, Ljava/security/cert/PKIXBuilderParameters;-><init>(Ljava/util/Set;Ljava/security/cert/CertSelector;)V
    :try_end_45
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_40 .. :try_end_45} :catch_2a3

    move-object v12, v0

    .line 957
    .local v12, "builderParams":Ljava/security/cert/PKIXBuilderParameters;
    nop

    .line 958
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->initialPolicies()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setInitialPolicies(Ljava/util/Set;)V

    .line 959
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setCertStores(Ljava/util/List;)V

    .line 960
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 961
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->explicitPolicyRequired()Z

    move-result v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setExplicitPolicyRequired(Z)V

    .line 962
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 963
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->policyMappingInhibited()Z

    move-result v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setPolicyMappingInhibited(Z)V

    .line 964
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->anyPolicyInhibited()Z

    move-result v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setAnyPolicyInhibited(Z)V

    .line 968
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setDate(Ljava/util/Date;)V

    .line 970
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 971
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->getPKIXParameters()Ljava/security/cert/PKIXParameters;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/cert/PKIXParameters;->getCertPathCheckers()Ljava/util/List;

    move-result-object v0

    .line 970
    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setCertPathCheckers(Ljava/util/List;)V

    .line 972
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->sigProvider()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/security/cert/PKIXParameters;->setSigProvider(Ljava/lang/String;)V

    .line 977
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Ljava/security/cert/PKIXParameters;->setRevocationEnabled(Z)V

    .line 980
    sget-boolean v0, Lsun/security/provider/certpath/Builder;->USE_AIA:Z

    const/4 v14, 0x1

    if-ne v0, v14, :cond_ef

    .line 981
    const/4 v2, 0x0

    .line 983
    .local v2, "currCertImpl":Lsun/security/x509/X509CertImpl;
    :try_start_99
    invoke-static/range {p1 .. p1}, Lsun/security/x509/X509CertImpl;->toImpl(Ljava/security/cert/X509Certificate;)Lsun/security/x509/X509CertImpl;

    move-result-object v0
    :try_end_9d
    .catch Ljava/security/cert/CertificateException; {:try_start_99 .. :try_end_9d} :catch_9f

    move-object v2, v0

    .line 990
    goto :goto_ba

    .line 984
    :catch_9f
    move-exception v0

    .line 986
    .local v0, "ce":Ljava/security/cert/CertificateException;
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v3, :cond_ba

    .line 987
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RevocationChecker.buildToNewKey: error decoding cert: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 991
    .end local v0    # "ce":Ljava/security/cert/CertificateException;
    :cond_ba
    :goto_ba
    const/4 v0, 0x0

    .line 992
    .local v0, "aiaExt":Lsun/security/x509/AuthorityInfoAccessExtension;
    if-eqz v2, :cond_c1

    .line 993
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getAuthorityInfoAccessExtension()Lsun/security/x509/AuthorityInfoAccessExtension;

    move-result-object v0

    .line 995
    :cond_c1
    if-eqz v0, :cond_ef

    .line 996
    invoke-virtual {v0}, Lsun/security/x509/AuthorityInfoAccessExtension;->getAccessDescriptions()Ljava/util/List;

    move-result-object v3

    .line 997
    .local v3, "adList":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/AccessDescription;>;"
    if-eqz v3, :cond_ef

    .line 998
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_cd
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_ef

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lsun/security/x509/AccessDescription;

    .line 999
    .local v5, "ad":Lsun/security/x509/AccessDescription;
    invoke-static {v5}, Lsun/security/provider/certpath/URICertStore;->getInstance(Lsun/security/x509/AccessDescription;)Ljava/security/cert/CertStore;

    move-result-object v6

    .line 1000
    .local v6, "cs":Ljava/security/cert/CertStore;
    if-eqz v6, :cond_ee

    .line 1001
    sget-object v7, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v7, :cond_eb

    .line 1002
    sget-object v7, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v15, "adding AIAext CertStore"

    invoke-virtual {v7, v15}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 1004
    :cond_eb
    invoke-virtual {v12, v6}, Ljava/security/cert/PKIXParameters;->addCertStore(Ljava/security/cert/CertStore;)V

    .line 1006
    .end local v5    # "ad":Lsun/security/x509/AccessDescription;
    .end local v6    # "cs":Ljava/security/cert/CertStore;
    :cond_ee
    goto :goto_cd

    .line 1011
    .end local v0    # "aiaExt":Lsun/security/x509/AuthorityInfoAccessExtension;
    .end local v2    # "currCertImpl":Lsun/security/x509/X509CertImpl;
    .end local v3    # "adList":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/AccessDescription;>;"
    :cond_ef
    const/4 v2, 0x0

    .line 1013
    .local v2, "builder":Ljava/security/cert/CertPathBuilder;
    :try_start_f0
    const-string v0, "PKIX"

    invoke-static {v0}, Ljava/security/cert/CertPathBuilder;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertPathBuilder;

    move-result-object v0
    :try_end_f6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_f0 .. :try_end_f6} :catch_29a

    move-object v15, v0

    .line 1016
    .end local v2    # "builder":Ljava/security/cert/CertPathBuilder;
    .local v15, "builder":Ljava/security/cert/CertPathBuilder;
    move-object/from16 v2, p3

    .line 1019
    .end local p3    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .local v2, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    :goto_f9
    :try_start_f9
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;
    :try_end_fb
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_f9 .. :try_end_fb} :catch_281
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_f9 .. :try_end_fb} :catch_27d

    if-eqz v0, :cond_10f

    .line 1020
    :try_start_fd
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v3, "RevocationChecker.buildToNewKey() about to try build ..."

    invoke-virtual {v0, v3}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V
    :try_end_104
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_fd .. :try_end_104} :catch_10a
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_fd .. :try_end_104} :catch_105

    goto :goto_10f

    .line 1091
    :catch_105
    move-exception v0

    move-object/from16 v22, v8

    goto/16 :goto_285

    .line 1089
    :catch_10a
    move-exception v0

    move-object/from16 v22, v8

    goto/16 :goto_293

    .line 1023
    :cond_10f
    :goto_10f
    nop

    .line 1024
    :try_start_110
    invoke-virtual {v15, v12}, Ljava/security/cert/CertPathBuilder;->build(Ljava/security/cert/CertPathParameters;)Ljava/security/cert/CertPathBuilderResult;

    move-result-object v0

    check-cast v0, Ljava/security/cert/PKIXCertPathBuilderResult;

    move-object/from16 v16, v0

    .line 1026
    .local v16, "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;
    :try_end_11a
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_110 .. :try_end_11a} :catch_281
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_110 .. :try_end_11a} :catch_27d

    if-eqz v0, :cond_123

    .line 1027
    :try_start_11c
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v3, "RevocationChecker.buildToNewKey() about to check revocation ..."

    invoke-virtual {v0, v3}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 1032
    :cond_123
    if-nez v2, :cond_12c

    .line 1033
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    :try_end_12a
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_11c .. :try_end_12a} :catch_10a
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_11c .. :try_end_12a} :catch_105

    move-object v7, v0

    .end local v2    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .local v0, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    goto :goto_12d

    .line 1032
    .end local v0    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v2    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    :cond_12c
    move-object v7, v2

    .line 1035
    .end local v2    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .local v7, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    :goto_12d
    move-object/from16 v2, p1

    :try_start_12f
    invoke-interface {v7, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1036
    invoke-virtual/range {v16 .. v16}, Ljava/security/cert/PKIXCertPathValidatorResult;->getTrustAnchor()Ljava/security/cert/TrustAnchor;

    move-result-object v0

    move-object/from16 v17, v0

    .line 1037
    .local v17, "ta":Ljava/security/cert/TrustAnchor;
    invoke-virtual/range {v17 .. v17}, Ljava/security/cert/TrustAnchor;->getCAPublicKey()Ljava/security/PublicKey;

    move-result-object v0
    :try_end_13c
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_12f .. :try_end_13c} :catch_1de
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_12f .. :try_end_13c} :catch_1d7

    .line 1038
    .local v0, "prevKey2":Ljava/security/PublicKey;
    if-nez v0, :cond_154

    .line 1039
    :try_start_13e
    invoke-virtual/range {v17 .. v17}, Ljava/security/cert/TrustAnchor;->getTrustedCert()Ljava/security/cert/X509Certificate;

    move-result-object v3

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3
    :try_end_146
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_13e .. :try_end_146} :catch_14e
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_13e .. :try_end_146} :catch_148

    move-object v0, v3

    goto :goto_155

    .line 1091
    .end local v0    # "prevKey2":Ljava/security/PublicKey;
    .end local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .end local v17    # "ta":Ljava/security/cert/TrustAnchor;
    :catch_148
    move-exception v0

    move-object v2, v7

    move-object/from16 v22, v8

    goto/16 :goto_285

    .line 1089
    :catch_14e
    move-exception v0

    move-object v2, v7

    move-object/from16 v22, v8

    goto/16 :goto_293

    .line 1038
    .restart local v0    # "prevKey2":Ljava/security/PublicKey;
    .restart local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .restart local v17    # "ta":Ljava/security/cert/TrustAnchor;
    :cond_154
    move-object v3, v0

    .line 1041
    .end local v0    # "prevKey2":Ljava/security/PublicKey;
    .local v3, "prevKey2":Ljava/security/PublicKey;
    :goto_155
    const/4 v4, 0x1

    .line 1042
    .local v4, "signFlag":Z
    nop

    .line 1043
    :try_start_157
    invoke-virtual/range {v16 .. v16}, Ljava/security/cert/PKIXCertPathBuilderResult;->getCertPath()Ljava/security/cert/CertPath;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/cert/CertPath;->getCertificates()Ljava/util/List;

    move-result-object v0
    :try_end_15f
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_157 .. :try_end_15f} :catch_1de
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_157 .. :try_end_15f} :catch_1d7

    move-object v5, v0

    .line 1045
    .local v5, "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    :try_start_160
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0
    :try_end_164
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_160 .. :try_end_164} :catch_263
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_160 .. :try_end_164} :catch_1de
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_160 .. :try_end_164} :catch_1d7

    sub-int/2addr v0, v14

    .local v0, "i":I
    :goto_165
    if-ltz v0, :cond_200

    .line 1046
    :try_start_167
    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/security/cert/X509Certificate;

    .line 1048
    .local v6, "cert":Ljava/security/cert/X509Certificate;
    sget-object v18, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;
    :try_end_16f
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_167 .. :try_end_16f} :catch_1f3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_167 .. :try_end_16f} :catch_1de
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_167 .. :try_end_16f} :catch_1d7

    if-eqz v18, :cond_199

    .line 1049
    :try_start_171
    sget-object v14, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RevocationChecker.buildToNewKey() index "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " checking "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V
    :try_end_18f
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_171 .. :try_end_18f} :catch_190
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_171 .. :try_end_18f} :catch_14e
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_171 .. :try_end_18f} :catch_148

    goto :goto_199

    .line 1058
    .end local v0    # "i":I
    .end local v6    # "cert":Ljava/security/cert/X509Certificate;
    :catch_190
    move-exception v0

    move-object v13, v5

    move-object v14, v7

    move-object/from16 v22, v8

    const/16 v19, 0x0

    goto/16 :goto_26a

    .line 1053
    .restart local v0    # "i":I
    .restart local v6    # "cert":Ljava/security/cert/X509Certificate;
    :cond_199
    :goto_199
    move-object v1, v5

    move v5, v4

    .end local v4    # "signFlag":Z
    .local v1, "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .local v5, "signFlag":Z
    const/4 v4, 0x0

    move-object v2, v6

    .end local v6    # "cert":Ljava/security/cert/X509Certificate;
    .local v2, "cert":Ljava/security/cert/X509Certificate;
    const/4 v6, 0x1

    move-object v13, v1

    move-object/from16 v1, p0

    .end local v1    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .local v13, "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    :try_start_1a1
    invoke-direct/range {v1 .. v8}, Lsun/security/provider/certpath/RevocationChecker;->checkCRLs(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/security/cert/X509Certificate;ZZLjava/util/Set;Ljava/util/Set;)V
    :try_end_1a4
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_1a1 .. :try_end_1a4} :catch_1e5
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1a1 .. :try_end_1a4} :catch_1de
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_1a1 .. :try_end_1a4} :catch_1d7

    move-object/from16 v20, v3

    move/from16 v21, v5

    move-object v14, v7

    move-object/from16 v22, v8

    .line 1055
    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v5    # "signFlag":Z
    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local v14, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .local v20, "prevKey2":Ljava/security/PublicKey;
    .local v21, "signFlag":Z
    .local v22, "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :try_start_1ab
    invoke-static {v2}, Lsun/security/provider/certpath/RevocationChecker;->certCanSignCrl(Ljava/security/cert/X509Certificate;)Z

    move-result v3
    :try_end_1af
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_1ab .. :try_end_1af} :catch_1ce
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1ab .. :try_end_1af} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_1ab .. :try_end_1af} :catch_1bf

    move v4, v3

    .line 1056
    .end local v21    # "signFlag":Z
    .restart local v4    # "signFlag":Z
    :try_start_1b0
    invoke-virtual {v2}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3
    :try_end_1b4
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_1b0 .. :try_end_1b4} :catch_1c7
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1b0 .. :try_end_1b4} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_1b0 .. :try_end_1b4} :catch_1bf

    .line 1045
    .end local v2    # "cert":Ljava/security/cert/X509Certificate;
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .restart local v3    # "prevKey2":Ljava/security/PublicKey;
    add-int/lit8 v0, v0, -0x1

    move-object/from16 v2, p1

    move-object v5, v13

    move-object v7, v14

    move-object/from16 v8, v22

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_165

    .line 1091
    .end local v0    # "i":I
    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v4    # "signFlag":Z
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .end local v17    # "ta":Ljava/security/cert/TrustAnchor;
    :catch_1bf
    move-exception v0

    move-object v2, v14

    goto/16 :goto_285

    .line 1089
    :catch_1c3
    move-exception v0

    move-object v2, v14

    goto/16 :goto_293

    .line 1058
    .restart local v4    # "signFlag":Z
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .restart local v17    # "ta":Ljava/security/cert/TrustAnchor;
    .restart local v20    # "prevKey2":Ljava/security/PublicKey;
    :catch_1c7
    move-exception v0

    move-object/from16 v3, v20

    const/16 v19, 0x0

    goto/16 :goto_26a

    .end local v4    # "signFlag":Z
    .restart local v21    # "signFlag":Z
    :catch_1ce
    move-exception v0

    move-object/from16 v3, v20

    move/from16 v4, v21

    const/16 v19, 0x0

    goto/16 :goto_26a

    .line 1091
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .end local v17    # "ta":Ljava/security/cert/TrustAnchor;
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .end local v21    # "signFlag":Z
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_1d7
    move-exception v0

    move-object v14, v7

    move-object/from16 v22, v8

    move-object v2, v14

    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto/16 :goto_285

    .line 1089
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_1de
    move-exception v0

    move-object v14, v7

    move-object/from16 v22, v8

    move-object v2, v14

    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto/16 :goto_293

    .line 1058
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v3    # "prevKey2":Ljava/security/PublicKey;
    .restart local v5    # "signFlag":Z
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .restart local v17    # "ta":Ljava/security/cert/TrustAnchor;
    :catch_1e5
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v21, v5

    move-object v14, v7

    move-object/from16 v22, v8

    move/from16 v4, v21

    const/16 v19, 0x0

    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v5    # "signFlag":Z
    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v20    # "prevKey2":Ljava/security/PublicKey;
    .restart local v21    # "signFlag":Z
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto/16 :goto_26a

    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .end local v21    # "signFlag":Z
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v3    # "prevKey2":Ljava/security/PublicKey;
    .restart local v4    # "signFlag":Z
    .local v5, "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_1f3
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v21, v4

    move-object v13, v5

    move-object v14, v7

    move-object/from16 v22, v8

    const/16 v19, 0x0

    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v4    # "signFlag":Z
    .end local v5    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v20    # "prevKey2":Ljava/security/PublicKey;
    .restart local v21    # "signFlag":Z
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto/16 :goto_26a

    .line 1045
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .end local v21    # "signFlag":Z
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v0    # "i":I
    .restart local v3    # "prevKey2":Ljava/security/PublicKey;
    .restart local v4    # "signFlag":Z
    .restart local v5    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :cond_200
    move-object/from16 v20, v3

    move/from16 v21, v4

    move-object v13, v5

    move-object v14, v7

    move-object/from16 v22, v8

    .line 1062
    .end local v0    # "i":I
    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v4    # "signFlag":Z
    .end local v5    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v20    # "prevKey2":Ljava/security/PublicKey;
    .restart local v21    # "signFlag":Z
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    nop

    .line 1064
    :try_start_209
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_227

    .line 1065
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RevocationChecker.buildToNewKey() got key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1066
    invoke-virtual/range {v16 .. v16}, Ljava/security/cert/PKIXCertPathValidatorResult;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1065
    invoke-virtual {v0, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 1072
    :cond_227
    invoke-virtual/range {v16 .. v16}, Ljava/security/cert/PKIXCertPathValidatorResult;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    .line 1073
    .local v3, "newKey":Ljava/security/PublicKey;
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_235

    .line 1074
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_233
    move-object v4, v0

    goto :goto_23d

    :cond_235
    const/4 v2, 0x0

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;
    :try_end_23c
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_209 .. :try_end_23c} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_209 .. :try_end_23c} :catch_1bf

    goto :goto_233

    .line 1076
    .local v4, "newCert":Ljava/security/cert/X509Certificate;
    :goto_23d
    :try_start_23d
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 1077
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->trustAnchors()Ljava/util/Set;

    move-result-object v8
    :try_end_243
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_23d .. :try_end_243} :catch_250
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_23d .. :try_end_243} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_23d .. :try_end_243} :catch_1bf

    .line 1076
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move/from16 v19, v2

    move-object/from16 v2, p1

    :try_start_24a
    invoke-direct/range {v1 .. v8}, Lsun/security/provider/certpath/RevocationChecker;->checkCRLs(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/security/cert/X509Certificate;ZZLjava/util/Set;Ljava/util/Set;)V
    :try_end_24d
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_24a .. :try_end_24d} :catch_24e
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_24a .. :try_end_24d} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_24a .. :try_end_24d} :catch_1bf

    .line 1079
    return-void

    .line 1080
    :catch_24e
    move-exception v0

    goto :goto_253

    :catch_250
    move-exception v0

    move/from16 v19, v2

    :goto_253
    nop

    .line 1082
    .local v0, "cpve":Ljava/security/cert/CertPathValidatorException;
    :try_start_254
    invoke-virtual {v0}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object v1

    sget-object v2, Ljava/security/cert/CertPathValidatorException$BasicReason;->REVOKED:Ljava/security/cert/CertPathValidatorException$BasicReason;

    if-eq v1, v2, :cond_261

    .line 1088
    .end local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    invoke-interface {v10, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1095
    nop

    .end local v3    # "newKey":Ljava/security/PublicKey;
    .end local v4    # "newCert":Ljava/security/cert/X509Certificate;
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .end local v17    # "ta":Ljava/security/cert/TrustAnchor;
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .end local v21    # "signFlag":Z
    goto :goto_273

    .line 1083
    .restart local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    .restart local v3    # "newKey":Ljava/security/PublicKey;
    .restart local v4    # "newCert":Ljava/security/cert/X509Certificate;
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .restart local v17    # "ta":Ljava/security/cert/TrustAnchor;
    .restart local v20    # "prevKey2":Ljava/security/PublicKey;
    .restart local v21    # "signFlag":Z
    :cond_261
    nop

    .end local v10    # "badKeys":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/PublicKey;>;"
    .end local v11    # "certSel":Ljava/security/cert/X509CertSelector;
    .end local v12    # "builderParams":Ljava/security/cert/PKIXBuilderParameters;
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v15    # "builder":Ljava/security/cert/CertPathBuilder;
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    .end local p1    # "currCert":Ljava/security/cert/X509Certificate;
    .end local p2    # "prevKey":Ljava/security/PublicKey;
    throw v0

    .line 1058
    .end local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v20    # "prevKey2":Ljava/security/PublicKey;
    .end local v21    # "signFlag":Z
    .local v3, "prevKey2":Ljava/security/PublicKey;
    .local v4, "signFlag":Z
    .restart local v5    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v10    # "badKeys":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/PublicKey;>;"
    .restart local v11    # "certSel":Ljava/security/cert/X509CertSelector;
    .restart local v12    # "builderParams":Ljava/security/cert/PKIXBuilderParameters;
    .restart local v15    # "builder":Ljava/security/cert/CertPathBuilder;
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    .restart local p1    # "currCert":Ljava/security/cert/X509Certificate;
    .restart local p2    # "prevKey":Ljava/security/PublicKey;
    :catch_263
    move-exception v0

    move-object v14, v7

    move-object/from16 v22, v8

    move/from16 v19, v13

    move-object v13, v5

    .end local v5    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v7    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .restart local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :goto_26a
    nop

    .line 1060
    .restart local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    invoke-virtual/range {v16 .. v16}, Ljava/security/cert/PKIXCertPathValidatorResult;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_272
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_254 .. :try_end_272} :catch_1c3
    .catch Ljava/security/cert/CertPathBuilderException; {:try_start_254 .. :try_end_272} :catch_1bf

    .line 1061
    nop

    .line 1019
    .end local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    .end local v3    # "prevKey2":Ljava/security/PublicKey;
    .end local v4    # "signFlag":Z
    .end local v13    # "cpList":Ljava/util/List;, "Ljava/util/List<+Ljava/security/cert/Certificate;>;"
    .end local v16    # "cpbr":Ljava/security/cert/PKIXCertPathBuilderResult;
    .end local v17    # "ta":Ljava/security/cert/TrustAnchor;
    :goto_273
    move-object/from16 v1, p0

    move-object v2, v14

    move/from16 v13, v19

    move-object/from16 v8, v22

    const/4 v14, 0x1

    goto/16 :goto_f9

    .line 1091
    .end local v14    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local v2, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_27d
    move-exception v0

    move-object/from16 v22, v8

    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto :goto_285

    .line 1089
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_281
    move-exception v0

    move-object/from16 v22, v8

    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    goto :goto_293

    .line 1091
    :goto_285
    nop

    .line 1092
    .local v0, "cpbe":Ljava/security/cert/CertPathBuilderException;
    new-instance v3, Ljava/security/cert/CertPathValidatorException;

    const/4 v7, -0x1

    sget-object v8, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v4, "Could not determine revocation status"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v3

    .line 1089
    .end local v0    # "cpbe":Ljava/security/cert/CertPathBuilderException;
    :goto_293
    nop

    .line 1090
    .local v0, "iape":Ljava/security/InvalidAlgorithmParameterException;
    new-instance v1, Ljava/security/cert/CertPathValidatorException;

    invoke-direct {v1, v0}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1014
    .end local v0    # "iape":Ljava/security/InvalidAlgorithmParameterException;
    .end local v15    # "builder":Ljava/security/cert/CertPathBuilder;
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local v2, "builder":Ljava/security/cert/CertPathBuilder;
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local p3    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    :catch_29a
    move-exception v0

    move-object/from16 v22, v8

    .line 1015
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local v0, "nsae":Ljava/security/NoSuchAlgorithmException;
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    new-instance v1, Ljava/security/cert/CertPathValidatorException;

    invoke-direct {v1, v0}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 955
    .end local v0    # "nsae":Ljava/security/NoSuchAlgorithmException;
    .end local v2    # "builder":Ljava/security/cert/CertPathBuilder;
    .end local v12    # "builderParams":Ljava/security/cert/PKIXBuilderParameters;
    .end local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .restart local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    :catch_2a3
    move-exception v0

    move-object/from16 v22, v8

    .line 956
    .end local v8    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local v0, "iape":Ljava/security/InvalidAlgorithmParameterException;
    .restart local v22    # "newAnchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method static blacklist certCanSignCrl(Ljava/security/cert/X509Certificate;)Z
    .registers 3
    .param p0, "cert"    # Ljava/security/cert/X509Certificate;

    .line 779
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getKeyUsage()[Z

    move-result-object v0

    .line 780
    .local v0, "keyUsage":[Z
    if-eqz v0, :cond_a

    .line 781
    const/4 v1, 0x6

    aget-boolean v1, v0, v1

    return v1

    .line 783
    :cond_a
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist check(Ljava/security/cert/X509Certificate;Ljava/util/Collection;Ljava/security/PublicKey;Z)V
    .registers 16
    .param p1, "xcert"    # Ljava/security/cert/X509Certificate;
    .param p3, "pubKey"    # Ljava/security/PublicKey;
    .param p4, "crlSignFlag"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/security/PublicKey;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 346
    .local p2, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_3a

    .line 347
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RevocationChecker.check: checking cert\n  SN: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v2

    invoke-static {v2}, Lsun/security/util/Debug;->toHexString(Ljava/math/BigInteger;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n  Subject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\n  Issuer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 347
    invoke-virtual {v0, v1}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 353
    :cond_3a
    :try_start_3a
    iget-boolean v0, p0, Lsun/security/provider/certpath/RevocationChecker;->onlyEE:Z
    :try_end_3c
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_3a .. :try_end_3c} :catch_98
    .catchall {:try_start_3a .. :try_end_3c} :catchall_90

    if-eqz v0, :cond_64

    :try_start_3e
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getBasicConstraints()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_64

    .line 354
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_60

    .line 355
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v1, "Skipping revocation check; cert is not an end entity cert"

    invoke-virtual {v0, v1}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V
    :try_end_50
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_3e .. :try_end_50} :catch_59
    .catchall {:try_start_3e .. :try_end_50} :catchall_51

    goto :goto_60

    .line 420
    :catchall_51
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    goto/16 :goto_160

    .line 371
    :catch_59
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    goto :goto_9e

    .line 420
    :cond_60
    :goto_60
    invoke-direct {p0, p1}, Lsun/security/provider/certpath/RevocationChecker;->updateState(Ljava/security/cert/X509Certificate;)V

    .line 358
    return-void

    .line 360
    :cond_64
    :try_start_64
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0
    :try_end_6a
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_64 .. :try_end_6a} :catch_98
    .catchall {:try_start_64 .. :try_end_6a} :catchall_90

    packed-switch v0, :pswitch_data_164

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    goto :goto_8b

    .line 367
    :pswitch_73
    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    .end local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .end local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local p3    # "pubKey":Ljava/security/PublicKey;
    .end local p4    # "crlSignFlag":Z
    .local v2, "xcert":Ljava/security/cert/X509Certificate;
    .local v3, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local v5, "pubKey":Ljava/security/PublicKey;
    .local v6, "crlSignFlag":Z
    :try_start_79
    invoke-direct/range {v1 .. v6}, Lsun/security/provider/certpath/RevocationChecker;->checkCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Collection;Ljava/util/Set;Ljava/security/PublicKey;Z)V

    goto :goto_8b

    .line 420
    :catchall_7d
    move-exception v0

    goto/16 :goto_160

    .line 371
    :catch_80
    move-exception v0

    goto :goto_9e

    .line 363
    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .restart local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local p3    # "pubKey":Ljava/security/PublicKey;
    .restart local p4    # "crlSignFlag":Z
    :pswitch_82
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    .end local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .end local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local p3    # "pubKey":Ljava/security/PublicKey;
    .end local p4    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    invoke-direct {p0, v2, v3}, Lsun/security/provider/certpath/RevocationChecker;->checkOCSP(Ljava/security/cert/X509Certificate;Ljava/util/Collection;)V
    :try_end_8a
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_79 .. :try_end_8a} :catch_80
    .catchall {:try_start_79 .. :try_end_8a} :catchall_7d

    .line 364
    nop

    .line 420
    :goto_8b
    invoke-direct {p0, v2}, Lsun/security/provider/certpath/RevocationChecker;->updateState(Ljava/security/cert/X509Certificate;)V

    .line 421
    goto/16 :goto_152

    .line 420
    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .restart local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local p3    # "pubKey":Ljava/security/PublicKey;
    .restart local p4    # "crlSignFlag":Z
    :catchall_90
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    .end local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .end local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local p3    # "pubKey":Ljava/security/PublicKey;
    .end local p4    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    goto/16 :goto_160

    .line 371
    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .restart local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local p3    # "pubKey":Ljava/security/PublicKey;
    .restart local p4    # "crlSignFlag":Z
    :catch_98
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    .end local p1    # "xcert":Ljava/security/cert/X509Certificate;
    .end local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local p3    # "pubKey":Ljava/security/PublicKey;
    .end local p4    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    :goto_9e
    move-object p1, v0

    .line 372
    .local p1, "e":Ljava/security/cert/CertPathValidatorException;
    :try_start_9f
    invoke-virtual {p1}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object p2

    sget-object p3, Ljava/security/cert/CertPathValidatorException$BasicReason;->REVOKED:Ljava/security/cert/CertPathValidatorException$BasicReason;

    if-eq p2, p3, :cond_15e

    .line 375
    invoke-direct {p0, p1}, Lsun/security/provider/certpath/RevocationChecker;->isSoftFailException(Ljava/security/cert/CertPathValidatorException;)Z

    move-result p2

    .line 376
    .local p2, "eSoftFail":Z
    if-eqz p2, :cond_bd

    .line 377
    iget-object p3, v1, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    sget-object p4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    if-eq p3, p4, :cond_b9

    iget-object p3, v1, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    sget-object p4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_CRLS:Lsun/security/provider/certpath/RevocationChecker$Mode;
    :try_end_b7
    .catchall {:try_start_9f .. :try_end_b7} :catchall_7d

    if-ne p3, p4, :cond_c9

    .line 420
    :cond_b9
    invoke-direct {p0, v2}, Lsun/security/provider/certpath/RevocationChecker;->updateState(Ljava/security/cert/X509Certificate;)V

    .line 378
    return-void

    .line 381
    :cond_bd
    :try_start_bd
    iget-object p3, v1, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    sget-object p4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    if-eq p3, p4, :cond_15c

    iget-object p3, v1, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    sget-object p4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_CRLS:Lsun/security/provider/certpath/RevocationChecker$Mode;

    if-eq p3, p4, :cond_15c

    .line 385
    :cond_c9
    move-object p3, p1

    .line 387
    .local p3, "cause":Ljava/security/cert/CertPathValidatorException;
    sget-object p4, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;
    :try_end_cc
    .catchall {:try_start_bd .. :try_end_cc} :catchall_7d

    const-string v4, "RevocationChecker.check() "

    if-eqz p4, :cond_ef

    .line 388
    :try_start_d0
    sget-object p4, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 389
    sget-object p4, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v0, "RevocationChecker.check() preparing to failover"

    invoke-virtual {p4, v0}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V
    :try_end_ef
    .catchall {:try_start_d0 .. :try_end_ef} :catchall_7d

    .line 392
    :cond_ef
    :try_start_ef
    iget-object p4, v1, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    invoke-virtual {p4}, Ljava/lang/Enum;->ordinal()I

    move-result p4

    packed-switch p4, :pswitch_data_170

    goto :goto_10c

    .line 398
    :pswitch_f9
    invoke-direct {p0, v2, v3}, Lsun/security/provider/certpath/RevocationChecker;->checkOCSP(Ljava/security/cert/X509Certificate;Ljava/util/Collection;)V
    :try_end_fc
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_ef .. :try_end_fc} :catch_fd
    .catchall {:try_start_ef .. :try_end_fc} :catchall_7d

    goto :goto_10c

    .line 401
    :catch_fd
    move-exception v0

    move-object p4, v0

    goto :goto_11c

    .line 394
    :pswitch_100
    const/4 v8, 0x0

    move-object v7, v3

    move-object v9, v5

    move v10, v6

    move-object v5, v1

    move-object v6, v2

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .local v6, "xcert":Ljava/security/cert/X509Certificate;
    .local v7, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local v9, "pubKey":Ljava/security/PublicKey;
    .local v10, "crlSignFlag":Z
    :try_start_106
    invoke-direct/range {v5 .. v10}, Lsun/security/provider/certpath/RevocationChecker;->checkCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Collection;Ljava/util/Set;Ljava/security/PublicKey;Z)V
    :try_end_109
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_106 .. :try_end_109} :catch_115
    .catchall {:try_start_106 .. :try_end_109} :catchall_10e

    move-object v5, v9

    move v6, v10

    .line 396
    .end local v7    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v9    # "pubKey":Ljava/security/PublicKey;
    .end local v10    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .local v6, "crlSignFlag":Z
    nop

    .line 418
    :goto_10c
    goto/16 :goto_8b

    .line 420
    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local p1    # "e":Ljava/security/cert/CertPathValidatorException;
    .end local p2    # "eSoftFail":Z
    .end local p3    # "cause":Ljava/security/cert/CertPathValidatorException;
    .local v6, "xcert":Ljava/security/cert/X509Certificate;
    .restart local v7    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v9    # "pubKey":Ljava/security/PublicKey;
    .restart local v10    # "crlSignFlag":Z
    :catchall_10e
    move-exception v0

    move-object v1, v5

    move-object v2, v6

    move-object v3, v7

    move-object v5, v9

    move v6, v10

    .end local v7    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v9    # "pubKey":Ljava/security/PublicKey;
    .end local v10    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .local v6, "crlSignFlag":Z
    goto :goto_160

    .line 401
    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .local v6, "xcert":Ljava/security/cert/X509Certificate;
    .restart local v7    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v9    # "pubKey":Ljava/security/PublicKey;
    .restart local v10    # "crlSignFlag":Z
    .restart local p1    # "e":Ljava/security/cert/CertPathValidatorException;
    .restart local p2    # "eSoftFail":Z
    .restart local p3    # "cause":Ljava/security/cert/CertPathValidatorException;
    :catch_115
    move-exception v0

    move-object v1, v5

    move-object v2, v6

    move-object v3, v7

    move-object v5, v9

    move v6, v10

    move-object p4, v0

    .end local v7    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v9    # "pubKey":Ljava/security/PublicKey;
    .end local v10    # "crlSignFlag":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .local v6, "crlSignFlag":Z
    :goto_11c
    nop

    .line 402
    .local p4, "x":Ljava/security/cert/CertPathValidatorException;
    :try_start_11d
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_140

    .line 403
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v7, "RevocationChecker.check() failover failed"

    invoke-virtual {v0, v7}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 404
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 406
    :cond_140
    invoke-virtual {p4}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object v0

    sget-object v4, Ljava/security/cert/CertPathValidatorException$BasicReason;->REVOKED:Ljava/security/cert/CertPathValidatorException$BasicReason;

    if-eq v0, v4, :cond_15a

    .line 409
    invoke-direct {p0, p4}, Lsun/security/provider/certpath/RevocationChecker;->isSoftFailException(Ljava/security/cert/CertPathValidatorException;)Z

    move-result v0

    if-eqz v0, :cond_155

    .line 414
    if-eqz p2, :cond_153

    goto/16 :goto_8b

    .line 422
    .end local p1    # "e":Ljava/security/cert/CertPathValidatorException;
    .end local p2    # "eSoftFail":Z
    .end local p3    # "cause":Ljava/security/cert/CertPathValidatorException;
    .end local p4    # "x":Ljava/security/cert/CertPathValidatorException;
    :goto_152
    return-void

    .line 415
    .restart local p1    # "e":Ljava/security/cert/CertPathValidatorException;
    .restart local p2    # "eSoftFail":Z
    .restart local p3    # "cause":Ljava/security/cert/CertPathValidatorException;
    .restart local p4    # "x":Ljava/security/cert/CertPathValidatorException;
    :cond_153
    nop

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    throw p3

    .line 410
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    :cond_155
    invoke-virtual {p3, p4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 411
    nop

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    throw p3

    .line 407
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    :cond_15a
    nop

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    throw p4

    .line 382
    .end local p3    # "cause":Ljava/security/cert/CertPathValidatorException;
    .end local p4    # "x":Ljava/security/cert/CertPathValidatorException;
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    :cond_15c
    nop

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    throw p1

    .line 373
    .end local p2    # "eSoftFail":Z
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    :cond_15e
    nop

    .end local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .end local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v5    # "pubKey":Ljava/security/PublicKey;
    .end local v6    # "crlSignFlag":Z
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    throw p1
    :try_end_160
    .catchall {:try_start_11d .. :try_end_160} :catchall_7d

    .line 420
    .end local p1    # "e":Ljava/security/cert/CertPathValidatorException;
    .restart local v2    # "xcert":Ljava/security/cert/X509Certificate;
    .restart local v3    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v5    # "pubKey":Ljava/security/PublicKey;
    .restart local v6    # "crlSignFlag":Z
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    :goto_160
    invoke-direct {p0, v2}, Lsun/security/provider/certpath/RevocationChecker;->updateState(Ljava/security/cert/X509Certificate;)V

    .line 421
    throw v0

    :pswitch_data_164
    .packed-switch 0x0
        :pswitch_82
        :pswitch_73
        :pswitch_73
        :pswitch_82
    .end packed-switch

    :pswitch_data_170
    .packed-switch 0x0
        :pswitch_100
        :pswitch_f9
    .end packed-switch
.end method

.method private blacklist checkApprovedCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Set;)V
    .registers 20
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509CRL;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 611
    .local p2, "approvedCRLs":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_29

    .line 612
    invoke-virtual/range {p1 .. p1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v0

    .line 613
    .local v0, "sn":Ljava/math/BigInteger;
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v2, "RevocationChecker.checkApprovedCRLs() starting the final sweep..."

    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 615
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RevocationChecker.checkApprovedCRLs() cert SN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    invoke-virtual {v0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 615
    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 619
    .end local v0    # "sn":Ljava/math/BigInteger;
    :cond_29
    sget-object v0, Ljava/security/cert/CRLReason;->UNSPECIFIED:Ljava/security/cert/CRLReason;

    .line 620
    .local v0, "reasonCode":Ljava/security/cert/CRLReason;
    const/4 v1, 0x0

    .line 621
    .local v1, "entry":Lsun/security/x509/X509CRLEntryImpl;
    invoke-interface/range {p2 .. p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v3, v1

    move-object v1, v0

    .end local v0    # "reasonCode":Ljava/security/cert/CRLReason;
    .local v1, "reasonCode":Ljava/security/cert/CRLReason;
    .local v3, "entry":Lsun/security/x509/X509CRLEntryImpl;
    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_dc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/security/cert/X509CRL;

    .line 622
    .local v4, "crl":Ljava/security/cert/X509CRL;
    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/security/cert/X509CRL;->getRevokedCertificate(Ljava/security/cert/X509Certificate;)Ljava/security/cert/X509CRLEntry;

    move-result-object v6

    .line 623
    .local v6, "e":Ljava/security/cert/X509CRLEntry;
    if-eqz v6, :cond_d8

    .line 625
    :try_start_47
    invoke-static {v6}, Lsun/security/x509/X509CRLEntryImpl;->toImpl(Ljava/security/cert/X509CRLEntry;)Lsun/security/x509/X509CRLEntryImpl;

    move-result-object v0
    :try_end_4b
    .catch Ljava/security/cert/CRLException; {:try_start_47 .. :try_end_4b} :catch_cf

    .line 628
    .end local v3    # "entry":Lsun/security/x509/X509CRLEntryImpl;
    .local v0, "entry":Lsun/security/x509/X509CRLEntryImpl;
    nop

    .line 629
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v3, :cond_6a

    .line 630
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "RevocationChecker.checkApprovedCRLs() CRL entry: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 631
    invoke-virtual {v0}, Lsun/security/x509/X509CRLEntryImpl;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 630
    invoke-virtual {v3, v7}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 639
    :cond_6a
    invoke-virtual {v0}, Lsun/security/x509/X509CRLEntryImpl;->getCriticalExtensionOIDs()Ljava/util/Set;

    move-result-object v3

    .line 640
    .local v3, "unresCritExts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v3, :cond_97

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_97

    .line 642
    sget-object v7, Lsun/security/x509/PKIXExtensions;->ReasonCode_Id:Lsun/security/util/ObjectIdentifier;

    invoke-virtual {v7}, Lsun/security/util/ObjectIdentifier;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 643
    sget-object v7, Lsun/security/x509/PKIXExtensions;->CertificateIssuer_Id:Lsun/security/util/ObjectIdentifier;

    invoke-virtual {v7}, Lsun/security/util/ObjectIdentifier;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 644
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8f

    goto :goto_97

    .line 645
    :cond_8f
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    const-string v7, "Unrecognized critical extension(s) in revoked CRL entry"

    invoke-direct {v2, v7}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 651
    :cond_97
    :goto_97
    invoke-virtual {v0}, Lsun/security/x509/X509CRLEntryImpl;->getRevocationReason()Ljava/security/cert/CRLReason;

    move-result-object v1

    .line 652
    if-nez v1, :cond_9f

    .line 653
    sget-object v1, Ljava/security/cert/CRLReason;->UNSPECIFIED:Ljava/security/cert/CRLReason;

    .line 655
    :cond_9f
    invoke-virtual {v0}, Lsun/security/x509/X509CRLEntryImpl;->getRevocationDate()Ljava/util/Date;

    move-result-object v7

    .line 656
    .local v7, "revocationDate":Ljava/util/Date;
    move-object/from16 v8, p0

    iget-object v9, v8, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v9}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v9

    if-nez v9, :cond_b3

    move-object v3, v0

    goto :goto_da

    .line 657
    :cond_b3
    new-instance v2, Ljava/security/cert/CertificateRevokedException;

    .line 659
    invoke-virtual {v4}, Ljava/security/cert/X509CRL;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v9

    invoke-virtual {v0}, Lsun/security/x509/X509CRLEntryImpl;->getExtensions()Ljava/util/Map;

    move-result-object v10

    invoke-direct {v2, v7, v1, v9, v10}, Ljava/security/cert/CertificateRevokedException;-><init>(Ljava/util/Date;Ljava/security/cert/CRLReason;Ljavax/security/auth/x500/X500Principal;Ljava/util/Map;)V

    move-object v13, v2

    .line 660
    .local v13, "t":Ljava/lang/Throwable;
    new-instance v11, Ljava/security/cert/CertPathValidatorException;

    .line 661
    invoke-virtual {v13}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v12

    const/4 v15, -0x1

    sget-object v16, Ljava/security/cert/CertPathValidatorException$BasicReason;->REVOKED:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v11

    .line 626
    .end local v0    # "entry":Lsun/security/x509/X509CRLEntryImpl;
    .end local v7    # "revocationDate":Ljava/util/Date;
    .end local v13    # "t":Ljava/lang/Throwable;
    .local v3, "entry":Lsun/security/x509/X509CRLEntryImpl;
    :catch_cf
    move-exception v0

    move-object/from16 v8, p0

    .line 627
    .local v0, "ce":Ljava/security/cert/CRLException;
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    invoke-direct {v2, v0}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 623
    .end local v0    # "ce":Ljava/security/cert/CRLException;
    :cond_d8
    move-object/from16 v8, p0

    .line 664
    .end local v4    # "crl":Ljava/security/cert/X509CRL;
    .end local v6    # "e":Ljava/security/cert/X509CRLEntry;
    :goto_da
    goto/16 :goto_32

    .line 665
    :cond_dc
    move-object/from16 v8, p0

    move-object/from16 v5, p1

    return-void
.end method

.method private blacklist checkCRLs(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/security/cert/X509Certificate;ZZLjava/util/Set;Ljava/util/Set;)V
    .registers 28
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .param p2, "prevKey"    # Ljava/security/PublicKey;
    .param p3, "prevCert"    # Ljava/security/cert/X509Certificate;
    .param p4, "signFlag"    # Z
    .param p5, "allowSeparateKey"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/security/PublicKey;",
            "Ljava/security/cert/X509Certificate;",
            "ZZ",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509Certificate;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 476
    .local p6, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .local p7, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v8, p6

    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_11

    .line 477
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v2, "RevocationChecker.checkCRLs() ---checking revocation status ..."

    invoke-virtual {v0, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 484
    :cond_11
    if-eqz v8, :cond_31

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 485
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_24

    .line 486
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v2, "RevocationChecker.checkCRLs() circular dependency"

    invoke-virtual {v0, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 489
    :cond_24
    new-instance v9, Ljava/security/cert/CertPathValidatorException;

    const/4 v13, -0x1

    sget-object v14, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v10, "Could not determine revocation status"

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v9

    .line 494
    :cond_31
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 495
    .local v2, "possibleCRLs":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v9, v0

    .line 496
    .local v9, "approvedCRLs":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    new-instance v0, Ljava/security/cert/X509CRLSelector;

    invoke-direct {v0}, Ljava/security/cert/X509CRLSelector;-><init>()V

    move-object v10, v0

    .line 497
    .local v10, "sel":Ljava/security/cert/X509CRLSelector;
    invoke-virtual {v10, v3}, Ljava/security/cert/X509CRLSelector;->setCertificateChecking(Ljava/security/cert/X509Certificate;)V

    .line 498
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v0

    const-wide/32 v4, 0xdbba0

    invoke-static {v10, v0, v4, v5}, Lsun/security/provider/certpath/CertPathHelper;->setDateAndTime(Ljava/security/cert/X509CRLSelector;Ljava/util/Date;J)V

    .line 501
    const/4 v0, 0x0

    .line 502
    .local v0, "networkFailureException":Ljava/security/cert/CertPathValidatorException;
    iget-object v4, v1, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object/from16 v19, v0

    .end local v0    # "networkFailureException":Ljava/security/cert/CertPathValidatorException;
    .local v19, "networkFailureException":Ljava/security/cert/CertPathValidatorException;
    :goto_5a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bf

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/security/cert/CertStore;

    .line 504
    .local v5, "store":Ljava/security/cert/CertStore;
    :try_start_67
    invoke-virtual {v5, v10}, Ljava/security/cert/CertStore;->getCRLs(Ljava/security/cert/CRLSelector;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/security/cert/CRL;

    .line 505
    .local v6, "crl":Ljava/security/cert/CRL;
    move-object v7, v6

    check-cast v7, Ljava/security/cert/X509CRL;

    invoke-interface {v2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_81
    .catch Ljava/security/cert/CertStoreException; {:try_start_67 .. :try_end_81} :catch_83

    .line 506
    nop

    .end local v6    # "crl":Ljava/security/cert/CRL;
    goto :goto_6f

    .line 507
    :catch_83
    move-exception v0

    goto :goto_86

    .line 520
    :cond_85
    goto :goto_be

    .line 507
    :goto_86
    move-object v13, v0

    .line 508
    .local v13, "e":Ljava/security/cert/CertStoreException;
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_a5

    .line 509
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RevocationChecker.checkCRLs() CertStoreException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    invoke-virtual {v13}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 509
    invoke-virtual {v0, v6}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 512
    :cond_a5
    if-nez v19, :cond_be

    .line 513
    invoke-virtual {v5}, Ljava/security/cert/CertStore;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v13}, Lsun/security/provider/certpath/CertStoreHelper;->isCausedByNetworkIssue(Ljava/lang/String;Ljava/security/cert/CertStoreException;)Z

    move-result v0

    if-eqz v0, :cond_be

    .line 515
    new-instance v11, Ljava/security/cert/CertPathValidatorException;

    const/4 v15, -0x1

    sget-object v16, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v12, "Unable to determine revocation status due to network error"

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    move-object/from16 v19, v11

    .line 521
    .end local v5    # "store":Ljava/security/cert/CertStore;
    .end local v13    # "e":Ljava/security/cert/CertStoreException;
    :cond_be
    :goto_be
    goto :goto_5a

    .line 523
    :cond_bf
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_dd

    .line 524
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RevocationChecker.checkCRLs() possible crls.size() = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 525
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 524
    invoke-virtual {v0, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 527
    :cond_dd
    const/16 v0, 0x9

    new-array v6, v0, [Z

    .line 528
    .local v6, "reasonsMask":[Z
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f4

    .line 531
    move-object/from16 v4, p2

    move/from16 v5, p4

    move-object/from16 v7, p7

    invoke-direct/range {v1 .. v7}, Lsun/security/provider/certpath/RevocationChecker;->verifyPossibleCRLs(Ljava/util/Set;Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Z[ZLjava/util/Set;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 536
    :cond_f4
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_112

    .line 537
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RevocationChecker.checkCRLs() approved crls.size() = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 537
    invoke-virtual {v0, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 543
    :cond_112
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    nop

    if-nez v0, :cond_125

    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->ALL_REASONS:[Z

    .line 544
    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([Z[Z)Z

    move-result v0

    if-eqz v0, :cond_125

    .line 546
    invoke-direct {v1, v3, v9}, Lsun/security/provider/certpath/RevocationChecker;->checkApprovedCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Set;)V

    goto :goto_166

    .line 551
    :cond_125
    :try_start_125
    iget-boolean v0, v1, Lsun/security/provider/certpath/RevocationChecker;->crlDP:Z

    if-eqz v0, :cond_153

    .line 552
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 554
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->sigProvider()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v1, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;
    :try_end_131
    .catch Ljava/security/cert/CertStoreException; {:try_start_125 .. :try_end_131} :catch_145

    .line 552
    const/16 v18, 0x0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move/from16 v11, p4

    move-object/from16 v17, p7

    move-object/from16 v16, v6

    .end local v6    # "reasonsMask":[Z
    .local v16, "reasonsMask":[Z
    :try_start_13d
    invoke-static/range {v10 .. v18}, Lsun/security/provider/certpath/DistributionPointFetcher;->getCRLs(Ljava/security/cert/X509CRLSelector;ZLjava/security/PublicKey;Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/util/List;[ZLjava/util/Set;Ljava/util/Date;)Ljava/util/Collection;

    move-result-object v0
    :try_end_141
    .catch Ljava/security/cert/CertStoreException; {:try_start_13d .. :try_end_141} :catch_14b

    .end local v16    # "reasonsMask":[Z
    .restart local v6    # "reasonsMask":[Z
    :try_start_141
    invoke-interface {v9, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_144
    .catch Ljava/security/cert/CertStoreException; {:try_start_141 .. :try_end_144} :catch_145

    goto :goto_153

    .line 557
    :catch_145
    move-exception v0

    move-object/from16 v12, p2

    move/from16 v11, p4

    goto :goto_18c

    .end local v6    # "reasonsMask":[Z
    .restart local v16    # "reasonsMask":[Z
    :catch_14b
    move-exception v0

    move-object/from16 v6, v16

    move-object/from16 v12, p2

    move/from16 v11, p4

    .end local v16    # "reasonsMask":[Z
    .restart local v6    # "reasonsMask":[Z
    goto :goto_18c

    .line 569
    :cond_153
    :goto_153
    nop

    .line 570
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    nop

    if-nez v0, :cond_167

    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->ALL_REASONS:[Z

    .line 571
    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([Z[Z)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 573
    invoke-direct {v1, v3, v9}, Lsun/security/provider/certpath/RevocationChecker;->checkApprovedCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Set;)V

    .line 604
    :goto_166
    return-void

    .line 575
    :cond_167
    if-eqz p5, :cond_176

    .line 577
    move-object/from16 v12, p2

    move/from16 v11, p4

    :try_start_16d
    invoke-direct {v1, v3, v12, v11, v8}, Lsun/security/provider/certpath/RevocationChecker;->verifyWithSeparateSigningKey(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;ZLjava/util/Set;)V
    :try_end_170
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_16d .. :try_end_170} :catch_171

    .line 579
    return-void

    .line 580
    :catch_171
    move-exception v0

    .line 581
    .local v0, "cpve":Ljava/security/cert/CertPathValidatorException;
    if-eqz v19, :cond_175

    .line 586
    throw v19

    .line 588
    :cond_175
    throw v0

    .line 591
    .end local v0    # "cpve":Ljava/security/cert/CertPathValidatorException;
    :cond_176
    move-object/from16 v12, p2

    move/from16 v11, p4

    if-eqz v19, :cond_17d

    .line 596
    throw v19

    .line 598
    :cond_17d
    new-instance v13, Ljava/security/cert/CertPathValidatorException;

    const/16 v17, -0x1

    sget-object v18, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v14, "Could not determine revocation status"

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v13 .. v18}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v13

    .line 557
    :goto_18c
    move-object v15, v0

    .line 558
    .local v15, "e":Ljava/security/cert/CertStoreException;
    instance-of v0, v15, Lsun/security/provider/certpath/PKIX$CertStoreTypeException;

    if-eqz v0, :cond_1ac

    .line 559
    move-object v0, v15

    check-cast v0, Lsun/security/provider/certpath/PKIX$CertStoreTypeException;

    .line 560
    .local v0, "cste":Lsun/security/provider/certpath/PKIX$CertStoreTypeException;
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$CertStoreTypeException;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v15}, Lsun/security/provider/certpath/CertStoreHelper;->isCausedByNetworkIssue(Ljava/lang/String;Ljava/security/cert/CertStoreException;)Z

    move-result v4

    if-eqz v4, :cond_1ac

    .line 562
    new-instance v13, Ljava/security/cert/CertPathValidatorException;

    const/16 v17, -0x1

    sget-object v18, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v14, "Unable to determine revocation status due to network error"

    const/16 v16, 0x0

    invoke-direct/range {v13 .. v18}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v13

    .line 568
    .end local v0    # "cste":Lsun/security/provider/certpath/PKIX$CertStoreTypeException;
    :cond_1ac
    new-instance v0, Ljava/security/cert/CertPathValidatorException;

    invoke-direct {v0, v15}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private blacklist checkCRLs(Ljava/security/cert/X509Certificate;Ljava/util/Collection;Ljava/util/Set;Ljava/security/PublicKey;Z)V
    .registers 15
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .param p4, "pubKey"    # Ljava/security/PublicKey;
    .param p5, "signFlag"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509Certificate;",
            ">;",
            "Ljava/security/PublicKey;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 465
    .local p2, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local p3, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 466
    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->trustAnchors()Ljava/util/Set;

    move-result-object v8

    .line 465
    const/4 v4, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v7, p3

    move-object v3, p4

    move v5, p5

    .end local p1    # "cert":Ljava/security/cert/X509Certificate;
    .end local p3    # "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    .end local p4    # "pubKey":Ljava/security/PublicKey;
    .end local p5    # "signFlag":Z
    .local v2, "cert":Ljava/security/cert/X509Certificate;
    .local v3, "pubKey":Ljava/security/PublicKey;
    .local v5, "signFlag":Z
    .local v7, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    invoke-direct/range {v1 .. v8}, Lsun/security/provider/certpath/RevocationChecker;->checkCRLs(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/security/cert/X509Certificate;ZZLjava/util/Set;Ljava/util/Set;)V

    .line 467
    return-void
.end method

.method private blacklist checkOCSP(Ljava/security/cert/X509Certificate;Ljava/util/Collection;)V
    .registers 21
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 671
    .local p2, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 673
    .local v2, "currCert":Lsun/security/x509/X509CertImpl;
    :try_start_3
    invoke-static/range {p1 .. p1}, Lsun/security/x509/X509CertImpl;->toImpl(Ljava/security/cert/X509Certificate;)Lsun/security/x509/X509CertImpl;

    move-result-object v0
    :try_end_7
    .catch Ljava/security/cert/CertificateException; {:try_start_3 .. :try_end_7} :catch_126

    move-object v2, v0

    .line 676
    nop

    .line 682
    const/4 v3, 0x0

    .line 683
    .local v3, "response":Lsun/security/provider/certpath/OCSPResponse;
    const/4 v4, 0x0

    .line 685
    .local v4, "certId":Lsun/security/provider/certpath/CertId;
    :try_start_b
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    if-eqz v0, :cond_21

    .line 686
    new-instance v0, Lsun/security/provider/certpath/CertId;

    iget-object v5, v1, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    .line 687
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getSerialNumberObject()Lsun/security/x509/SerialNumber;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lsun/security/provider/certpath/CertId;-><init>(Ljava/security/cert/X509Certificate;Lsun/security/x509/SerialNumber;)V

    move-object v4, v0

    .end local v4    # "certId":Lsun/security/provider/certpath/CertId;
    .local v0, "certId":Lsun/security/provider/certpath/CertId;
    goto :goto_37

    .line 726
    .end local v0    # "certId":Lsun/security/provider/certpath/CertId;
    .restart local v4    # "certId":Lsun/security/provider/certpath/CertId;
    :catch_1c
    move-exception v0

    move-object/from16 v5, p1

    goto/16 :goto_119

    .line 690
    :cond_21
    new-instance v0, Lsun/security/provider/certpath/CertId;

    iget-object v5, v1, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    invoke-virtual {v5}, Ljava/security/cert/TrustAnchor;->getCA()Ljavax/security/auth/x500/X500Principal;

    move-result-object v5

    iget-object v6, v1, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    invoke-virtual {v6}, Ljava/security/cert/TrustAnchor;->getCAPublicKey()Ljava/security/PublicKey;

    move-result-object v6

    .line 691
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getSerialNumberObject()Lsun/security/x509/SerialNumber;

    move-result-object v7

    invoke-direct {v0, v5, v6, v7}, Lsun/security/provider/certpath/CertId;-><init>(Ljavax/security/auth/x500/X500Principal;Ljava/security/PublicKey;Lsun/security/x509/SerialNumber;)V

    move-object v4, v0

    .line 695
    :goto_37
    iget-object v0, v1, Lsun/security/provider/certpath/RevocationChecker;->ocspResponses:Ljava/util/Map;
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_39} :catch_1c

    move-object/from16 v5, p1

    :try_start_3b
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 696
    .local v0, "responseBytes":[B
    if-eqz v0, :cond_95

    .line 697
    sget-object v6, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v6, :cond_52

    .line 698
    sget-object v6, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v7, "Found cached OCSP response"

    invoke-virtual {v6, v7}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    goto :goto_52

    .line 726
    .end local v0    # "responseBytes":[B
    :catch_4f
    move-exception v0

    goto/16 :goto_119

    .line 700
    .restart local v0    # "responseBytes":[B
    :cond_52
    :goto_52
    new-instance v6, Lsun/security/provider/certpath/OCSPResponse;

    invoke-direct {v6, v0}, Lsun/security/provider/certpath/OCSPResponse;-><init>([B)V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_57} :catch_4f

    move-object v7, v6

    .line 703
    .end local v3    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .local v7, "response":Lsun/security/provider/certpath/OCSPResponse;
    const/4 v3, 0x0

    .line 704
    .local v3, "nonce":[B
    :try_start_59
    iget-object v6, v1, Lsun/security/provider/certpath/RevocationChecker;->ocspExtensions:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v12, v3

    .end local v3    # "nonce":[B
    .local v12, "nonce":[B
    :goto_60
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_83

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/security/cert/Extension;

    .line 705
    .local v3, "ext":Ljava/security/cert/Extension;
    invoke-interface {v3}, Ljava/security/cert/Extension;->getId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "1.3.6.1.5.5.7.48.1.2"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_82

    .line 706
    invoke-interface {v3}, Ljava/security/cert/Extension;->getValue()[B

    move-result-object v8

    move-object v12, v8

    .end local v12    # "nonce":[B
    .local v8, "nonce":[B
    goto :goto_82

    .line 726
    .end local v0    # "responseBytes":[B
    .end local v3    # "ext":Ljava/security/cert/Extension;
    .end local v8    # "nonce":[B
    :catch_7e
    move-exception v0

    move-object v3, v7

    goto/16 :goto_119

    .line 708
    .restart local v0    # "responseBytes":[B
    .restart local v12    # "nonce":[B
    :cond_82
    :goto_82
    goto :goto_60

    .line 709
    :cond_83
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    iget-object v9, v1, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    iget-object v10, v1, Lsun/security/provider/certpath/RevocationChecker;->responderCert:Ljava/security/cert/X509Certificate;

    iget-object v3, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 710
    invoke-virtual {v3}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v11

    .line 709
    invoke-virtual/range {v7 .. v12}, Lsun/security/provider/certpath/OCSPResponse;->verify(Ljava/util/List;Ljava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;Ljava/util/Date;[B)V
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_94} :catch_7e

    .line 712
    .end local v12    # "nonce":[B
    goto :goto_b3

    .line 713
    .end local v7    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .local v3, "response":Lsun/security/provider/certpath/OCSPResponse;
    :cond_95
    :try_start_95
    iget-object v6, v1, Lsun/security/provider/certpath/RevocationChecker;->responderURI:Ljava/net/URI;

    if-eqz v6, :cond_9c

    .line 714
    iget-object v6, v1, Lsun/security/provider/certpath/RevocationChecker;->responderURI:Ljava/net/URI;

    goto :goto_a0

    .line 715
    :cond_9c
    invoke-static {v2}, Lsun/security/provider/certpath/OCSP;->getResponderURI(Lsun/security/x509/X509CertImpl;)Ljava/net/URI;

    move-result-object v6

    :goto_a0
    move-object v8, v6

    .line 716
    .local v8, "responderURI":Ljava/net/URI;
    if-eqz v8, :cond_10f

    .line 722
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    iget-object v9, v1, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    iget-object v10, v1, Lsun/security/provider/certpath/RevocationChecker;->responderCert:Ljava/security/cert/X509Certificate;

    iget-object v12, v1, Lsun/security/provider/certpath/RevocationChecker;->ocspExtensions:Ljava/util/List;

    const/4 v11, 0x0

    invoke-static/range {v7 .. v12}, Lsun/security/provider/certpath/OCSP;->check(Ljava/util/List;Ljava/net/URI;Ljava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;Ljava/util/Date;Ljava/util/List;)Lsun/security/provider/certpath/OCSPResponse;

    move-result-object v6
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_b2} :catch_4f

    move-object v7, v6

    .line 730
    .end local v0    # "responseBytes":[B
    .end local v3    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .end local v8    # "responderURI":Ljava/net/URI;
    .restart local v7    # "response":Lsun/security/provider/certpath/OCSPResponse;
    :goto_b3
    nop

    .line 732
    nop

    .line 733
    invoke-virtual {v7, v4}, Lsun/security/provider/certpath/OCSPResponse;->getSingleResponse(Lsun/security/provider/certpath/CertId;)Lsun/security/provider/certpath/OCSPResponse$SingleResponse;

    move-result-object v0

    .line 734
    .local v0, "rs":Lsun/security/provider/certpath/OCSP$RevocationStatus;
    invoke-interface {v0}, Lsun/security/provider/certpath/OCSP$RevocationStatus;->getCertStatus()Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;

    move-result-object v3

    .line 735
    .local v3, "certStatus":Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;
    sget-object v6, Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;->REVOKED:Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;

    if-ne v3, v6, :cond_f7

    .line 736
    invoke-interface {v0}, Lsun/security/provider/certpath/OCSP$RevocationStatus;->getRevocationTime()Ljava/util/Date;

    move-result-object v6

    .line 737
    .local v6, "revocationTime":Ljava/util/Date;
    iget-object v8, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v8}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v8

    if-nez v8, :cond_d2

    .line 745
    .end local v6    # "revocationTime":Ljava/util/Date;
    :goto_d1
    goto :goto_fc

    .line 738
    .restart local v6    # "revocationTime":Ljava/util/Date;
    :cond_d2
    new-instance v8, Ljava/security/cert/CertificateRevokedException;

    .line 739
    invoke-interface {v0}, Lsun/security/provider/certpath/OCSP$RevocationStatus;->getRevocationReason()Ljava/security/cert/CRLReason;

    move-result-object v9

    .line 740
    invoke-virtual {v7}, Lsun/security/provider/certpath/OCSPResponse;->getSignerCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v10

    invoke-virtual {v10}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v10

    .line 741
    invoke-interface {v0}, Lsun/security/provider/certpath/OCSP$RevocationStatus;->getSingleExtensions()Ljava/util/Map;

    move-result-object v11

    invoke-direct {v8, v6, v9, v10, v11}, Ljava/security/cert/CertificateRevokedException;-><init>(Ljava/util/Date;Ljava/security/cert/CRLReason;Ljavax/security/auth/x500/X500Principal;Ljava/util/Map;)V

    move-object v14, v8

    .line 742
    .local v14, "t":Ljava/lang/Throwable;
    new-instance v12, Ljava/security/cert/CertPathValidatorException;

    invoke-virtual {v14}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v13

    const/16 v16, -0x1

    sget-object v17, Ljava/security/cert/CertPathValidatorException$BasicReason;->REVOKED:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const/4 v15, 0x0

    invoke-direct/range {v12 .. v17}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v12

    .line 745
    .end local v6    # "revocationTime":Ljava/util/Date;
    .end local v14    # "t":Ljava/lang/Throwable;
    :cond_f7
    sget-object v6, Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;->UNKNOWN:Lsun/security/provider/certpath/OCSP$RevocationStatus$CertStatus;

    if-eq v3, v6, :cond_fd

    goto :goto_d1

    .line 751
    :goto_fc
    return-void

    .line 746
    :cond_fd
    new-instance v8, Ljava/security/cert/CertPathValidatorException;

    iget-object v6, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 748
    invoke-virtual {v6}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certPath()Ljava/security/cert/CertPath;

    move-result-object v11

    const/4 v12, -0x1

    sget-object v13, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v9, "Certificate\'s revocation status is unknown"

    const/4 v10, 0x0

    invoke-direct/range {v8 .. v13}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v8

    .line 717
    .end local v7    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .local v0, "responseBytes":[B
    .local v3, "response":Lsun/security/provider/certpath/OCSPResponse;
    .restart local v8    # "responderURI":Ljava/net/URI;
    :cond_10f
    :try_start_10f
    new-instance v6, Ljava/security/cert/CertPathValidatorException;

    const-string v7, "Certificate does not specify OCSP responder"

    const/4 v9, -0x1

    const/4 v10, 0x0

    invoke-direct {v6, v7, v10, v10, v9}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;I)V

    .end local v2    # "currCert":Lsun/security/x509/X509CertImpl;
    .end local v3    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .end local v4    # "certId":Lsun/security/provider/certpath/CertId;
    .end local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    .end local p1    # "cert":Ljava/security/cert/X509Certificate;
    .end local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    throw v6
    :try_end_119
    .catch Ljava/io/IOException; {:try_start_10f .. :try_end_119} :catch_4f

    .line 726
    .end local v0    # "responseBytes":[B
    .end local v8    # "responderURI":Ljava/net/URI;
    .restart local v2    # "currCert":Lsun/security/x509/X509CertImpl;
    .restart local v3    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .restart local v4    # "certId":Lsun/security/provider/certpath/CertId;
    .restart local p0    # "this":Lsun/security/provider/certpath/RevocationChecker;
    .restart local p1    # "cert":Ljava/security/cert/X509Certificate;
    .restart local p2    # "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    :goto_119
    move-object v8, v0

    .line 727
    .local v8, "e":Ljava/io/IOException;
    new-instance v6, Ljava/security/cert/CertPathValidatorException;

    const/4 v10, -0x1

    sget-object v11, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v7, "Unable to determine revocation status due to network error"

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v6

    .line 674
    .end local v3    # "response":Lsun/security/provider/certpath/OCSPResponse;
    .end local v4    # "certId":Lsun/security/provider/certpath/CertId;
    .end local v8    # "e":Ljava/io/IOException;
    :catch_126
    move-exception v0

    move-object/from16 v5, p1

    .line 675
    .local v0, "ce":Ljava/security/cert/CertificateException;
    new-instance v3, Ljava/security/cert/CertPathValidatorException;

    invoke-direct {v3, v0}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method

.method private static blacklist getResponderCert(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;
    .registers 8
    .param p0, "issuer"    # Ljava/lang/String;
    .param p1, "serial"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;",
            "Ljava/util/List<",
            "Ljava/security/cert/CertStore;",
            ">;)",
            "Ljava/security/cert/X509Certificate;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 246
    .local p2, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local p3, "stores":Ljava/util/List;, "Ljava/util/List<Ljava/security/cert/CertStore;>;"
    new-instance v0, Ljava/security/cert/X509CertSelector;

    invoke-direct {v0}, Ljava/security/cert/X509CertSelector;-><init>()V

    .line 248
    .local v0, "sel":Ljava/security/cert/X509CertSelector;
    :try_start_5
    new-instance v1, Ljavax/security/auth/x500/X500Principal;

    invoke-direct {v1, p0}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/cert/X509CertSelector;->setIssuer(Ljavax/security/auth/x500/X500Principal;)V
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_2b

    .line 252
    nop

    .line 254
    :try_start_e
    new-instance v1, Ljava/math/BigInteger;

    invoke-static {p1}, Lsun/security/provider/certpath/RevocationChecker;->stripOutSeparators(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-direct {v1, v2, v3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/security/cert/X509CertSelector;->setSerialNumber(Ljava/math/BigInteger;)V
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_e .. :try_end_1c} :catch_22

    .line 258
    nop

    .line 259
    invoke-static {v0, p2, p3}, Lsun/security/provider/certpath/RevocationChecker;->getResponderCert(Ljava/security/cert/X509CertSelector;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;

    move-result-object v1

    return-object v1

    .line 255
    :catch_22
    move-exception v1

    .line 256
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    const-string v3, "cannot parse ocsp.responderCertSerialNumber property"

    invoke-direct {v2, v3, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 249
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :catch_2b
    move-exception v1

    .line 250
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    const-string v3, "cannot parse ocsp.responderCertIssuerName property"

    invoke-direct {v2, v3, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static blacklist getResponderCert(Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;
    .registers 7
    .param p0, "subject"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;",
            "Ljava/util/List<",
            "Ljava/security/cert/CertStore;",
            ">;)",
            "Ljava/security/cert/X509Certificate;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 230
    .local p1, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local p2, "stores":Ljava/util/List;, "Ljava/util/List<Ljava/security/cert/CertStore;>;"
    new-instance v0, Ljava/security/cert/X509CertSelector;

    invoke-direct {v0}, Ljava/security/cert/X509CertSelector;-><init>()V

    .line 232
    .local v0, "sel":Ljava/security/cert/X509CertSelector;
    :try_start_5
    new-instance v1, Ljavax/security/auth/x500/X500Principal;

    invoke-direct {v1, p0}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/cert/X509CertSelector;->setSubject(Ljavax/security/auth/x500/X500Principal;)V
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_13

    .line 236
    nop

    .line 237
    invoke-static {v0, p1, p2}, Lsun/security/provider/certpath/RevocationChecker;->getResponderCert(Ljava/security/cert/X509CertSelector;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;

    move-result-object v1

    return-object v1

    .line 233
    :catch_13
    move-exception v1

    .line 234
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    const-string v3, "cannot parse ocsp.responderCertSubjectName property"

    invoke-direct {v2, v3, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static blacklist getResponderCert(Ljava/security/cert/X509CertSelector;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;
    .registers 9
    .param p0, "sel"    # Ljava/security/cert/X509CertSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509CertSelector;",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;",
            "Ljava/util/List<",
            "Ljava/security/cert/CertStore;",
            ">;)",
            "Ljava/security/cert/X509Certificate;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 268
    .local p1, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local p2, "stores":Ljava/util/List;, "Ljava/util/List<Ljava/security/cert/CertStore;>;"
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/TrustAnchor;

    .line 269
    .local v1, "anchor":Ljava/security/cert/TrustAnchor;
    invoke-virtual {v1}, Ljava/security/cert/TrustAnchor;->getTrustedCert()Ljava/security/cert/X509Certificate;

    move-result-object v2

    .line 270
    .local v2, "cert":Ljava/security/cert/X509Certificate;
    if-nez v2, :cond_17

    .line 271
    goto :goto_4

    .line 273
    :cond_17
    invoke-virtual {p0, v2}, Ljava/security/cert/X509CertSelector;->match(Ljava/security/cert/Certificate;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 274
    return-object v2

    .line 273
    :cond_1e
    nop

    .line 276
    .end local v1    # "anchor":Ljava/security/cert/TrustAnchor;
    .end local v2    # "cert":Ljava/security/cert/X509Certificate;
    goto :goto_4

    .line 278
    :cond_20
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/CertStore;

    .line 280
    .local v1, "store":Ljava/security/cert/CertStore;
    nop

    .line 281
    :try_start_31
    invoke-virtual {v1, p0}, Ljava/security/cert/CertStore;->getCertificates(Ljava/security/cert/CertSelector;)Ljava/util/Collection;

    move-result-object v2

    .line 282
    .local v2, "certs":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/security/cert/Certificate;>;"
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_48

    .line 283
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/security/cert/X509Certificate;
    :try_end_45
    .catch Ljava/security/cert/CertStoreException; {:try_start_31 .. :try_end_45} :catch_46

    return-object v3

    .line 285
    .end local v2    # "certs":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/security/cert/Certificate;>;"
    :catch_46
    move-exception v2

    goto :goto_4b

    .line 282
    .restart local v2    # "certs":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/security/cert/Certificate;>;"
    :cond_48
    nop

    .line 291
    .end local v2    # "certs":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/security/cert/Certificate;>;"
    nop

    .line 292
    .end local v1    # "store":Ljava/security/cert/CertStore;
    goto :goto_24

    .line 285
    .restart local v1    # "store":Ljava/security/cert/CertStore;
    :goto_4b
    nop

    .line 287
    .local v2, "e":Ljava/security/cert/CertStoreException;
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v3, :cond_66

    .line 288
    sget-object v3, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CertStore exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 290
    :cond_66
    goto :goto_24

    .line 293
    .end local v1    # "store":Ljava/security/cert/CertStore;
    .end local v2    # "e":Ljava/security/cert/CertStoreException;
    :cond_67
    new-instance v0, Ljava/security/cert/CertPathValidatorException;

    const-string v1, "Cannot find the responder\'s certificate (set using the OCSP security properties)."

    invoke-direct {v0, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getResponderCert(Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;
    .registers 5
    .param p0, "rp"    # Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;",
            "Ljava/util/List<",
            "Ljava/security/cert/CertStore;",
            ">;)",
            "Ljava/security/cert/X509Certificate;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 212
    .local p1, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    .local p2, "stores":Ljava/util/List;, "Ljava/util/List<Ljava/security/cert/CertStore;>;"
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspSubject:Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 213
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspSubject:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lsun/security/provider/certpath/RevocationChecker;->getResponderCert(Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;

    move-result-object v0

    return-object v0

    .line 214
    :cond_b
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspIssuer:Ljava/lang/String;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspSerial:Ljava/lang/String;

    if-eqz v0, :cond_1c

    .line 215
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspIssuer:Ljava/lang/String;

    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspSerial:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lsun/security/provider/certpath/RevocationChecker;->getResponderCert(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;

    move-result-object v0

    return-object v0

    .line 217
    :cond_1c
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspIssuer:Ljava/lang/String;

    if-nez v0, :cond_26

    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspSerial:Ljava/lang/String;

    if-nez v0, :cond_26

    .line 222
    const/4 v0, 0x0

    return-object v0

    .line 218
    :cond_26
    new-instance v0, Ljava/security/cert/CertPathValidatorException;

    const-string v1, "Must specify both ocsp.responderCertIssuerName and ocsp.responderCertSerialNumber properties"

    invoke-direct {v0, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getRevocationProperties()Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;
    .registers 1

    .line 181
    new-instance v0, Lsun/security/provider/certpath/RevocationChecker$1;

    invoke-direct {v0}, Lsun/security/provider/certpath/RevocationChecker$1;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;

    return-object v0
.end method

.method private blacklist isSoftFailException(Ljava/security/cert/CertPathValidatorException;)Z
    .registers 10
    .param p1, "e"    # Ljava/security/cert/CertPathValidatorException;

    .line 425
    iget-boolean v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFail:Z

    if-eqz v0, :cond_2c

    .line 426
    invoke-virtual {p1}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object v0

    sget-object v1, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    if-ne v0, v1, :cond_2c

    .line 429
    new-instance v2, Ljava/security/cert/CertPathValidatorException;

    .line 430
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v0}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certPath()Ljava/security/cert/CertPath;

    move-result-object v5

    iget v6, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    .line 431
    invoke-virtual {p1}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    .line 432
    .local v2, "e2":Ljava/security/cert/CertPathValidatorException;
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 433
    const/4 v0, 0x1

    return v0

    .line 435
    .end local v2    # "e2":Ljava/security/cert/CertPathValidatorException;
    :cond_2c
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist stripOutSeparators(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "value"    # Ljava/lang/String;

    .line 758
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 759
    .local v0, "chars":[C
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 760
    .local v1, "hexNumber":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    array-length v3, v0

    if-ge v2, v3, :cond_20

    .line 761
    const-string v3, "0123456789ABCDEFabcdef"

    aget-char v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1d

    .line 762
    aget-char v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 760
    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_20
    nop

    .line 765
    .end local v2    # "i":I
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist toURI(Ljava/lang/String;)Ljava/net/URI;
    .registers 4
    .param p0, "uriString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 170
    if-eqz p0, :cond_11

    .line 171
    :try_start_2
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_7} :catch_8

    return-object v0

    .line 174
    :catch_8
    move-exception v0

    .line 175
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/security/cert/CertPathValidatorException;

    const-string v2, "cannot parse ocsp.responderURL property"

    invoke-direct {v1, v2, v0}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 173
    .end local v0    # "e":Ljava/net/URISyntaxException;
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist updateState(Ljava/security/cert/X509Certificate;)V
    .registers 4
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 441
    iput-object p1, p0, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    .line 444
    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    .line 445
    .local v0, "pubKey":Ljava/security/PublicKey;
    invoke-static {v0}, Lsun/security/provider/certpath/PKIX;->isDSAPublicKeyWithoutParams(Ljava/security/PublicKey;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 447
    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker;->prevPubKey:Ljava/security/PublicKey;

    invoke-static {v0, v1}, Lsun/security/provider/certpath/BasicChecker;->makeInheritedParamsKey(Ljava/security/PublicKey;Ljava/security/PublicKey;)Ljava/security/PublicKey;

    move-result-object v0

    .line 449
    :cond_12
    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->prevPubKey:Ljava/security/PublicKey;

    .line 450
    invoke-static {p1}, Lsun/security/provider/certpath/RevocationChecker;->certCanSignCrl(Ljava/security/cert/X509Certificate;)Z

    move-result v1

    iput-boolean v1, p0, Lsun/security/provider/certpath/RevocationChecker;->crlSignFlag:Z

    .line 451
    iget v1, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    if-lez v1, :cond_24

    .line 452
    iget v1, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    .line 454
    :cond_24
    return-void
.end method

.method private blacklist verifyPossibleCRLs(Ljava/util/Set;Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Z[ZLjava/util/Set;)Ljava/util/Collection;
    .registers 24
    .param p2, "cert"    # Ljava/security/cert/X509Certificate;
    .param p3, "prevKey"    # Ljava/security/PublicKey;
    .param p4, "signFlag"    # Z
    .param p5, "reasonsMask"    # [Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509CRL;",
            ">;",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/security/PublicKey;",
            "Z[Z",
            "Ljava/util/Set<",
            "Ljava/security/cert/TrustAnchor;",
            ">;)",
            "Ljava/util/Collection<",
            "Ljava/security/cert/X509CRL;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 809
    .local p1, "crls":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    .local p6, "anchors":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/TrustAnchor;>;"
    move-object/from16 v1, p0

    :try_start_2
    invoke-static/range {p2 .. p2}, Lsun/security/x509/X509CertImpl;->toImpl(Ljava/security/cert/X509Certificate;)Lsun/security/x509/X509CertImpl;

    move-result-object v0

    move-object v2, v0

    .line 810
    .local v2, "certImpl":Lsun/security/x509/X509CertImpl;
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v0, :cond_2b

    .line 811
    sget-object v0, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RevocationChecker.verifyPossibleCRLs: Checking CRLDPs for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 813
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 811
    invoke-virtual {v0, v3}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    goto :goto_2b

    .line 845
    .end local v2    # "certImpl":Lsun/security/x509/X509CertImpl;
    :catch_26
    move-exception v0

    move-object/from16 v5, p5

    goto/16 :goto_b4

    .line 815
    .restart local v2    # "certImpl":Lsun/security/x509/X509CertImpl;
    :cond_2b
    :goto_2b
    nop

    .line 816
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getCRLDistributionPointsExtension()Lsun/security/x509/CRLDistributionPointsExtension;

    move-result-object v0

    .line 817
    .local v0, "ext":Lsun/security/x509/CRLDistributionPointsExtension;
    const/4 v3, 0x0

    .line 818
    .local v3, "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    if-nez v0, :cond_53

    .line 822
    invoke-virtual {v2}, Lsun/security/x509/X509CertImpl;->getIssuerDN()Ljava/security/Principal;

    move-result-object v4

    check-cast v4, Lsun/security/x509/X500Name;

    .line 823
    .local v4, "certIssuer":Lsun/security/x509/X500Name;
    new-instance v5, Lsun/security/x509/DistributionPoint;

    new-instance v6, Lsun/security/x509/GeneralNames;

    invoke-direct {v6}, Lsun/security/x509/GeneralNames;-><init>()V

    new-instance v7, Lsun/security/x509/GeneralName;

    invoke-direct {v7, v4}, Lsun/security/x509/GeneralName;-><init>(Lsun/security/x509/GeneralNameInterface;)V

    .line 824
    invoke-virtual {v6, v7}, Lsun/security/x509/GeneralNames;->add(Lsun/security/x509/GeneralName;)Lsun/security/x509/GeneralNames;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7, v7}, Lsun/security/x509/DistributionPoint;-><init>(Lsun/security/x509/GeneralNames;[ZLsun/security/x509/GeneralNames;)V

    .line 826
    .local v5, "point":Lsun/security/x509/DistributionPoint;
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 827
    .end local v3    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .end local v4    # "certIssuer":Lsun/security/x509/X500Name;
    .end local v5    # "point":Lsun/security/x509/DistributionPoint;
    .local v6, "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    move-object v13, v6

    goto :goto_5b

    .line 828
    .end local v6    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .restart local v3    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    :cond_53
    const-string v4, "points"

    invoke-virtual {v0, v4}, Lsun/security/x509/CRLDistributionPointsExtension;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    move-object v6, v4

    .end local v3    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .restart local v6    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    move-object v13, v6

    .line 830
    .end local v6    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .local v13, "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    :goto_5b
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    move-object v14, v3

    .line 831
    .local v14, "results":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_65
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b1

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/security/x509/DistributionPoint;

    .line 832
    .local v3, "point":Lsun/security/x509/DistributionPoint;
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_75
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a2

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/security/cert/X509CRL;

    .line 833
    .local v4, "crl":Ljava/security/cert/X509CRL;
    iget-object v5, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 835
    invoke-virtual {v5}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->sigProvider()Ljava/lang/String;

    move-result-object v9

    iget-object v11, v1, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;

    iget-object v5, v1, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 836
    invoke-virtual {v5}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->date()Ljava/util/Date;

    move-result-object v12

    .line 833
    const/4 v8, 0x0

    move-object/from16 v7, p3

    move/from16 v6, p4

    move-object/from16 v5, p5

    move-object/from16 v10, p6

    invoke-static/range {v2 .. v12}, Lsun/security/provider/certpath/DistributionPointFetcher;->verifyCRL(Lsun/security/x509/X509CertImpl;Lsun/security/x509/DistributionPoint;Ljava/security/cert/X509CRL;[ZZLjava/security/PublicKey;Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Ljava/util/Date;)Z

    move-result v8

    if-eqz v8, :cond_a1

    .line 838
    invoke-interface {v14, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 840
    .end local v4    # "crl":Ljava/security/cert/X509CRL;
    :cond_a1
    goto :goto_75

    .line 841
    :cond_a2
    sget-object v4, Lsun/security/provider/certpath/RevocationChecker;->ALL_REASONS:[Z
    :try_end_a4
    .catch Ljava/security/cert/CertificateException; {:try_start_2 .. :try_end_a4} :catch_26
    .catch Ljava/security/cert/CRLException; {:try_start_2 .. :try_end_a4} :catch_26
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_a4} :catch_26

    move-object/from16 v5, p5

    :try_start_a6
    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([Z[Z)Z

    move-result v4
    :try_end_aa
    .catch Ljava/security/cert/CertificateException; {:try_start_a6 .. :try_end_aa} :catch_af
    .catch Ljava/security/cert/CRLException; {:try_start_a6 .. :try_end_aa} :catch_af
    .catch Ljava/io/IOException; {:try_start_a6 .. :try_end_aa} :catch_af

    if-eqz v4, :cond_ad

    .line 842
    goto :goto_b3

    .line 841
    :cond_ad
    nop

    .line 843
    .end local v3    # "point":Lsun/security/x509/DistributionPoint;
    goto :goto_65

    .line 845
    .end local v0    # "ext":Lsun/security/x509/CRLDistributionPointsExtension;
    .end local v2    # "certImpl":Lsun/security/x509/X509CertImpl;
    .end local v13    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .end local v14    # "results":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    :catch_af
    move-exception v0

    goto :goto_b4

    .line 831
    .restart local v0    # "ext":Lsun/security/x509/CRLDistributionPointsExtension;
    .restart local v2    # "certImpl":Lsun/security/x509/X509CertImpl;
    .restart local v13    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .restart local v14    # "results":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    :cond_b1
    move-object/from16 v5, p5

    .line 844
    :goto_b3
    return-object v14

    .line 845
    .end local v0    # "ext":Lsun/security/x509/CRLDistributionPointsExtension;
    .end local v2    # "certImpl":Lsun/security/x509/X509CertImpl;
    .end local v13    # "points":Ljava/util/List;, "Ljava/util/List<Lsun/security/x509/DistributionPoint;>;"
    .end local v14    # "results":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509CRL;>;"
    :goto_b4
    nop

    .line 846
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v2, :cond_d6

    .line 847
    sget-object v2, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception while verifying CRL: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 848
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 850
    :cond_d6
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    return-object v2
.end method

.method private blacklist verifyWithSeparateSigningKey(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;ZLjava/util/Set;)V
    .registers 14
    .param p1, "cert"    # Ljava/security/cert/X509Certificate;
    .param p2, "prevKey"    # Ljava/security/PublicKey;
    .param p3, "signFlag"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/X509Certificate;",
            "Ljava/security/PublicKey;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/security/cert/X509Certificate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 882
    .local p4, "stackedCerts":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/X509Certificate;>;"
    const-string v0, "revocation status"

    .line 883
    .local v0, "msg":Ljava/lang/String;
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v1, :cond_21

    .line 884
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RevocationChecker.verifyWithSeparateSigningKey() ---checking "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 892
    :cond_21
    if-eqz p4, :cond_41

    invoke-interface {p4, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 893
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v1, :cond_34

    .line 894
    sget-object v1, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    const-string v2, "RevocationChecker.verifyWithSeparateSigningKey() circular dependency"

    invoke-virtual {v1, v2}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 898
    :cond_34
    new-instance v3, Ljava/security/cert/CertPathValidatorException;

    const/4 v7, -0x1

    sget-object v8, Ljava/security/cert/CertPathValidatorException$BasicReason;->UNDETERMINED_REVOCATION_STATUS:Ljava/security/cert/CertPathValidatorException$BasicReason;

    const-string v4, "Could not determine revocation status"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/security/cert/CertPath;ILjava/security/cert/CertPathValidatorException$Reason;)V

    throw v3

    .line 907
    :cond_41
    if-nez p3, :cond_48

    .line 908
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, p4}, Lsun/security/provider/certpath/RevocationChecker;->buildToNewKey(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/util/Set;)V

    goto :goto_4b

    .line 910
    :cond_48
    invoke-direct {p0, p1, p2, p4}, Lsun/security/provider/certpath/RevocationChecker;->buildToNewKey(Ljava/security/cert/X509Certificate;Ljava/security/PublicKey;Ljava/util/Set;)V

    .line 912
    :goto_4b
    return-void
.end method


# virtual methods
.method public whitelist test-api check(Ljava/security/cert/Certificate;Ljava/util/Collection;)V
    .registers 6
    .param p1, "cert"    # Ljava/security/cert/Certificate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/cert/Certificate;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 337
    .local p2, "unresolvedCritExts":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    move-object v0, p1

    check-cast v0, Ljava/security/cert/X509Certificate;

    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker;->prevPubKey:Ljava/security/PublicKey;

    iget-boolean v2, p0, Lsun/security/provider/certpath/RevocationChecker;->crlSignFlag:Z

    invoke-direct {p0, v0, p2, v1, v2}, Lsun/security/provider/certpath/RevocationChecker;->check(Ljava/security/cert/X509Certificate;Ljava/util/Collection;Ljava/security/PublicKey;Z)V

    .line 339
    return-void
.end method

.method public bridge synthetic whitelist test-api clone()Ljava/lang/Object;
    .registers 2

    .line 51
    invoke-virtual {p0}, Lsun/security/provider/certpath/RevocationChecker;->clone()Lsun/security/provider/certpath/RevocationChecker;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api clone()Ljava/security/cert/PKIXRevocationChecker;
    .registers 2

    .line 51
    invoke-virtual {p0}, Lsun/security/provider/certpath/RevocationChecker;->clone()Lsun/security/provider/certpath/RevocationChecker;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clone()Lsun/security/provider/certpath/RevocationChecker;
    .registers 4

    .line 1101
    invoke-super {p0}, Ljava/security/cert/PKIXRevocationChecker;->clone()Ljava/security/cert/PKIXRevocationChecker;

    move-result-object v0

    check-cast v0, Lsun/security/provider/certpath/RevocationChecker;

    .line 1104
    .local v0, "copy":Lsun/security/provider/certpath/RevocationChecker;
    new-instance v1, Ljava/util/LinkedList;

    iget-object v2, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    invoke-direct {v1, v2}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    .line 1105
    return-object v0
.end method

.method public whitelist test-api getSoftFailExceptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/security/cert/CertPathValidatorException;",
            ">;"
        }
    .end annotation

    .line 330
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getSupportedExtensions()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 325
    const/4 v0, 0x0

    return-object v0
.end method

.method blacklist init(Ljava/security/cert/TrustAnchor;Lsun/security/provider/certpath/PKIX$ValidatorParams;)V
    .registers 11
    .param p1, "anchor"    # Ljava/security/cert/TrustAnchor;
    .param p2, "params"    # Lsun/security/provider/certpath/PKIX$ValidatorParams;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 102
    invoke-static {}, Lsun/security/provider/certpath/RevocationChecker;->getRevocationProperties()Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;

    move-result-object v0

    .line 103
    .local v0, "rp":Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;
    invoke-virtual {p0}, Ljava/security/cert/PKIXRevocationChecker;->getOcspResponder()Ljava/net/URI;

    move-result-object v1

    .line 104
    .local v1, "uri":Ljava/net/URI;
    if-nez v1, :cond_11

    iget-object v2, v0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspUrl:Ljava/lang/String;

    invoke-static {v2}, Lsun/security/provider/certpath/RevocationChecker;->toURI(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v2

    goto :goto_12

    :cond_11
    move-object v2, v1

    :goto_12
    iput-object v2, p0, Lsun/security/provider/certpath/RevocationChecker;->responderURI:Ljava/net/URI;

    .line 105
    invoke-virtual {p0}, Ljava/security/cert/PKIXRevocationChecker;->getOcspResponderCert()Ljava/security/cert/X509Certificate;

    move-result-object v2

    .line 106
    .local v2, "cert":Ljava/security/cert/X509Certificate;
    if-nez v2, :cond_27

    .line 107
    invoke-virtual {p2}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->trustAnchors()Ljava/util/Set;

    move-result-object v3

    .line 108
    invoke-virtual {p2}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certStores()Ljava/util/List;

    move-result-object v4

    .line 107
    invoke-static {v0, v3, v4}, Lsun/security/provider/certpath/RevocationChecker;->getResponderCert(Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;Ljava/util/Set;Ljava/util/List;)Ljava/security/cert/X509Certificate;

    move-result-object v3

    goto :goto_28

    .line 109
    :cond_27
    move-object v3, v2

    :goto_28
    iput-object v3, p0, Lsun/security/provider/certpath/RevocationChecker;->responderCert:Ljava/security/cert/X509Certificate;

    .line 110
    invoke-virtual {p0}, Ljava/security/cert/PKIXRevocationChecker;->getOptions()Ljava/util/Set;

    move-result-object v3

    .line 111
    .local v3, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/security/cert/PKIXRevocationChecker$Option;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_32
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_62

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/security/cert/PKIXRevocationChecker$Option;

    .line 112
    .local v5, "option":Ljava/security/cert/PKIXRevocationChecker$Option;
    sget-object v6, Lsun/security/provider/certpath/RevocationChecker$2;->$SwitchMap$java$security$cert$PKIXRevocationChecker$Option:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_104

    .line 119
    new-instance v4, Ljava/security/cert/CertPathValidatorException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unrecognized revocation parameter option: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 117
    :pswitch_60
    nop

    .line 122
    .end local v5    # "option":Ljava/security/cert/PKIXRevocationChecker$Option;
    goto :goto_32

    .line 123
    :cond_62
    sget-object v4, Ljava/security/cert/PKIXRevocationChecker$Option;->SOFT_FAIL:Ljava/security/cert/PKIXRevocationChecker$Option;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->softFail:Z

    .line 126
    iget-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->legacy:Z

    if-eqz v4, :cond_7e

    .line 127
    iget-boolean v4, v0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->ocspEnabled:Z

    if-eqz v4, :cond_75

    sget-object v4, Lsun/security/provider/certpath/RevocationChecker$Mode;->PREFER_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    goto :goto_77

    :cond_75
    sget-object v4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_CRLS:Lsun/security/provider/certpath/RevocationChecker$Mode;

    :goto_77
    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    .line 128
    iget-boolean v4, v0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->onlyEE:Z

    iput-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->onlyEE:Z

    goto :goto_ac

    .line 130
    :cond_7e
    sget-object v4, Ljava/security/cert/PKIXRevocationChecker$Option;->NO_FALLBACK:Ljava/security/cert/PKIXRevocationChecker$Option;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    .line 131
    sget-object v4, Ljava/security/cert/PKIXRevocationChecker$Option;->PREFER_CRLS:Ljava/security/cert/PKIXRevocationChecker$Option;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_93

    .line 132
    sget-object v4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_CRLS:Lsun/security/provider/certpath/RevocationChecker$Mode;

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    goto :goto_a4

    .line 134
    :cond_93
    sget-object v4, Lsun/security/provider/certpath/RevocationChecker$Mode;->ONLY_OCSP:Lsun/security/provider/certpath/RevocationChecker$Mode;

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    goto :goto_a4

    .line 136
    :cond_98
    sget-object v4, Ljava/security/cert/PKIXRevocationChecker$Option;->PREFER_CRLS:Ljava/security/cert/PKIXRevocationChecker$Option;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    .line 137
    sget-object v4, Lsun/security/provider/certpath/RevocationChecker$Mode;->PREFER_CRLS:Lsun/security/provider/certpath/RevocationChecker$Mode;

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->mode:Lsun/security/provider/certpath/RevocationChecker$Mode;

    .line 139
    :cond_a4
    :goto_a4
    sget-object v4, Ljava/security/cert/PKIXRevocationChecker$Option;->ONLY_END_ENTITY:Ljava/security/cert/PKIXRevocationChecker$Option;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->onlyEE:Z

    .line 141
    :goto_ac
    iget-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->legacy:Z

    if-eqz v4, :cond_b5

    .line 142
    iget-boolean v4, v0, Lsun/security/provider/certpath/RevocationChecker$RevocationProperties;->crlDPEnabled:Z

    iput-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->crlDP:Z

    goto :goto_b8

    .line 144
    :cond_b5
    const/4 v4, 0x1

    iput-boolean v4, p0, Lsun/security/provider/certpath/RevocationChecker;->crlDP:Z

    .line 146
    :goto_b8
    invoke-virtual {p0}, Ljava/security/cert/PKIXRevocationChecker;->getOcspResponses()Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->ocspResponses:Ljava/util/Map;

    .line 147
    invoke-virtual {p0}, Ljava/security/cert/PKIXRevocationChecker;->getOcspExtensions()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->ocspExtensions:Ljava/util/List;

    .line 149
    iput-object p1, p0, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    .line 150
    iput-object p2, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    .line 151
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {p2}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certStores()Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;

    .line 153
    :try_start_d3
    iget-object v4, p0, Lsun/security/provider/certpath/RevocationChecker;->certStores:Ljava/util/List;

    const-string v5, "Collection"

    new-instance v6, Ljava/security/cert/CollectionCertStoreParameters;

    .line 154
    invoke-virtual {p2}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certificates()Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/security/cert/CollectionCertStoreParameters;-><init>(Ljava/util/Collection;)V

    .line 153
    invoke-static {v5, v6}, Ljava/security/cert/CertStore;->getInstance(Ljava/lang/String;Ljava/security/cert/CertStoreParameters;)Ljava/security/cert/CertStore;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_e7
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_d3 .. :try_end_e7} :catch_e8
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_d3 .. :try_end_e7} :catch_e8

    .line 163
    goto :goto_103

    .line 155
    :catch_e8
    move-exception v4

    .line 159
    .local v4, "e":Ljava/security/GeneralSecurityException;
    sget-object v5, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    if-eqz v5, :cond_103

    .line 160
    sget-object v5, Lsun/security/provider/certpath/RevocationChecker;->debug:Lsun/security/util/Debug;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RevocationChecker: error creating Collection CertStore: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lsun/security/util/Debug;->println(Ljava/lang/String;)V

    .line 164
    .end local v4    # "e":Ljava/security/GeneralSecurityException;
    :cond_103
    :goto_103
    return-void

    :pswitch_data_104
    .packed-switch 0x1
        :pswitch_60
        :pswitch_60
        :pswitch_60
        :pswitch_60
    .end packed-switch
.end method

.method public whitelist test-api init(Z)V
    .registers 4
    .param p1, "forward"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertPathValidatorException;
        }
    .end annotation

    .line 300
    if-nez p1, :cond_4b

    .line 304
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    if-eqz v0, :cond_21

    .line 305
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    invoke-virtual {v0}, Ljava/security/cert/TrustAnchor;->getTrustedCert()Ljava/security/cert/X509Certificate;

    move-result-object v0

    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    .line 306
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->issuerCert:Ljava/security/cert/X509Certificate;

    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    goto :goto_1f

    .line 307
    :cond_19
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->anchor:Ljava/security/cert/TrustAnchor;

    invoke-virtual {v0}, Ljava/security/cert/TrustAnchor;->getCAPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    :goto_1f
    iput-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->prevPubKey:Ljava/security/PublicKey;

    .line 309
    :cond_21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/security/provider/certpath/RevocationChecker;->crlSignFlag:Z

    .line 310
    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    if-eqz v1, :cond_42

    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v1}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certPath()Ljava/security/cert/CertPath;

    move-result-object v1

    if-eqz v1, :cond_42

    .line 311
    iget-object v1, p0, Lsun/security/provider/certpath/RevocationChecker;->params:Lsun/security/provider/certpath/PKIX$ValidatorParams;

    invoke-virtual {v1}, Lsun/security/provider/certpath/PKIX$ValidatorParams;->certPath()Ljava/security/cert/CertPath;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/cert/CertPath;->getCertificates()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    iput v1, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    goto :goto_45

    .line 313
    :cond_42
    const/4 v0, -0x1

    iput v0, p0, Lsun/security/provider/certpath/RevocationChecker;->certIndex:I

    .line 315
    :goto_45
    iget-object v0, p0, Lsun/security/provider/certpath/RevocationChecker;->softFailExceptions:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 316
    return-void

    .line 301
    :cond_4b
    new-instance v0, Ljava/security/cert/CertPathValidatorException;

    const-string v1, "forward checking not supported"

    invoke-direct {v0, v1}, Ljava/security/cert/CertPathValidatorException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api isForwardCheckingSupported()Z
    .registers 2

    .line 320
    const/4 v0, 0x0

    return v0
.end method
