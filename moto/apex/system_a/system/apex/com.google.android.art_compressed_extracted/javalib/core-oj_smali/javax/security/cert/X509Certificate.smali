.class public abstract Ljavax/security/cert/X509Certificate;
.super Ljavax/security/cert/Certificate;
.source "X509Certificate.java"


# static fields
.field private static final greylist-max-o DEFAULT_X509_CERT_CLASS:Ljava/lang/String;

.field private static greylist-max-o X509Provider:Ljava/lang/String; = null

.field private static final greylist-max-o X509_PROVIDER:Ljava/lang/String; = "cert.provider.x509v1"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 145
    const-class v0, Lcom/sun/security/cert/internal/x509/X509V1CertImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljavax/security/cert/X509Certificate;->DEFAULT_X509_CERT_CLASS:Ljava/lang/String;

    .line 148
    new-instance v0, Ljavax/security/cert/X509Certificate$1;

    invoke-direct {v0}, Ljavax/security/cert/X509Certificate$1;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Ljavax/security/cert/X509Certificate;->X509Provider:Ljava/lang/String;

    .line 155
    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljavax/security/cert/Certificate;-><init>()V

    return-void
.end method

.method private static final greylist-max-o getInst(Ljava/lang/Object;)Ljavax/security/cert/X509Certificate;
    .registers 7
    .param p0, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/cert/CertificateException;
        }
    .end annotation

    .line 216
    sget-object v0, Ljavax/security/cert/X509Certificate;->X509Provider:Ljava/lang/String;

    .line 217
    .local v0, "className":Ljava/lang/String;
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    .line 222
    :cond_a
    sget-object v0, Ljavax/security/cert/X509Certificate;->DEFAULT_X509_CERT_CLASS:Ljava/lang/String;

    .line 225
    :cond_c
    const/4 v1, 0x0

    .line 226
    .local v1, "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :try_start_d
    instance-of v2, p0, Ljava/io/InputStream;

    if-eqz v2, :cond_24

    .line 227
    const-class v2, Ljava/io/InputStream;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .end local v1    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v2, "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    goto :goto_30

    .line 250
    .end local v2    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :catch_18
    move-exception v1

    goto :goto_4c

    .line 247
    :catch_1a
    move-exception v1

    goto :goto_68

    .line 245
    :catch_1c
    move-exception v1

    goto :goto_84

    .line 243
    :catch_1e
    move-exception v1

    goto/16 :goto_9c

    .line 241
    :catch_21
    move-exception v1

    goto/16 :goto_b4

    .line 228
    .restart local v1    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_24
    instance-of v2, p0, [B

    if-eqz v2, :cond_44

    .line 229
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 232
    .end local v1    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v2    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :goto_30
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 235
    .local v1, "certClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 238
    .local v3, "cons":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 239
    .local v4, "obj":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljavax/security/cert/X509Certificate;

    return-object v5

    .line 231
    .end local v2    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v3    # "cons":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v4    # "obj":Ljava/lang/Object;
    .local v1, "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_44
    new-instance v2, Ljavax/security/cert/CertificateException;

    const-string v3, "Unsupported argument type"

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "className":Ljava/lang/String;
    .end local p0    # "value":Ljava/lang/Object;
    throw v2
    :try_end_4c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_d .. :try_end_4c} :catch_21
    .catch Ljava/lang/IllegalAccessException; {:try_start_d .. :try_end_4c} :catch_1e
    .catch Ljava/lang/InstantiationException; {:try_start_d .. :try_end_4c} :catch_1c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_d .. :try_end_4c} :catch_1a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_d .. :try_end_4c} :catch_18

    .line 250
    .end local v1    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v0    # "className":Ljava/lang/String;
    .restart local p0    # "value":Ljava/lang/Object;
    :goto_4c
    nop

    .line 251
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    new-instance v2, Ljavax/security/cert/CertificateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not find class method: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 247
    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    :goto_68
    nop

    .line 248
    .local v1, "e":Ljava/lang/reflect/InvocationTargetException;
    new-instance v2, Ljavax/security/cert/CertificateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InvocationTargetException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 245
    .end local v1    # "e":Ljava/lang/reflect/InvocationTargetException;
    :goto_84
    nop

    .line 246
    .local v1, "e":Ljava/lang/InstantiationException;
    new-instance v2, Ljavax/security/cert/CertificateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Problems instantiating: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 243
    .end local v1    # "e":Ljava/lang/InstantiationException;
    :goto_9c
    nop

    .line 244
    .local v1, "e":Ljava/lang/IllegalAccessException;
    new-instance v2, Ljavax/security/cert/CertificateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not access class: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 241
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_b4
    nop

    .line 242
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    new-instance v2, Ljavax/security/cert/CertificateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not find class: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static final whitelist test-api getInstance(Ljava/io/InputStream;)Ljavax/security/cert/X509Certificate;
    .registers 2
    .param p0, "inStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/cert/CertificateException;
        }
    .end annotation

    .line 181
    invoke-static {p0}, Ljavax/security/cert/X509Certificate;->getInst(Ljava/lang/Object;)Ljavax/security/cert/X509Certificate;

    move-result-object v0

    return-object v0
.end method

.method public static final whitelist test-api getInstance([B)Ljavax/security/cert/X509Certificate;
    .registers 2
    .param p0, "certData"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/cert/CertificateException;
        }
    .end annotation

    .line 206
    invoke-static {p0}, Ljavax/security/cert/X509Certificate;->getInst(Ljava/lang/Object;)Ljavax/security/cert/X509Certificate;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract whitelist test-api checkValidity()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/cert/CertificateExpiredException;,
            Ljavax/security/cert/CertificateNotYetValidException;
        }
    .end annotation
.end method

.method public abstract whitelist test-api checkValidity(Ljava/util/Date;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/cert/CertificateExpiredException;,
            Ljavax/security/cert/CertificateNotYetValidException;
        }
    .end annotation
.end method

.method public abstract whitelist test-api getIssuerDN()Ljava/security/Principal;
.end method

.method public abstract whitelist test-api getNotAfter()Ljava/util/Date;
.end method

.method public abstract whitelist test-api getNotBefore()Ljava/util/Date;
.end method

.method public abstract whitelist test-api getSerialNumber()Ljava/math/BigInteger;
.end method

.method public abstract whitelist test-api getSigAlgName()Ljava/lang/String;
.end method

.method public abstract whitelist test-api getSigAlgOID()Ljava/lang/String;
.end method

.method public abstract whitelist test-api getSigAlgParams()[B
.end method

.method public abstract whitelist test-api getSubjectDN()Ljava/security/Principal;
.end method

.method public abstract whitelist test-api getVersion()I
.end method
