.class public Lcom/android/server/wifi/InsecureEapNetworkHandler;
.super Ljava/lang/Object;
.source "InsecureEapNetworkHandler.java"


# static fields
.field static final ACTION_CERT_NOTIF_ACCEPT:Ljava/lang/String; = "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_ACCEPT"

.field static final ACTION_CERT_NOTIF_REJECT:Ljava/lang/String; = "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_REJECT"

.field static final ACTION_CERT_NOTIF_TAP:Ljava/lang/String; = "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_TAP"

.field static final EXTRA_PENDING_CERT_SSID:Ljava/lang/String; = "com.android.server.wifi.ClientModeImpl.EXTRA_PENDING_CERT_SSID"


# instance fields
.field private final mCaCertHelpLink:Ljava/lang/String;

.field private final mCallbacks:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

.field mCertNotificationReceiver:Landroid/content/BroadcastReceiver;

.field private mConnectingConfig:Landroid/net/wifi/WifiConfiguration;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

.field private final mFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mInterfaceName:Ljava/lang/String;

.field private mIsCertNotificationReceiverRegistered:Z

.field private final mIsInsecureEnterpriseConfigurationAllowed:Z

.field private final mIsTrustOnFirstUseSupported:Z

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private final mOnNetworkUpdateListener:Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;

.field private mPendingRootCaCert:Ljava/security/cert/X509Certificate;

.field private mPendingRootCaCertDepth:I

.field private mPendingServerCert:Ljava/security/cert/X509Certificate;

.field private mPendingServerCertIssuerInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

.field private mPendingServerCertSubjectInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

.field private mServerCertChain:Ljava/util/LinkedList;

.field private mServerCertHash:Ljava/lang/String;

.field private mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

