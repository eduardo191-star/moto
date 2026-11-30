.class Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;
.super Ljava/lang/Object;
.source "OsuServerConnection.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# instance fields
.field private mDelegate:Ljavax/net/ssl/X509TrustManager;

.field private mServerCerts:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljavax/net/ssl/X509TrustManager;)V
    .registers 3

    .line 607
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 608
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->mDelegate:Ljavax/net/ssl/X509TrustManager;

    return-void
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 3

    .line 614
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 615
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "checkClientTrusted "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointOsuServerConnection"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 12

    .line 622
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z

    move-result v0

    const-string v1, "PasspointOsuServerConnection"

    if-eqz v0, :cond_1b

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "checkServerTrusted "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    const/4 v0, 0x1

    .line 628
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->mDelegate:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {v2, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    .line 629
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->mServerCerts:Ljava/util/List;
    :try_end_27
    .catch Ljava/security/cert/CertificateException; {:try_start_1c .. :try_end_27} :catch_29

    goto/16 :goto_a1

    :catch_29
    move-exception p2

    .line 632
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Certificate validation failure: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    array-length p2, p1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_3f
    if-ge v3, p2, :cond_a0

    aget-object v5, p1, v3

    .line 636
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Cert "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " details: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Not before: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", not after: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 637
    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " issuer: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getIssuerDN()Ljava/security/Principal;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    add-int/2addr v4, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :cond_a0
    move v0, v2

    .line 643
    :goto_a1
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmOsuServerCallbacks(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    move-result-object p1

    if-eqz p1, :cond_bc

    .line 644
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmOsuServerCallbacks(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmOsuServerCallbacks(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p0

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onServerValidationStatus(IZ)V

    :cond_bc
    return-void
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .registers 2

    .line 651
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 652
    const-string p0, "PasspointOsuServerConnection"

    const-string v0, "getAcceptedIssuers "

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProviderCert()Ljava/security/cert/X509Certificate;
    .registers 10

    .line 663
    const-string v0, "PasspointOsuServerConnection"

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->mServerCerts:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_9c

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_f

    goto/16 :goto_9c

    .line 667
    :cond_f
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmUrl(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 669
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->mServerCerts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1f
    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/security/cert/X509Certificate;

    .line 670
    invoke-virtual {v4}, Ljava/security/cert/X509Certificate;->getSubjectAlternativeNames()Ljava/util/Collection;

    move-result-object v5

    if-nez v5, :cond_32

    goto :goto_1f

    .line 674
    :cond_32
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_36
    :goto_36
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-nez v6, :cond_45

    goto :goto_36

    .line 678
    :cond_45
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-lt v7, v8, :cond_36

    const/4 v7, 0x0

    .line 679
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Ljava/lang/Integer;

    if-ne v7, v8, :cond_36

    const/4 v7, 0x1

    .line 680
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_66
    .catch Ljava/security/cert/CertificateParsingException; {:try_start_19 .. :try_end_66} :catch_7a

    if-eqz v6, :cond_36

    .line 682
    :try_start_68
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z

    move-result v2

    if-eqz v2, :cond_78

    .line 683
    const-string v2, "OsuCert found"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_75
    .catch Ljava/security/cert/CertificateParsingException; {:try_start_68 .. :try_end_75} :catch_76

    goto :goto_78

    :catch_76
    move-exception v2

    goto :goto_7f

    :cond_78
    :goto_78
    move-object v2, v4

    goto :goto_1f

    :catch_7a
    move-exception v3

    move-object v4, v2

    move-object v2, v3

    goto :goto_7f

    :cond_7e
    return-object v2

    .line 690
    :goto_7f
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Unable to match certificate to "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->this$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z

    move-result p0

    if-eqz p0, :cond_9b

    .line 692
    invoke-virtual {v2}, Ljava/security/cert/CertificateParsingException;->printStackTrace()V

    :cond_9b
    return-object v4

    :cond_9c
    :goto_9c
    return-object v2
.end method
