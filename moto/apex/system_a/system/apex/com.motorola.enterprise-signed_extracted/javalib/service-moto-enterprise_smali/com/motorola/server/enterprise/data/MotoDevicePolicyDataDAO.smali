.class public Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
.super Ljava/lang/Object;
.source "MotoDevicePolicyDataDAO.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "MotoDevicePolicyDataDAO"

.field private static final lock:Ljava/util/concurrent/locks/Lock;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field public final mUserData:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$UQNjCx3FPSE75UMGU8mVOpTzbeI(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lambda$writeFirewallByUrlByAppListTag$0(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 3

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1965
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mUserData:Landroid/util/SparseArray;

    .line 358
    iput-object p1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    return-void
.end method

.method private getPolicyFileDirectory(I)Ljava/io/File;
    .registers 2

    if-nez p1, :cond_a

    .line 1951
    new-instance p0, Ljava/io/File;

    const-string p1, "/data/system/"

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_e

    .line 1952
    :cond_a
    invoke-static {p1}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object p0

    :goto_e
    return-object p0
.end method

.method private static synthetic lambda$writeFirewallByUrlByAppListTag$0(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)V
    .registers 6

    .line 1934
    const-string v0, "firewall-by-url-by-app-item"

    const/4 v1, 0x0

    :try_start_3
    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1935
    const-string v2, "firewall-by-url-by-app-package-name"

    invoke-interface {p0, v1, v2, p1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1937
    const-string p1, "firewall-by-url-by-app-url-list"

    .line 1938
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getUrlList()Ljava/lang/String;

    move-result-object v2

    .line 1937
    invoke-interface {p0, v1, p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1939
    const-string p1, "firewall-by-url-by-app-filter-type"

    .line 1940
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getFilterType()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    .line 1939
    invoke-interface {p0, v1, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1941
    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p0

    .line 1943
    new-instance p1, Ljava/io/UncheckedIOException;

    invoke-direct {p1, p0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw p1
.end method

.method private loadSettingsLocked(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V
    .registers 8

    .line 1310
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1c

    .line 1311
    sget-object v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadSettingsLocked() - nfcPolicyState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    :cond_1c
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;

    move-result-object p2

    .line 1314
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->chooseForRead()Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    .line 1317
    :try_start_25
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2a
    .catch Ljava/io/FileNotFoundException; {:try_start_25 .. :try_end_2a} :catch_9e
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_2a} :catch_87
    .catch Ljava/lang/NumberFormatException; {:try_start_25 .. :try_end_2a} :catch_87
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_25 .. :try_end_2a} :catch_87
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_2a} :catch_87
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_25 .. :try_end_2a} :catch_87

    .line 1318
    :try_start_2a
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 1319
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 1321
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    :goto_3b
    const/4 v3, 0x1

    if-eq v2, v3, :cond_9f

    .line 1323
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    if-eq v2, v4, :cond_46

    goto :goto_6b

    .line 1326
    :cond_46
    const-string v2, "policies"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 1327
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->parsePoliciesTagAttributes(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_6b

    :catch_52
    move-exception p0

    move-object v0, v1

    goto :goto_88

    :catch_55
    move-object v0, v1

    goto :goto_9e

    .line 1328
    :cond_57
    const-string v2, "firewall-by-url-by-app-list"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_60

    goto :goto_6b

    .line 1330
    :cond_60
    const-string v2, "firewall-by-url-by-app-item"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_70

    .line 1331
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->parseFirewallByUrlByAppItemTag(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1342
    :goto_6b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_3b

    .line 1333
    :cond_70
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unrecognized tag: found "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_87
    .catch Ljava/io/FileNotFoundException; {:try_start_2a .. :try_end_87} :catch_55
    .catch Ljava/lang/NullPointerException; {:try_start_2a .. :try_end_87} :catch_52
    .catch Ljava/lang/NumberFormatException; {:try_start_2a .. :try_end_87} :catch_52
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2a .. :try_end_87} :catch_52
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_87} :catch_52
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2a .. :try_end_87} :catch_52

    :catch_87
    move-exception p0

    .line 1348
    :goto_88
    sget-object p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed parsing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_9e
    :goto_9e
    move-object v1, v0

    :cond_9f
    if-eqz v1, :cond_a4

    .line 1352
    :try_start_a1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_a4
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_a4} :catch_a4

    :catch_a4
    :cond_a4
    return-void
.end method

.method private makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;
    .registers 5

    .line 1956
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getPolicyFileDirectory(I)Ljava/io/File;

    move-result-object p0

    const-string p1, "moto_device_policies.xml"

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1957
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 1961
    new-instance p1, Lcom/android/internal/util/JournaledFile;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".tmp"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/android/internal/util/JournaledFile;-><init>(Ljava/io/File;Ljava/io/File;)V

    return-object p1
.end method

.method private parseFirewallByUrlByAppItemTag(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 7

    .line 1289
    const-string p0, "firewall-by-url-by-app-package-name"

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1291
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 1292
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;-><init>()V

    .line 1293
    const-string v2, "firewall-by-url-by-app-url-list"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1295
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_21

    .line 1296
    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->setUrlList(Ljava/lang/String;)V

    .line 1298
    :cond_21
    const-string v2, "firewall-by-url-by-app-filter-type"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1300
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1302
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1301
    invoke-virtual {v1, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->setFilterType(I)V

    .line 1304
    :cond_34
    iget-object p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_39
    return-void
.end method

.method private parsePoliciesTagAttributes(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 10

    .line 362
    const-string p0, "nfc-policy"

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 363
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 364
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    .line 367
    :cond_13
    const-string p0, "wifi-restriction-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 369
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 370
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    .line 373
    :cond_25
    const-string p0, "wifi-disallow-unsecure-networks"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 375
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 377
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    .line 380
    :cond_37
    const-string p0, "wifi-restricted-ssids"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 382
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 383
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    .line 386
    :cond_45
    const-string p0, "firewall-by-app-filter-type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 388
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_57

    .line 389
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    .line 392
    :cond_57
    const-string p0, "firewall-by-app-connection-type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 394
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_69

    .line 395
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    .line 398
    :cond_69
    const-string p0, "firewall-by-app-package-list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 400
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_77

    .line 401
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    .line 404
    :cond_77
    const-string p0, "firewall-by-app-caller-type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 406
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8f

    .line 408
    invoke-static {}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    aget-object p0, v1, p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 411
    :cond_8f
    const-string p0, "firewall-by-url-filter-type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 413
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a1

    .line 414
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    .line 417
    :cond_a1
    const-string p0, "firewall-by-url-list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 419
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_af

    .line 420
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    .line 423
    :cond_af
    const-string p0, "firewall-by-url-caller-type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 425
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c7

    .line 427
    invoke-static {}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    aget-object p0, v1, p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 430
    :cond_c7
    const-string p0, "emergency-dialer-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 432
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d9

    .line 433
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    .line 436
    :cond_d9
    const-string p0, "fota-prevention-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 438
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_eb

    .line 439
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    .line 442
    :cond_eb
    const-string p0, "asc-software-update-prevention-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 444
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fd

    .line 446
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    .line 449
    :cond_fd
    const-string p0, "non-battery-optimized-apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 451
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10b

    .line 452
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    .line 455
    :cond_10b
    const-string p0, "ready-for-remote-access-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 457
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11d

    .line 459
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    .line 462
    :cond_11d
    const-string p0, "ready-for-display-connection-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 464
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12f

    .line 466
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    .line 469
    :cond_12f
    const-string p0, "ready-for-screen-timeout"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 471
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_141

    .line 472
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    .line 475
    :cond_141
    const-string p0, "ready-for-webcam-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 477
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_153

    .line 478
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    .line 481
    :cond_153
    const-string p0, "ready-for-share-mobile-data-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 483
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_165

    .line 484
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    .line 487
    :cond_165
    const-string p0, "ready-for-file-transfer-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 489
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_177

    .line 490
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    .line 493
    :cond_177
    const-string p0, "ota-update-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 495
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_189

    .line 496
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    .line 499
    :cond_189
    const-string p0, "auto-update-over-any-data-network"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 501
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_19b

    .line 503
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    .line 506
    :cond_19b
    const-string p0, "remote_control_allow_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 508
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1ad

    .line 509
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    .line 512
    :cond_1ad
    const-string p0, "remote_control_app_packageName"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 514
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1bb

    .line 515
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    .line 518
    :cond_1bb
    const-string p0, "remote_control_certificate"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 520
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c9

    .line 521
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    .line 524
    :cond_1c9
    const-string p0, "sim_1_icc_id"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 525
    const-string v1, "sim_1_pin_original"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 527
    const-string v2, "sim_1_pin_new"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 528
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1fc

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1fc

    .line 529
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1fc

    .line 530
    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-direct {v6, p0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/SimData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    :cond_1fc
    const-string p0, "sim_2_icc_id"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 534
    const-string v1, "sim_2_pin_original"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    const-string v2, "sim_2_pin_new"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 537
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22f

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22f

    .line 538
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22f

    .line 539
    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-direct {v6, p0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/SimData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    :cond_22f
    const-string p0, "device_language"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 544
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23d

    .line 545
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    .line 548
    :cond_23d
    const-string p0, "home_screen_lock_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 550
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_250

    .line 551
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setHomeScreenLockState(Z)V

    .line 554
    :cond_250
    const-string p0, "apps_shortcuts"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 556
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25e

    .line 557
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    .line 560
    :cond_25e
    const-string p0, "delete_launcher_items_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 562
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_26c

    .line 563
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    .line 566
    :cond_26c
    const-string p0, "folder_of_apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 568
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27a

    .line 569
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    .line 572
    :cond_27a
    const-string p0, "enable_slot_policy"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 574
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28c

    .line 575
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    .line 577
    :cond_28c
    const-string p0, "custom_boot_logo_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 579
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_29e

    .line 580
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomBootLogoState:Z

    .line 583
    :cond_29e
    const-string p0, "custom_shutdown_logo_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 585
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b0

    .line 586
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    .line 589
    :cond_2b0
    const-string p0, "bluetooth_profiles"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 591
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2be

    .line 592
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 596
    :cond_2be
    const-string p0, "apn_ids"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 598
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2d0

    .line 599
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->stringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    .line 602
    :cond_2d0
    const-string p0, "apn_hashes"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 604
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2e2

    .line 605
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->stringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    .line 608
    :cond_2e2
    const-string p0, "apn_preferred"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 610
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f4

    .line 611
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->stringToSparseArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    .line 614
    :cond_2f4
    const-string p0, "apn_policy_enforced"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 616
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_306

    .line 617
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    .line 620
    :cond_306
    const-string p0, "bookmark_shortcuts"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 622
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_314

    .line 623
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBookmarkShortcuts:Ljava/lang/String;

    .line 627
    :cond_314
    const-string p0, "double_press_pwr_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 629
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_326

    .line 630
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    .line 633
    :cond_326
    const-string p0, "double_press_pwr_key_package_name"

    .line 634
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 636
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_334

    .line 637
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    .line 640
    :cond_334
    const-string p0, "double_press_pwr_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 642
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_342

    .line 643
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    .line 646
    :cond_342
    const-string p0, "double_press_pwr_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 648
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_354

    .line 649
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrContext:I

    .line 652
    :cond_354
    const-string p0, "long_press_pwr_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 654
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_366

    .line 655
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    .line 658
    :cond_366
    const-string p0, "long_press_pwr_key_package_name"

    .line 659
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 660
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_374

    .line 661
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    .line 664
    :cond_374
    const-string p0, "long_press_pwr_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 666
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_382

    .line 667
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    .line 670
    :cond_382
    const-string p0, "long_press_pwr_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 672
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_394

    .line 673
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrContext:I

    .line 676
    :cond_394
    const-string p0, "long_press_pwr_key_custom_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 678
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3a2

    .line 679
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    .line 682
    :cond_3a2
    const-string p0, "side_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 684
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b4

    .line 685
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    .line 688
    :cond_3b4
    const-string p0, "side_key_package_name"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 690
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c2

    .line 691
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    .line 694
    :cond_3c2
    const-string p0, "side_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 696
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3d0

    .line 697
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    .line 700
    :cond_3d0
    const-string p0, "side_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 702
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e2

    .line 703
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyContext:I

    .line 706
    :cond_3e2
    const-string p0, "single_press_red_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 708
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f4

    .line 709
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    .line 712
    :cond_3f4
    const-string p0, "single_press_red_key_package_name"

    .line 713
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 715
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_402

    .line 716
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    .line 719
    :cond_402
    const-string p0, "single_press_red_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 721
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_410

    .line 722
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    .line 725
    :cond_410
    const-string p0, "single_press_red_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 727
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_422

    .line 728
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyContext:I

    .line 731
    :cond_422
    const-string p0, "long_press_red_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 733
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_434

    .line 734
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    .line 737
    :cond_434
    const-string p0, "long_press_red_key_package_name"

    .line 738
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 739
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_442

    .line 740
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    .line 743
    :cond_442
    const-string p0, "long_press_red_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 745
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_450

    .line 746
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    .line 749
    :cond_450
    const-string p0, "long_press_red_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 751
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_462

    .line 752
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyContext:I

    .line 755
    :cond_462
    const-string p0, "double_press_key_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 757
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_474

    .line 758
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    .line 761
    :cond_474
    const-string p0, "double_press_red_key_package_name"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 763
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_482

    .line 764
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    .line 767
    :cond_482
    const-string p0, "double_press_red_key_action"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 769
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_490

    .line 770
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    .line 773
    :cond_490
    const-string p0, "double_press_red_key_context"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 775
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4a2

    .line 776
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyContext:I

    .line 779
    :cond_4a2
    const-string p0, "red_key_disabled"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 781
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4b4

    .line 782
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    .line 785
    :cond_4b4
    const-string p0, "moto_oem_config_installed"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 787
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4c6

    .line 788
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMotoOemConfigInstalled:Z

    .line 791
    :cond_4c6
    const-string p0, "mobile_data_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 793
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4d8

    .line 794
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 797
    :cond_4d8
    const-string p0, "wifi_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 798
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4ea

    .line 799
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    .line 802
    :cond_4ea
    const-string p0, "battery_saver_policy_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 803
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4fc

    .line 804
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    .line 807
    :cond_4fc
    const-string p0, "device_admin"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 808
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50a

    .line 809
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    .line 812
    :cond_50a
    const-string p0, "display_over_the_other_apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 813
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_518

    .line 814
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    .line 817
    :cond_518
    const-string p0, "modify_system_settings_apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 819
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_526

    .line 820
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    .line 823
    :cond_526
    const-string p0, "usage_access_permission_apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 825
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_534

    .line 826
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    .line 829
    :cond_534
    const-string p0, "all_files_access_permission_apps"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 831
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_542

    .line 832
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    .line 835
    :cond_542
    const-string p0, "quick_settings_tiles_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 837
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_554

    .line 838
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    .line 841
    :cond_554
    const-string p0, "quick_settings_tiles_to_be_hidden"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 843
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_562

    .line 844
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    .line 847
    :cond_562
    const-string p0, "quick_settings_tiles_to_be_shown"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 849
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_570

    .line 850
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    .line 853
    :cond_570
    const-string p0, "quick_settings_allow_user_edit_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 855
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_582

    .line 857
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    .line 860
    :cond_582
    const-string p0, "ready_for_app_streaming_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 862
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_594

    .line 864
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    .line 867
    :cond_594
    const-string p0, "settings_access_control_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 869
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5a6

    .line 871
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    .line 875
    :cond_5a6
    const-string p0, "proxy_type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 876
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b8

    .line 877
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    .line 880
    :cond_5b8
    const-string p0, "proxy_host"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 881
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5c6

    .line 882
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    .line 885
    :cond_5c6
    const-string p0, "proxy_port"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 886
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5d8

    .line 887
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    .line 890
    :cond_5d8
    const-string p0, "proxy_pac_url"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 891
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5e6

    .line 892
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    .line 895
    :cond_5e6
    const-string p0, "pin_scramble_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 897
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5f8

    .line 898
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    .line 901
    :cond_5f8
    const-string p0, "protected_lock_screen_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 903
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_60a

    .line 904
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    .line 907
    :cond_60a
    const-string p0, "network_protection_mobile_data_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 909
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_61c

    .line 911
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    .line 914
    :cond_61c
    const-string p0, "network_protection_wifi_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 916
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_62e

    .line 917
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    .line 920
    :cond_62e
    const-string p0, "network_protection_hotspot_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 922
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_640

    .line 924
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    .line 927
    :cond_640
    const-string p0, "network_protection_wifi_blocklist_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 929
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_652

    .line 931
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    .line 934
    :cond_652
    const-string p0, "network_protection_apps_to_be_blocked"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 936
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_660

    .line 937
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    .line 941
    :cond_660
    const-string p0, "brightness_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 943
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_672

    .line 944
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    .line 947
    :cond_672
    const-string p0, "brightness_priority"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 949
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_684

    .line 950
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    .line 953
    :cond_684
    const-string p0, "brightness_level"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 955
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_696

    .line 956
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    .line 959
    :cond_696
    const-string p0, "sound_and_vibration"

    .line 960
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 961
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6a4

    .line 962
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 966
    :cond_6a4
    const-string p0, "lockscreen_custom"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 967
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6b7

    .line 968
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowUserToChangeLockScreen(Z)V

    .line 970
    :cond_6b7
    const-string p0, "lockscreen_quick_settings"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 971
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6ca

    .line 972
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowQuickSettingsOnLockScreen(Z)V

    .line 974
    :cond_6ca
    const-string p0, "lockscreen_screen_saver"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 975
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6dd

    .line 976
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setScreenSaverOnLockScreen(I)V

    .line 978
    :cond_6dd
    const-string v1, "lockscreen_peek_display"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 979
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6f0

    .line 980
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPeekDisplayOnLockScreen(I)V

    .line 982
    :cond_6f0
    const-string p0, "lockscreen_wallet"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 983
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_703

    .line 984
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowWalletOnLockScreen(I)V

    .line 986
    :cond_703
    const-string p0, "lockscreen_device_control"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 987
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_716

    .line 988
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowDeviceControlsOnLockScreen(I)V

    .line 990
    :cond_716
    const-string p0, "licensed_package_name"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 992
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_724

    .line 993
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    .line 996
    :cond_724
    const-string p0, "time_format"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 997
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_737

    .line 998
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeFormat(I)V

    .line 1001
    :cond_737
    const-string p0, "time_zone"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1002
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_746

    .line 1003
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeZone(Ljava/lang/String;)V

    .line 1007
    :cond_746
    const-string p0, "fdr_on_cope"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1009
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_759

    .line 1010
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setFdrPolicyOnCope(Z)V

    .line 1012
    :cond_759
    const-string p0, "phishing_detection"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1014
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_76c

    .line 1015
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPhishingDetectionState(I)V

    .line 1019
    :cond_76c
    const-string p0, "wallpaper_set"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1021
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_77f

    .line 1022
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setWallpaperMode(Z)V

    .line 1024
    :cond_77f
    const-string p0, "readyfor_wallpaper"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1026
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_792

    .line 1027
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setReadyForWallpaper(Z)V

    .line 1030
    :cond_792
    const-string p0, "disable_mac_address_randomization"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1032
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a5

    .line 1034
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    .line 1033
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setMacAddressRandomizationState(Ljava/util/Set;)V

    .line 1037
    :cond_7a5
    const-string p0, "ready-for-desktop-mode-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1039
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7b7

    .line 1041
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    .line 1043
    :cond_7b7
    const-string p0, "ready-for-tv-mode-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1045
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7c9

    .line 1047
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    .line 1049
    :cond_7c9
    const-string p0, "ready-for-video-chat-mode-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1051
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7db

    .line 1053
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    .line 1055
    :cond_7db
    const-string p0, "ready-for-game-mode-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1057
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7ed

    .line 1059
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    .line 1061
    :cond_7ed
    const-string p0, "ready-for-mirror-mode-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1063
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7ff

    .line 1065
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    .line 1067
    :cond_7ff
    const-string p0, "ready-for-clipboard-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1069
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_811

    .line 1071
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    .line 1073
    :cond_811
    const-string p0, "ready-for-all-disabled-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1075
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_823

    .line 1077
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    .line 1080
    :cond_823
    const-string p0, "ready-for-pc-lock-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1082
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_835

    .line 1084
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    .line 1087
    :cond_835
    const-string p0, "ready-for-cross-control-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1089
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_847

    .line 1091
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    .line 1094
    :cond_847
    const-string p0, "ready-for-w365-mode-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1096
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_859

    .line 1097
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    .line 1100
    :cond_859
    const-string p0, "font-size-value"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1101
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_86b

    .line 1102
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    .line 1105
    :cond_86b
    const-string p0, "display-size-value"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1106
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_87d

    .line 1107
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    .line 1110
    :cond_87d
    const-string p0, "bold-text-value"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1111
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_88f

    .line 1112
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBoldText:I

    .line 1115
    :cond_88f
    const-string p0, "high-contrast-text-value"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1117
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8a1

    .line 1118
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    .line 1122
    :cond_8a1
    const-string p0, "disable-sim-card-state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1124
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8b3

    .line 1125
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    .line 1129
    :cond_8b3
    const-string p0, "disable_wifi_qr_code_sharing"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1131
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8c5

    .line 1133
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    .line 1137
    :cond_8c5
    const-string p0, "domain_accounts_control_filter_type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1139
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8d7

    .line 1141
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    .line 1144
    :cond_8d7
    const-string p0, "domain_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1145
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8e5

    .line 1146
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    .line 1150
    :cond_8e5
    const-string p0, "force_stop_control_package_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1152
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8f4

    .line 1153
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setForceStopControlPackageList(Ljava/lang/String;)V

    .line 1155
    :cond_8f4
    const-string p0, "force_stop_control_caller_type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1157
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_90d

    .line 1159
    invoke-static {}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    aget-object p0, v1, p0

    .line 1158
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setForceStopControlManagedMode(Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 1163
    :cond_90d
    const-string p0, "clear_cache_control_primary_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1164
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_91b

    .line 1165
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    .line 1168
    :cond_91b
    const-string p0, "clear_cache_control_work_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1169
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_929

    .line 1170
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    .line 1173
    :cond_929
    const-string p0, "clear_data_control_primary_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1174
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_937

    .line 1175
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    .line 1178
    :cond_937
    const-string p0, "clear_data_control_work_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1179
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_945

    .line 1180
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    .line 1184
    :cond_945
    const-string p0, "app_auto_launch_primary_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1186
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_954

    .line 1187
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchPrimaryList(Ljava/lang/String;)V

    .line 1189
    :cond_954
    const-string p0, "app_auto_launch_work_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1191
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_963

    .line 1192
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchWorkList(Ljava/lang/String;)V

    .line 1196
    :cond_963
    const-string p0, "personal_profile_tab"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1198
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_972

    .line 1199
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPersonalProfileTabName(Ljava/lang/String;)V

    .line 1202
    :cond_972
    const-string p0, "work_profile_tab"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1204
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_981

    .line 1205
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setWorkProfileTabName(Ljava/lang/String;)V

    .line 1209
    :cond_981
    const-string p0, "esim_only_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1211
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_993

    .line 1212
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    .line 1214
    :cond_993
    const-string p0, "esim_one_profile_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1216
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9a5

    .line 1217
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    .line 1221
    :cond_9a5
    const-string p0, "power_off_command"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1223
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9b8

    .line 1224
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPowerOffCommand(Z)V

    .line 1227
    :cond_9b8
    const-string p0, "auto_power_off"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1229
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9cb

    .line 1230
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAutoPowerOffState(Z)V

    .line 1234
    :cond_9cb
    const-string p0, "auto_rotation_policy_type"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1236
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9dd

    .line 1237
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    .line 1241
    :cond_9dd
    const-string p0, "display_always_on_while_charging_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1243
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9f0

    .line 1244
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisplayAlwaysOnWhileChargingState(Z)V

    .line 1249
    :cond_9f0
    const-string p0, "set_contacts"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1250
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9ff

    .line 1251
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setContacts(Ljava/lang/String;)V

    .line 1255
    :cond_9ff
    const-string p0, "lock_sim_by_carrier_list"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1257
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a0e

    .line 1258
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setLockSimByCarrierList(Ljava/lang/String;)V

    .line 1261
    :cond_a0e
    const-string p0, "lock_sim_by_carrier_state"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1263
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a21

    .line 1264
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setLockSimByCarrierState(Z)V

    .line 1267
    :cond_a21
    const-string p0, "lock_sim_by_carrier_slots_blocked"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1269
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a33

    .line 1270
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->stringToSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedSlots:Ljava/util/Set;

    .line 1273
    :cond_a33
    const-string p0, "subscriptions_locked"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1275
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a45

    .line 1276
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->stringToSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSubscriptionsLocked:Ljava/util/Set;

    .line 1280
    :cond_a45
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getEnforceablePolicyArray()[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    :goto_a4a
    if-ge v4, v1, :cond_a60

    aget-object v2, p0, v4

    .line 1281
    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1282
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a5d

    .line 1283
    iget-object v5, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mTemplateBasedPolicies:Ljava/util/Map;

    invoke-interface {v5, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_a4a

    :cond_a60
    return-void
.end method

.method private writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 7

    .line 1429
    :try_start_0
    const-string p0, "nfc-policy"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    .line 1430
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1429
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1433
    const-string p0, "wifi-restriction-state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    .line 1434
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1433
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1435
    const-string p0, "wifi-disallow-unsecure-networks"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    .line 1436
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1435
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1437
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    if-eqz p0, :cond_2f

    .line 1438
    const-string v0, "wifi-restricted-ssids"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_2f

    :catch_2c
    move-exception p0

    goto/16 :goto_72e

    .line 1443
    :cond_2f
    :goto_2f
    const-string p0, "emergency-dialer-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    .line 1444
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1443
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1447
    const-string p0, "fota-prevention-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    .line 1448
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1447
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1451
    const-string p0, "asc-software-update-prevention-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    .line 1452
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1451
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1455
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    if-eqz p0, :cond_59

    .line 1456
    const-string v0, "non-battery-optimized-apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1462
    :cond_59
    const-string p0, "firewall-by-app-filter-type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    .line 1463
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1462
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1464
    const-string p0, "firewall-by-app-connection-type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    .line 1465
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1464
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1466
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    if-eqz p0, :cond_78

    .line 1467
    const-string v0, "firewall-by-app-package-list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1469
    :cond_78
    const-string p0, "firewall-by-app-caller-type"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 1470
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1469
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1473
    const-string p0, "firewall-by-url-filter-type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    .line 1474
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1473
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1475
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    if-eqz p0, :cond_9b

    .line 1476
    const-string v0, "firewall-by-url-list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1478
    :cond_9b
    const-string p0, "firewall-by-url-caller-type"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 1479
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1478
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1482
    const-string p0, "ready-for-remote-access-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    .line 1483
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1482
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1484
    const-string p0, "ready-for-display-connection-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    .line 1485
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1484
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1486
    const-string p0, "ready-for-screen-timeout"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    .line 1487
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1486
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1488
    const-string p0, "ready-for-webcam-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    .line 1489
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1488
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1490
    const-string p0, "ready-for-share-mobile-data-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    .line 1491
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1490
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1492
    const-string p0, "ready-for-file-transfer-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    .line 1493
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1492
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1494
    const-string p0, "ready_for_app_streaming_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    .line 1495
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1494
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1496
    const-string p0, "readyfor_wallpaper"

    .line 1497
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getReadyForWallpaper()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1496
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1500
    const-string p0, "ota-update-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    .line 1501
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1500
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1504
    const-string p0, "auto-update-over-any-data-network"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    .line 1505
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1504
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1508
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    if-eqz p0, :cond_146

    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    if-eqz p0, :cond_146

    .line 1510
    const-string p0, "remote_control_allow_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    .line 1511
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1510
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1512
    const-string p0, "remote_control_app_packageName"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1514
    const-string p0, "remote_control_certificate"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1516
    const-string p0, "remote_control_previous_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreviousProjectMediaState:I

    .line 1517
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1516
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1521
    :cond_146
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1bc

    .line 1522
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_17a

    .line 1523
    const-string p0, "sim_1_icc_id"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1524
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object v2

    .line 1523
    invoke-interface {p1, v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1526
    :cond_17a
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_19b

    .line 1527
    const-string p0, "sim_1_pin_original"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1528
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinOriginal()Ljava/lang/String;

    move-result-object v2

    .line 1527
    invoke-interface {p1, v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1530
    :cond_19b
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1bc

    .line 1531
    const-string p0, "sim_1_pin_new"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1532
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinNew()Ljava/lang/String;

    move-result-object v0

    .line 1531
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1537
    :cond_1bc
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_232

    .line 1538
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1f0

    .line 1539
    const-string p0, "sim_2_icc_id"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1540
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/SimData;->getIccId()Ljava/lang/String;

    move-result-object v2

    .line 1539
    invoke-interface {p1, v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1542
    :cond_1f0
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_211

    .line 1543
    const-string p0, "sim_2_pin_original"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1544
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinOriginal()Ljava/lang/String;

    move-result-object v2

    .line 1543
    invoke-interface {p1, v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1546
    :cond_211
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_232

    .line 1547
    const-string p0, "sim_2_pin_new"

    iget-object v2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 1548
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/SimData;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/SimData;->getPinNew()Ljava/lang/String;

    move-result-object v0

    .line 1547
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1552
    :cond_232
    const-string p0, "device_language"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1557
    const-string p0, "home_screen_lock_state"

    .line 1558
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getHomeScreenLockState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1557
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1560
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    if-eqz p0, :cond_24f

    .line 1561
    const-string v0, "apps_shortcuts"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1564
    :cond_24f
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    if-eqz p0, :cond_258

    .line 1565
    const-string v0, "delete_launcher_items_state"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1569
    :cond_258
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    if-eqz p0, :cond_261

    .line 1570
    const-string v0, "folder_of_apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1574
    :cond_261
    const-string p0, "enable_slot_policy"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    .line 1575
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    .line 1574
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1577
    const-string p0, "custom_boot_logo_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomBootLogoState:Z

    .line 1578
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1577
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1580
    const-string p0, "custom_shutdown_logo_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    .line 1581
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1580
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1584
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    if-eqz p0, :cond_28b

    .line 1585
    const-string v0, "bluetooth_profiles"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1589
    :cond_28b
    const-string p0, "double_press_pwr_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    .line 1590
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1589
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1591
    const-string p0, "double_press_pwr_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1593
    const-string p0, "double_press_pwr_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1595
    const-string p0, "double_press_pwr_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrContext:I

    .line 1596
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1595
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1597
    const-string p0, "long_press_pwr_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    .line 1598
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1597
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1599
    const-string p0, "long_press_pwr_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1601
    const-string p0, "long_press_pwr_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1603
    const-string p0, "long_press_pwr_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrContext:I

    .line 1604
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1603
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1605
    const-string p0, "long_press_pwr_key_custom_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1607
    const-string p0, "side_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    .line 1608
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1607
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1609
    const-string p0, "side_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1611
    const-string p0, "side_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1613
    const-string p0, "side_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyContext:I

    .line 1614
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1613
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1615
    const-string p0, "single_press_red_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    .line 1616
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1615
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1617
    const-string p0, "single_press_red_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1619
    const-string p0, "single_press_red_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1621
    const-string p0, "single_press_red_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyContext:I

    .line 1622
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1621
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1623
    const-string p0, "long_press_red_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    .line 1624
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1623
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1625
    const-string p0, "long_press_red_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1627
    const-string p0, "long_press_red_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1629
    const-string p0, "long_press_red_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyContext:I

    .line 1630
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1629
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1631
    const-string p0, "double_press_key_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    .line 1632
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1631
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1633
    const-string p0, "double_press_red_key_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1635
    const-string p0, "double_press_red_key_action"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1637
    const-string p0, "double_press_red_key_context"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyContext:I

    .line 1638
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1637
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1639
    const-string p0, "red_key_disabled"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    .line 1640
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1639
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1643
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBookmarkShortcuts:Ljava/lang/String;

    if-eqz p0, :cond_37e

    .line 1644
    const-string v0, "bookmark_shortcuts"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1649
    :cond_37e
    const-string p0, "apn_ids"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1650
    const-string p0, "apn_hashes"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1651
    const-string p0, "apn_preferred"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1652
    const-string p0, "apn_policy_enforced"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    .line 1653
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1652
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1656
    const-string p0, "moto_oem_config_installed"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMotoOemConfigInstalled:Z

    .line 1657
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1656
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1660
    const-string p0, "mobile_data_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 1661
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1660
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1662
    const-string p0, "wifi_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    .line 1663
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1662
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1666
    const-string p0, "battery_saver_policy_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    .line 1667
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1666
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1670
    const-string p0, "settings_access_control_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    .line 1671
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1670
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1674
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    if-eqz p0, :cond_3ea

    .line 1675
    const-string v0, "device_admin"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1680
    :cond_3ea
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    if-eqz p0, :cond_3f3

    .line 1681
    const-string v0, "display_over_the_other_apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1686
    :cond_3f3
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    if-eqz p0, :cond_3fc

    .line 1687
    const-string v0, "modify_system_settings_apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1692
    :cond_3fc
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    if-eqz p0, :cond_405

    .line 1693
    const-string v0, "usage_access_permission_apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1698
    :cond_405
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    if-eqz p0, :cond_40e

    .line 1699
    const-string v0, "all_files_access_permission_apps"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1704
    :cond_40e
    const-string p0, "quick_settings_tiles_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    .line 1705
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1704
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1706
    const-string p0, "quick_settings_tiles_to_be_hidden"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1708
    const-string p0, "quick_settings_tiles_to_be_shown"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1710
    const-string p0, "quick_settings_allow_user_edit_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    .line 1711
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1710
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1714
    const-string p0, "proxy_type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    .line 1715
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1714
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1716
    const-string p0, "proxy_host"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1717
    const-string p0, "proxy_port"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    .line 1718
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1717
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1719
    const-string p0, "proxy_pac_url"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1722
    const-string p0, "pin_scramble_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    .line 1723
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1722
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1726
    const-string p0, "protected_lock_screen_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    .line 1727
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1726
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1730
    const-string p0, "network_protection_mobile_data_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    .line 1731
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1730
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1732
    const-string p0, "network_protection_wifi_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    .line 1733
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1732
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1734
    const-string p0, "network_protection_hotspot_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    .line 1735
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1734
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1736
    const-string p0, "network_protection_wifi_blocklist_state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    .line 1737
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1736
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1738
    const-string p0, "network_protection_apps_to_be_blocked"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1742
    const-string p0, "brightness_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    .line 1743
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1742
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1744
    const-string p0, "brightness_priority"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    .line 1745
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1744
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1746
    const-string p0, "brightness_level"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    .line 1747
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1746
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1750
    const-string p0, "sound_and_vibration"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1753
    const-string p0, "lockscreen_custom"

    .line 1754
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isUserDisallowedChangeLockScreen()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1753
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1755
    const-string p0, "lockscreen_quick_settings"

    .line 1756
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1755
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1757
    const-string p0, "lockscreen_screen_saver"

    .line 1758
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1757
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1759
    const-string p0, "lockscreen_peek_display"

    .line 1760
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPeekDisplayOnLockScreenState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1759
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1761
    const-string p0, "lockscreen_wallet"

    .line 1762
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1761
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1763
    const-string p0, "lockscreen_device_control"

    .line 1764
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1763
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1767
    const-string p0, "licensed_package_name"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1770
    const-string p0, "time_format"

    .line 1771
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getTimeFormat()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1770
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1772
    const-string p0, "time_zone"

    .line 1773
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getTimeZone()Ljava/lang/String;

    move-result-object v0

    .line 1772
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1776
    const-string p0, "fdr_on_cope"

    .line 1777
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getFdrPolicyOnCopeState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1776
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1780
    const-string p0, "wallpaper_set"

    .line 1781
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getWallpaper()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1780
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1784
    const-string p0, "phishing_detection"

    .line 1785
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPhishingDetectionState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1784
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1788
    const-string p0, "disable_mac_address_randomization"

    .line 1789
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getMacAddressRandomizationState()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->fromSet(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    .line 1788
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1792
    const-string p0, "ready-for-desktop-mode-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    .line 1793
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1792
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1794
    const-string p0, "ready-for-tv-mode-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    .line 1795
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1794
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1796
    const-string p0, "ready-for-video-chat-mode-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    .line 1797
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1796
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1798
    const-string p0, "ready-for-game-mode-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    .line 1799
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1798
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1800
    const-string p0, "ready-for-mirror-mode-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    .line 1801
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1800
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1802
    const-string p0, "ready-for-clipboard-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    .line 1803
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1802
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1804
    const-string p0, "ready-for-all-disabled-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    .line 1805
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1804
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1806
    const-string p0, "ready-for-pc-lock-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    .line 1807
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1806
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1808
    const-string p0, "ready-for-cross-control-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    .line 1809
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1808
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1810
    const-string p0, "ready-for-w365-mode-state"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    .line 1811
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1810
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1814
    const-string p0, "font-size-value"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1815
    const-string p0, "display-size-value"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1816
    const-string p0, "bold-text-value"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBoldText:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1817
    const-string p0, "high-contrast-text-value"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    .line 1818
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1817
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1821
    const-string p0, "disable-sim-card-state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    .line 1822
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1821
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1825
    const-string p0, "disable_wifi_qr_code_sharing"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    .line 1826
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1825
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1829
    const-string p0, "domain_accounts_control_filter_type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    .line 1830
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1829
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1831
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    if-eqz p0, :cond_62a

    .line 1832
    const-string v0, "domain_list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1836
    :cond_62a
    const-string p0, "force_stop_control_package_list"

    .line 1837
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlPackageList()Ljava/lang/String;

    move-result-object v0

    .line 1836
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1838
    const-string p0, "force_stop_control_caller_type"

    .line 1839
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1838
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1842
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    if-eqz p0, :cond_64d

    .line 1843
    const-string v0, "clear_cache_control_primary_list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1846
    :cond_64d
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    if-eqz p0, :cond_656

    .line 1847
    const-string v0, "clear_cache_control_work_list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1850
    :cond_656
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    if-eqz p0, :cond_65f

    .line 1851
    const-string v0, "clear_data_control_primary_list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1854
    :cond_65f
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    if-eqz p0, :cond_668

    .line 1855
    const-string v0, "clear_data_control_work_list"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1859
    :cond_668
    const-string p0, "app_auto_launch_primary_list"

    .line 1860
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchPrimaryList()Ljava/lang/String;

    move-result-object v0

    .line 1859
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1861
    const-string p0, "app_auto_launch_work_list"

    .line 1862
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchWorkList()Ljava/lang/String;

    move-result-object v0

    .line 1861
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1865
    const-string p0, "personal_profile_tab"

    .line 1866
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object v0

    .line 1865
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1867
    const-string p0, "work_profile_tab"

    .line 1868
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object v0

    .line 1867
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1871
    const-string p0, "esim_only_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    .line 1872
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1871
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1873
    const-string p0, "esim_one_profile_state"

    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    .line 1874
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1873
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1877
    const-string p0, "power_off_command"

    .line 1878
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPowerOffCommandState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1877
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1880
    const-string p0, "auto_power_off"

    .line 1881
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1880
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1884
    const-string p0, "auto_rotation_policy_type"

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    .line 1885
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1884
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1888
    const-string p0, "display_always_on_while_charging_state"

    .line 1889
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getDisplayAlwaysOnWhileChargingState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1888
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1892
    const-string p0, "set_contacts"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mContacts:Ljava/lang/String;

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1896
    const-string p0, "lock_sim_by_carrier_list"

    .line 1897
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getLockSimByCarrierList()Ljava/lang/String;

    move-result-object v0

    .line 1896
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1899
    const-string p0, "lock_sim_by_carrier_state"

    .line 1900
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getLockSimByCarrierState()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    .line 1899
    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1902
    const-string p0, "lock_sim_by_carrier_slots_blocked"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedSlots:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1903
    const-string p0, "subscriptions_locked"

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSubscriptionsLocked:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1906
    iget-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mTemplateBasedPolicies:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_711
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_72d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 1907
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, v1, v0, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_72c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_72c} :catch_2c

    goto :goto_711

    :cond_72d
    return-void

    .line 1910
    :goto_72e
    new-instance p1, Ljava/io/UncheckedIOException;

    invoke-direct {p1, p0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw p1
.end method

.method private writeFirewallByUrlByAppListTag(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    const/4 p0, 0x0

    .line 1931
    const-string v0, "firewall-by-url-by-app-list"

    invoke-interface {p1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1932
    iget-object p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    new-instance v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO$$ExternalSyntheticLambda0;-><init>(Lorg/xmlpull/v1/XmlSerializer;)V

    invoke-interface {p2, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1946
    invoke-interface {p1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private writeSubTags(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 1926
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->writeFirewallByUrlByAppListTag(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 2016
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mTemplateBasedPolicies:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 3

    .line 1969
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-nez v0, :cond_12

    .line 1977
    iget-object v1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 1980
    invoke-virtual {v1}, Landroid/content/Context;->getUserId()I

    move-result v0

    .line 1984
    :cond_12
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData(I)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method public getUserData(I)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 6

    .line 1989
    sget-object v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1991
    :try_start_5
    iget-object v1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mUserData:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    if-nez v1, :cond_45

    .line 1993
    new-instance v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;-><init>(I)V

    .line 1994
    iget-object v2, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mUserData:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 1995
    invoke-direct {p0, v1, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->loadSettingsLocked(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    .line 1996
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_45

    .line 1997
    sget-object p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUserData to userId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has values: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1998
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1997
    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_43

    goto :goto_45

    :catchall_43
    move-exception p0

    goto :goto_49

    .line 2003
    :cond_45
    :goto_45
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :goto_49
    sget-object p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2004
    throw p0
.end method

.method public persistPoliciesState()V
    .registers 2

    .line 2012
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 1360
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 1361
    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    return-void
.end method

.method public saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V
    .registers 8

    .line 1365
    const-string v0, "policies"

    sget-object v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1367
    :try_start_7
    sget-boolean v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v1, :cond_28

    .line 1368
    sget-object v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saveSettings() : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_7f

    .line 1370
    :cond_28
    :goto_28
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;

    move-result-object p2
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_26

    const/4 v1, 0x0

    .line 1373
    :try_start_2d
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->chooseForWrite()Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_37} :catch_69
    .catchall {:try_start_2d .. :try_end_37} :catchall_26

    .line 1374
    :try_start_37
    new-instance v3, Lcom/android/internal/util/FastXmlSerializer;

    invoke-direct {v3}, Lcom/android/internal/util/FastXmlSerializer;-><init>()V

    .line 1375
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 1376
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v1, v4}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1378
    invoke-interface {v3, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1391
    invoke-direct {p0, v3, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1392
    invoke-direct {p0, v3, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->writeSubTags(Lorg/xmlpull/v1/XmlSerializer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1394
    invoke-interface {v3, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 1396
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 1397
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 1398
    invoke-static {v2}, Landroid/os/FileUtils;->sync(Ljava/io/FileOutputStream;)Z

    .line 1399
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1400
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->commit()V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_65} :catch_66
    .catchall {:try_start_37 .. :try_end_65} :catchall_26

    goto :goto_79

    :catch_66
    move-exception p0

    move-object v1, v2

    goto :goto_6a

    :catch_69
    move-exception p0

    .line 1403
    :goto_6a
    :try_start_6a
    sget-object p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->LOG_TAG:Ljava/lang/String;

    const-string v0, "failed writing file"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_71
    .catchall {:try_start_6a .. :try_end_71} :catchall_26

    if-eqz v1, :cond_76

    .line 1406
    :try_start_73
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_76} :catch_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_26

    .line 1411
    :catch_76
    :cond_76
    :try_start_76
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->rollback()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_26

    .line 1414
    :goto_79
    sget-object p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_7f
    sget-object p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 1415
    throw p0
.end method

.method public setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 2008
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mTemplateBasedPolicies:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