.field private mUseTrustStore:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTofuAlertDialog(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$maskForUserApprovalForCaCertificate(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->askForUserApprovalForCaCertificate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissDialogAndNotification(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiDialogManager;ZZLcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 14

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mConnectingConfig:Landroid/net/wifi/WifiConfiguration;

    .line 107
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    const/4 v1, -0x1

    .line 109
    iput v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCertDepth:I

    .line 110
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    .line 112
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    .line 115
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertSubjectInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    .line 117
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertIssuerInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    .line 124
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    .line 126
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    const/4 v1, 0x0

    .line 127
    iput-boolean v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsCertNotificationReceiverRegistered:Z

    .line 128
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertHash:Ljava/lang/String;

    .line 131
    new-instance v1, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    iput-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCertNotificationReceiver:Landroid/content/BroadcastReceiver;

    .line 160
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 161
    iput-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 162
    iput-object p3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 163
    iput-object p4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 164
    iput-object p5, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 165
    iput-object p6, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 166
    iput-boolean p7, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    .line 167
    iput-boolean p8, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    .line 168
    iput-object p9, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCallbacks:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    .line 169
    iput-object p10, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mInterfaceName:Ljava/lang/String;

    .line 170
    iput-object p11, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mHandler:Landroid/os/Handler;

    .line 171
    new-instance p3, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;

    invoke-direct {p3, p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;Lcom/android/server/wifi/InsecureEapNetworkHandler-IA;)V

    iput-object p3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mOnNetworkUpdateListener:Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;

    .line 172
    invoke-virtual {p2, p3}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    const p2, 0x7f080005

    .line 174
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCaCertHelpLink:Ljava/lang/String;

    return-void
.end method

.method private askForUserApprovalForCaCertificate()V
    .registers 13

    .line 721
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_ce

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_ce

    .line 722
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 723
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_24

    .line 724
    :cond_1c
    const-string p0, "InsecureEapNetworkHandler"

    const-string v0, "Cannot launch a dialog for TOFU without a valid pending CA certificate."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 729
    :cond_24
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 731
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 732
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->showUpdatedTofuDialog()V

    return-void

    .line 736
    :cond_31
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    .line 738
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_42

    const v0, 0x7f080030

    .line 737
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_40
    move-object v2, v0

    goto :goto_4a

    :cond_42
    const v0, 0x7f08002f

    .line 738
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    .line 739
    :goto_4a
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    .line 741
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_5b

    const v0, 0x7f080023

    .line 740
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_59
    move-object v7, v0

    goto :goto_63

    :cond_5b
    const v0, 0x7f08002c

    .line 741
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    .line 742
    :goto_63
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    .line 744
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_74

    const v0, 0x7f080022

    .line 743
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_72
    move-object v8, v0

    goto :goto_7c

    :cond_74
    const v0, 0x7f08002b

    .line 744
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_72

    .line 745
    :goto_7c
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v3, 0x7f08002d

    invoke-virtual {v0, v3, v1}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 747
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f08002e

    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 749
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 750
    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCaCertHelpLink:Ljava/lang/String;

    .line 751
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v5, v0, 0x1

    .line 752
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    .line 753
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    new-instance v10, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;

    invoke-direct {v10, p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    new-instance v11, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mHandler:Landroid/os/Handler;

    invoke-direct {v11, v0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    const/4 v9, 0x0

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialogWithUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 764
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    :cond_ce
    :goto_ce
    return-void
.end method

.method private clearInternalData()V
    .registers 2

    const/4 v0, -0x1

    .line 971
    iput v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCertDepth:I

    const/4 v0, 0x0

    .line 972
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    .line 973
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    .line 974
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertSubjectInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    .line 975
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertIssuerInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    .line 976
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    .line 977
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertHash:Ljava/lang/String;

    const/4 v0, 0x0

    .line 978
    iput-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mUseTrustStore:Z

    return-void
.end method

.method private clearNativeData()V
    .registers 3

    .line 983
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_b

    .line 984
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    .line 987
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->removeAllNetworks(Ljava/lang/String;)Z

    return-void
.end method

.method private configureServerValidationMethod()Z
    .registers 9

    .line 539
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const-string v1, "InsecureEapNetworkHandler"

    const/4 v2, 0x0

    if-nez v0, :cond_11

    .line 540
    const-string p0, "No certificate chain provided by the server."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_11
    const/4 v0, 0x1

    .line 543
    invoke-direct {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useCertificatePinning(Z)Z

    move-result v3

    if-eqz v3, :cond_19

    return v0

    .line 549
    :cond_19
    :try_start_19
    const-string v3, "X.509"

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {v3, v4}, Ljava/security/cert/CertificateFactory;->generateCertPath(Ljava/util/List;)Ljava/security/cert/CertPath;

    move-result-object v3
    :try_end_25
    .catch Ljava/security/cert/CertificateException; {:try_start_19 .. :try_end_25} :catch_9e
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_25} :catch_8b

    .line 559
    :try_start_25
    const-string v4, "PKIX"

    invoke-static {v4}, Ljava/security/cert/CertPathValidator;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertPathValidator;

    move-result-object v4
    :try_end_2b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_25 .. :try_end_2b} :catch_85

    .line 565
    :try_start_2b
    new-instance v5, Ljava/security/cert/TrustAnchor;

    iget-object v6, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Ljava/security/cert/TrustAnchor;-><init>(Ljava/security/cert/X509Certificate;[B)V

    invoke-static {v5}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v5

    .line 566
    new-instance v6, Ljava/security/cert/PKIXParameters;

    invoke-direct {v6, v5}, Ljava/security/cert/PKIXParameters;-><init>(Ljava/util/Set;)V

    .line 567
    invoke-virtual {v6, v2}, Ljava/security/cert/PKIXParameters;->setRevocationEnabled(Z)V

    .line 568
    invoke-virtual {v4, v3, v6}, Ljava/security/cert/CertPathValidator;->validate(Ljava/security/cert/CertPath;Ljava/security/cert/CertPathParameters;)Ljava/security/cert/CertPathValidatorResult;
    :try_end_42
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2b .. :try_end_42} :catch_7f
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_2b .. :try_end_42} :catch_6c

    .line 578
    iput-object v7, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertHash:Ljava/lang/String;

    .line 582
    iput-boolean v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mUseTrustStore:Z

    .line 583
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 584
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->isCertInTrustStore(Ljava/security/cert/X509Certificate;)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 585
    iput-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mUseTrustStore:Z

    .line 589
    :cond_59
    iget-boolean p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mUseTrustStore:Z

    if-eqz p0, :cond_60

    const-string p0, "trust store"

    goto :goto_62

    :cond_60
    const-string p0, "Root CA"

    :goto_62
    const-string v2, "Server certificate chain validation succeeded, use "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 588
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :catch_6c
    move-exception p0

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Server certificate chain validation failed: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 570
    :catch_7f
    const-string p0, "Invalid algorithm exception."

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 561
    :catch_85
    const-string p0, "PKIX algorithm not supported."

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :catch_8b
    move-exception p0

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Fail: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 551
    :catch_9e
    const-string p0, "Certificate chain is invalid."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method private createCertificateErrorNotification(ZLjava/lang/String;)V
    .registers 13

    .line 425
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v1, 0x7f0800bb

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 426
    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v0, 0x7f0800b9

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 427
    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v0, 0x7f0800ba

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 430
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_94

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2c

    goto :goto_94

    :cond_2c
    if-eqz p1, :cond_48

    .line 433
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    new-instance v8, Lcom/android/server/wifi/InsecureEapNetworkHandler$2;

    invoke-direct {v8, p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$2;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    new-instance v9, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mHandler:Landroid/os/Handler;

    invoke-direct {v9, p1}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 461
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void

    .line 463
    :cond_48
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const-string v0, "NETWORK_ALERTS"

    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 466
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f030001

    invoke-static {p2, v0}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object p2

    .line 465
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 469
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 470
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance p2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {p2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 471
    invoke-virtual {p2, v4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 472
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x106001c

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 474
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 p2, 0x43

    .line 475
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 474
    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_94
    :goto_94
    return-void
.end method

.method static createTofuDialogCertInfoList(Landroid/content/Context;Ljava/security/cert/X509Certificate;)Ljava/util/List;
    .registers 10

    .line 780
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;

    move-result-object v0

    .line 782
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;

    move-result-object v1

    .line 784
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_30

    .line 788
    new-instance v3, Landroid/util/Pair;

    const v4, 0x7f0800ad

    .line 789
    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 788
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_30
    if-eqz v1, :cond_43

    .line 793
    new-instance v3, Landroid/util/Pair;

    const v4, 0x7f0800a7

    .line 794
    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 793
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 799
    :cond_43
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v3

    .line 800
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v4

    if-eqz v3, :cond_79

    if-eqz v4, :cond_79

    .line 802
    new-instance v5, Landroid/util/Pair;

    const v6, 0x7f0800b3

    .line 804
    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 808
    invoke-static {p0}, Landroid/text/format/DateFormat;->getMediumDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 809
    invoke-static {p0}, Landroid/text/format/DateFormat;->getMediumDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x7f0800a6

    .line 806
    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v6, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 802
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 815
    :cond_79
    const-string v3, "SHA256"

    invoke-static {p1, v3}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->getDigest(Ljava/security/cert/X509Certificate;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 816
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_94

    .line 817
    new-instance v4, Landroid/util/Pair;

    const v5, 0x7f0800af

    .line 818
    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 817
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 821
    :cond_94
    const-string v3, "SHA1"

    invoke-static {p1, v3}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->getDigest(Ljava/security/cert/X509Certificate;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 822
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_af

    .line 823
    new-instance v4, Landroid/util/Pair;

    const v5, 0x7f0800ae

    .line 824
    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 823
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_af
    if-eqz v0, :cond_c4

    .line 830
    new-instance v3, Landroid/util/Pair;

    const v4, 0x7f0800b2

    .line 831
    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 832
    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->getAttributesOnDifferentLines(Lcom/android/server/wifi/util/CertificateSubjectInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 830
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c4
    if-eqz v1, :cond_d9

    .line 835
    new-instance v0, Landroid/util/Pair;

    const v3, 0x7f0800a8

    .line 836
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 837
    invoke-static {v1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->getAttributesOnDifferentLines(Lcom/android/server/wifi/util/CertificateSubjectInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 835
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 841
    :cond_d9
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v0

    if-eqz v0, :cond_f8

    .line 842
    new-instance v0, Landroid/util/Pair;

    const v1, 0x7f0800ac

    .line 843
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 844
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v3

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 842
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 848
    :cond_f8
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    if-eqz v0, :cond_14d

    .line 850
    new-instance v1, Landroid/util/Pair;

    const v3, 0x7f0800aa

    .line 851
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 852
    invoke-interface {v0}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 850
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 853
    new-instance v1, Landroid/util/Pair;

    const v3, 0x7f0800ab

    .line 854
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 857
    invoke-interface {v0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v4

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x7f0800a5

    .line 855
    invoke-virtual {p0, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 853
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 858
    new-instance v1, Landroid/util/Pair;

    const v3, 0x7f0800a9

    .line 859
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 860
    invoke-interface {v0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->fingerprint([B)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 858
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 864
    :cond_14d
    new-instance v0, Landroid/util/Pair;

    const v1, 0x7f0800b1

    .line 865
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 866
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSigAlgName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 864
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 867
    new-instance v0, Landroid/util/Pair;

    const v1, 0x7f0800b0

    .line 868
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 869
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSignature()[B

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->fingerprint([B)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 867
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 872
    new-instance v0, Landroid/util/Pair;

    const v1, 0x7f0800b4

    .line 873
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 874
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getVersion()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 872
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method private dismissDialogAndNotification()V
    .registers 3

    .line 963
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x43

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    .line 964
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    if-eqz v0, :cond_11

    .line 965
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    const/4 v0, 0x0

    .line 966
    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    :cond_11
    return-void
.end method

.method private static fingerprint([B)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    .line 1035
    const-string p0, ""

    return-object p0

    .line 1037
    :cond_5
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, ":"

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 1038
    array-length v1, p0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1c

    aget-byte v3, p0, v2

    .line 1039
    invoke-static {v3}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString(B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 1041
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private genCaCertNotifIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    .line 899
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 900
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.android.server.wifi.ClientModeImpl.EXTRA_PENDING_CERT_SSID"

    .line 901
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 902
    iget-object p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v0, 0x0

    const/high16 v1, 0xc000000

    invoke-virtual {p2, p0, v0, p1, v1}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static getAttributesOnDifferentLines(Lcom/android/server/wifi/util/CertificateSubjectInfo;)Ljava/lang/String;
    .registers 5

    .line 768
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 769
    iget-object p0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->rawData:Ljava/lang/String;

    const-string v1, "(?<!\\\\),"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 770
    array-length v1, p0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_1b

    aget-object v3, p0, v2

    .line 771
    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 773
    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getDigest(Ljava/security/cert/X509Certificate;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1018
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 1022
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object p0

    .line 1023
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 1024
    invoke-virtual {p1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 1025
    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->fingerprint([B)Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_5 .. :try_end_15} :catch_16
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    return-object v0
.end method

.method private handleError(Ljava/lang/String;)V
    .registers 5

    .line 669
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_c

    .line 670
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v2, 0x7

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 674
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 675
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearInternalData()V

    .line 676
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearNativeData()V

    .line 678
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCallbacks:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    if-eqz p0, :cond_1c

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;->onError(Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

.method private isCertInTrustStore(Ljava/security/cert/X509Certificate;)Z
    .registers 6

    .line 1094
    :try_start_0
    const-string p0, "AndroidCAStore"

    invoke-static {p0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object p0

    const/4 v0, 0x0

    .line 1095
    invoke-virtual {p0, v0}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 1097
    invoke-virtual {p0}, Ljava/security/KeyStore;->aliases()Ljava/util/Enumeration;

    move-result-object v0

    .line 1098
    :cond_e
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 1099
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1100
    invoke-virtual {p0, v1}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 1101
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v2

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/security/Principal;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 1103
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/security/cert/X509Certificate;->verify(Ljava/security/PublicKey;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_35} :catch_37

    const/4 p0, 0x1

    return p0

    :catch_37
    move-exception p0

    .line 1109
    const-string p1, "InsecureEapNetworkHandler"

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_41
    const/4 p0, 0x0

    return p0
.end method

.method private isConnectionValid(Ljava/lang/String;)Z
    .registers 5

    .line 1003
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-nez v0, :cond_c

    goto :goto_36

    .line 1008
    :cond_c
    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1009
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Target SSID "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is different from TOFU returned SSID"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InsecureEapNetworkHandler"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_34
    const/4 p0, 0x1

    return p0

    :cond_36
    :goto_36
    const/4 p1, 0x0

    .line 1004
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    return v1
.end method

.method private notifyUserForCaCertificate()V
    .registers 8

    .line 907
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-nez v0, :cond_5

    goto :goto_14

    .line 908
    :cond_5
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 909
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_10

    goto :goto_14

    .line 910
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_15

    :goto_14
    return-void

    .line 912
    :cond_15
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 915
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 916
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const-string v1, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_TAP"

    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->genCaCertNotifIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    goto :goto_4b

    .line 918
    :cond_29
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCaCertHelpLink:Ljava/lang/String;

    .line 919
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 920
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 921
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 925
    :goto_4b
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v1

    .line 927
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v1, :cond_5b

    const v1, 0x7f080037

    .line 926
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_62

    :cond_5b
    const v1, 0x7f080036

    .line 927
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 928
    :goto_62
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v2

    .line 931
    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v2, :cond_7a

    .line 929
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v4, 0x7f080032

    invoke-virtual {v3, v4, v2}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_89

    .line 931
    :cond_7a
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v4, 0x7f080035

    invoke-virtual {v3, v4, v2}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 933
    :goto_89
    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const-string v5, "NETWORK_ALERTS"

    invoke-virtual {v3, v4, v5}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 935
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f030001

    invoke-static {v4, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 937
    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 938
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 939
    invoke-virtual {v3, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 940
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 941
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    .line 942
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x106001c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 946
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v1

    if-nez v1, :cond_119

    .line 947
    new-instance v1, Landroid/app/Notification$Action$Builder;

    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f08002c

    .line 949
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 950
    const-string v4, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_ACCEPT"

    invoke-direct {p0, v4, v3}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->genCaCertNotifIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 951
    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 952
    new-instance v2, Landroid/app/Notification$Action$Builder;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v5, 0x7f08002b

    .line 954
    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 955
    const-string v6, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_REJECT"

    invoke-direct {p0, v6, v5}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->genCaCertNotifIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-direct {v2, v4, v3, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 956
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 957
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 959
    :cond_119
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x43

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method private putNetworkOnHold()V
    .registers 4

    .line 484
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 489
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->disconnect(Ljava/lang/String;)Z

    .line 490
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearNativeData()V

    return-void
.end method

.method private registerCertificateNotificationReceiver()V
    .registers 6

    .line 599
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->unregisterCertificateNotificationReceiver()V

    .line 601
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 602
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 603
    const-string v1, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_TAP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    goto :goto_1e

    .line 605
    :cond_14
    const-string v1, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_ACCEPT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 606
    const-string v1, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_REJECT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 608
    :goto_1e
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCertNotificationReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 609
    iput-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsCertNotificationReceiverRegistered:Z

    return-void
.end method

.method private showUpdatedTofuDialog()V
    .registers 5

    .line 880
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_c

    .line 881
    const-string p0, "InsecureEapNetworkHandler"

    const-string v0, "Tried to show tofu dialog but mPendingServerCert is null!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 884
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f0800b8

    .line 885
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f0800b5

    .line 886
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    .line 887
    invoke-static {v1, v2}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->createTofuDialogCertInfoList(Landroid/content/Context;Ljava/security/cert/X509Certificate;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setListItems(Ljava/util/List;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f0800b7

    .line 889
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 888
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f0800b6

    .line 891
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 890
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    new-instance v2, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    .line 892
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    .line 893
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mTofuAlertDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 894
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void
.end method

.method private unregisterCertificateNotificationReceiver()V
    .registers 3

    .line 613
    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsCertNotificationReceiverRegistered:Z

    if-nez v0, :cond_5

    return-void

    .line 615
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCertNotificationReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 616
    iput-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsCertNotificationReceiverRegistered:Z

    return-void
.end method

.method private useCertificatePinning(Z)Z
    .registers 6

    .line 500
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const-string v1, "InsecureEapNetworkHandler"

    const/4 v2, 0x1

    if-ne v0, v2, :cond_13

    if-eqz p1, :cond_12

    .line 502
    const-string p0, "Only one certificate provided, use server certificate pinning"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    return v2

    .line 506
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    .line 507
    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 508
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getVersion()I

    move-result v0

    const/4 v3, 0x2

    if-lt v0, v3, :cond_46

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    .line 509
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getBasicConstraints()I

    move-result p0

    if-gez p0, :cond_46

    if-eqz p1, :cond_45

    .line 511
    const-string p0, "Root CA with no CA bit set in basic constraints, use server certificate pinning"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_45
    return v2

    :cond_46
    const/4 p0, 0x0

    return p0

    :cond_48
    if-eqz p1, :cond_4f

    .line 518
    const-string p0, "Root CA is not self-signed, use server certificate pinning"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4f
    return v2
.end method

.method private useTrustOnFirstUse()Z
    .registers 2

    .line 594
    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 595
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public addPendingCertificate(IILcom/android/server/wifi/CertificateEventInfo;)Z
    .registers 8

    .line 273
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_9

    .line 274
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_9
    const-string v0, "null"

    :goto_b
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_10

    return v2

    .line 278
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-nez v1, :cond_15

    return v2

    .line 279
    :cond_15
    iget v3, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v3, p1, :cond_1a

    return v2

    :cond_1a
    if-nez p3, :cond_1d

    return v2

    :cond_1d
    if-gez p2, :cond_20

    return v2

    .line 287
    :cond_20
    iget-boolean p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    if-nez p1, :cond_25

    return v2

    .line 292
    :cond_25
    iget-boolean p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    const-string v3, "InsecureEapNetworkHandler"

    if-eqz p1, :cond_39

    iget-object p1, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 293
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p1

    if-nez p1, :cond_39

    .line 294
    const-string p0, "Certificates are not required for this connection"

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_39
    if-nez p2, :cond_3e

    .line 300
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->putNetworkOnHold()V

    .line 303
    :cond_3e
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_90

    .line 304
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 305
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "addPendingCertificate: SSID="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " depth="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " certHash="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCertHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " current config="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\ncertificate content:\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 305
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_90
    if-nez p2, :cond_d6

    .line 312
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez p1, :cond_d6

    .line 313
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    .line 315
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object p1

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object p1

    .line 314
    invoke-static {p1}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertSubjectInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    if-nez p1, :cond_b6

    .line 317
    const-string p0, "Cert has no valid subject."

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 321
    :cond_b6
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object p1

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object p1

    .line 320
    invoke-static {p1}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertIssuerInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    if-nez p1, :cond_d0

    .line 323
    const-string p0, "Cert has no valid issuer."

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 326
    :cond_d0
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCertHash()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertHash:Ljava/lang/String;

    .line 330
    :cond_d6
    iget p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCertDepth:I

    const/4 v0, 0x1

    if-ge p2, p1, :cond_dc

    return v0

    .line 333
    :cond_dc
    iput p2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCertDepth:I

    .line 334
    invoke-virtual {p3}, Lcom/android/server/wifi/CertificateEventInfo;->getCert()Ljava/security/cert/X509Certificate;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    return v0
.end method

.method public cleanup()V
    .registers 2

    .line 256
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 257
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->unregisterCertificateNotificationReceiver()V

    .line 258
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearInternalData()V

    .line 259
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mOnNetworkUpdateListener:Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiConfigManager;->removeOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    return-void
.end method

.method handleAccept(Ljava/lang/String;)V
    .registers 12

    .line 621
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->isConnectionValid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_83

    .line 623
    :cond_8
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1a

    .line 624
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->setUserApproveNoCaCert(IZ)V

    goto :goto_68

    .line 626
    :cond_1a
    iget-object v6, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    if-eqz v6, :cond_84

    iget-object v7, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez v7, :cond_23

    goto :goto_84

    .line 630
    :cond_23
    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v8, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertHash:Ljava/lang/String;

    iget-boolean v9, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mUseTrustStore:Z

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/WifiConfigManager;->updateCaCertificate(ILjava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_56

    .line 635
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Cannot update CA cert to network "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", CA cert = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "InsecureEapNetworkHandler"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    :cond_56
    invoke-direct {p0, v1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useCertificatePinning(Z)Z

    move-result v0

    if-eqz v0, :cond_5e

    const/4 v0, 0x3

    goto :goto_5f

    :cond_5e
    const/4 v0, 0x2

    .line 641
    :goto_5f
    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v4, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/WifiConfigManager;->setTofuPostConnectionState(II)V

    .line 644
    :goto_68
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 645
    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v3, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->setTofuDialogApproved(IZ)V

    .line 646
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 648
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 649
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearInternalData()V

    .line 651
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCallbacks:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    if-eqz p0, :cond_83

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;->onAccept(Ljava/lang/String;I)V

    :cond_83
    :goto_83
    return-void

    .line 627
    :cond_84
    :goto_84
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    return-void
.end method

.method handleReject(Ljava/lang/String;)V
    .registers 7

    .line 656
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->isConnectionValid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_33

    .line 657
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 659
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->setTofuDialogApproved(IZ)V

    .line 660
    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v3, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v4, 0x7

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 662
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 663
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearInternalData()V

    if-nez v0, :cond_2c

    .line 664
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearNativeData()V

    .line 665
    :cond_2c
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCallbacks:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    if-eqz p0, :cond_33

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;->onReject(Ljava/lang/String;Z)V

    :cond_33
    :goto_33
    return-void
.end method

.method public prepareConnection(Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    if-nez p1, :cond_4

    goto/16 :goto_dd

    .line 189
    :cond_4
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mConnectingConfig:Landroid/net/wifi/WifiConfiguration;

    .line 191
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_dd

    .line 192
    :cond_e
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 193
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v1

    if-nez v1, :cond_18

    goto/16 :goto_dd

    .line 194
    :cond_18
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->hasCaCertificate()Z

    move-result v1

    if-eqz v1, :cond_20

    goto/16 :goto_dd

    .line 196
    :cond_20
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "prepareConnection: isTofuSupported="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isInsecureEapNetworkAllowed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isTofuEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isUserApprovedNoCaCert="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isUserApproveNoCaCert()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 196
    const-string v2, "InsecureEapNetworkHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isUserApproveNoCaCert()Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 203
    iget-boolean v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    if-nez v1, :cond_63

    goto/16 :goto_dd

    .line 204
    :cond_63
    iget-boolean v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    if-eqz v1, :cond_6e

    .line 205
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v1

    if-nez v1, :cond_6e

    goto :goto_dd

    .line 210
    :cond_6e
    iget-boolean v1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    if-eqz v1, :cond_c2

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v0

    if-nez v0, :cond_7c

    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    if-nez v0, :cond_c2

    .line 221
    :cond_7c
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8d

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 222
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    if-nez v0, :cond_b1

    .line 223
    :cond_8d
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    .line 224
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setIdentity(Ljava/lang/String;)V

    .line 225
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 230
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v4, "anonymous"

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 232
    :cond_ac
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setPassword(Ljava/lang/String;)V

    .line 234
    :cond_b1
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 236
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {}, Lcom/android/server/wifi/WifiConfigurationUtil;->getSystemTrustStorePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    .line 239
    :cond_c2
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    .line 240
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    .line 241
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->dismissDialogAndNotification()V

    .line 242
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->registerCertificateNotificationReceiver()V

    .line 244
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result p1

    if-eqz p1, :cond_dd

    .line 247
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->clearNativeData()V

    .line 248
    const-string p0, "Remove native cached data and networks for TOFU."

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_dd
    :goto_dd
    return-void
.end method

.method public startUserApprovalIfNecessary(Z)Z
    .registers 7

    .line 360
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mConnectingConfig:Landroid/net/wifi/WifiConfiguration;

    const/4 v1, 0x0

    if-eqz v0, :cond_c8

    iget-object v2, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    if-nez v2, :cond_b

    goto/16 :goto_c8

    .line 361
    :cond_b
    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v0, v3, :cond_12

    return v1

    .line 366
    :cond_12
    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsTrustOnFirstUseSupported:Z

    const/4 v3, 0x1

    const-string v4, "InsecureEapNetworkHandler"

    if-eqz v0, :cond_31

    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    if-nez v0, :cond_31

    iget-object v0, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 367
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v0

    if-nez v0, :cond_31

    .line 368
    const-string v0, "Upgrade insecure connection to TOFU."

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->enableTrustOnFirstUse(Z)V

    .line 372
    :cond_31
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->useTrustOnFirstUse()Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 373
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingRootCaCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_48

    .line 374
    const-string p1, "No valid CA cert for TLS-based connection."

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    return v1

    .line 378
    :cond_48
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCert:Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_59

    .line 379
    const-string p1, "No valid Server cert for TLS-based connection."

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    return v1

    .line 384
    :cond_59
    const-string v0, "TOFU certificate chain:"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mServerCertChain:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 386
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_64

    .line 389
    :cond_7c
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertSubjectInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    if-nez v0, :cond_8d

    .line 390
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    .line 391
    const-string p0, "No valid subject info in Server cert for TLS-based connection."

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 395
    :cond_8d
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mPendingServerCertIssuerInfo:Lcom/android/server/wifi/util/CertificateSubjectInfo;

    if-nez v0, :cond_9e

    .line 396
    iget-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    .line 397
    const-string p0, "No valid issuer info in Server cert for TLS-based connection."

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 401
    :cond_9e
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->configureServerValidationMethod()Z

    move-result v0

    if-nez v0, :cond_be

    .line 402
    const-string v0, "Server cert chain is invalid."

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mCurrentTofuConfig:Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 404
    invoke-direct {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleError(Ljava/lang/String;)V

    .line 405
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->createCertificateErrorNotification(ZLjava/lang/String;)V

    return v1

    .line 408
    :cond_b4
    iget-boolean v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler;->mIsInsecureEnterpriseConfigurationAllowed:Z

    if-eqz v0, :cond_be

    .line 409
    const-string p0, "Insecure networks without a Root CA cert are allowed."

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_be
    if-eqz p1, :cond_c4

    .line 414
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->askForUserApprovalForCaCertificate()V

    goto :goto_c7

    .line 416
    :cond_c4
    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->notifyUserForCaCertificate()V

    :goto_c7
    return v3

    :cond_c8
    :goto_c8
    return v1
.end method
