.class public Lcom/android/server/wifi/WifiBackupRestore;
.super Ljava/lang/Object;
.source "WifiBackupRestore.java"


# instance fields
.field private mDebugLastBackupDataRestored:[B

.field private mDebugLastBackupDataRetrieved:[B

.field private mDebugLastIpConfigBackupDataRestored:[B

.field private mDebugLastSupplicantBackupDataRestored:[B

.field private mVerboseLoggingEnabled:Z

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 3

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBackupRestore;->mVerboseLoggingEnabled:Z

    .line 135
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-void
.end method

.method private createLogFromBackupData([B)Ljava/lang/String;
    .registers 10

    .line 341
    const-string p0, "\n"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    :try_start_7
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 345
    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_1a
    if-ge v3, v1, :cond_53

    aget-object v5, p1, v3

    .line 346
    const-string v6, "<.*PreSharedKey.*>.*<.*>"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6
    :try_end_24
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_24} :catch_58

    const-string v7, "$1*$3"

    if-eqz v6, :cond_2e

    .line 347
    :try_start_28
    const-string v6, "(<.*PreSharedKey.*>)(.*)(<.*>)"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 349
    :cond_2e
    const-string v6, "<string-array.*WEPKeys.*num=\"[0-9]\">"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_38

    const/4 v4, 0x1

    goto :goto_4a

    .line 351
    :cond_38
    const-string v6, "</string-array>"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_42

    move v4, v2

    goto :goto_4a

    :cond_42
    if-eqz v4, :cond_4a

    .line 354
    const-string v6, "(<.*=)(.*)(/>)"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 357
    :cond_4a
    :goto_4a
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_50
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_28 .. :try_end_50} :catch_58

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 362
    :cond_53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 360
    :catch_58
    const-string p0, ""

    return-object p0
.end method

.method private getVersion()Ljava/lang/Float;
    .registers 5

    .line 142
    const-string v0, "1."

    const/4 v1, 0x1

    .line 143
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiBackupRestore;->getWifiBackupDataParser(I)Lcom/android/server/wifi/WifiBackupDataParser;

    move-result-object p0

    const/4 v1, 0x0

    .line 144
    const-string v2, "WifiBackupRestore"

    if-nez p0, :cond_12

    .line 145
    const-string p0, "Major version of backup data is unknown to this Android version; not backing up"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 149
    :cond_12
    invoke-interface {p0}, Lcom/android/server/wifi/WifiBackupDataParser;->getHighestSupportedMinorVersion()I

    move-result p0

    .line 152
    :try_start_16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_26} :catch_27

    return-object p0

    :catch_27
    move-exception p0

    .line 155
    const-string v0, "Failed to generate version"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private getWifiBackupDataParser(I)Lcom/android/server/wifi/WifiBackupDataParser;
    .registers 3

    const/4 p0, 0x1

    if-eq p1, p0, :cond_18

    .line 321
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized majorVersion of backup data: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBackupRestore"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 319
    :cond_18
    new-instance p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiBackupDataV1Parser;-><init>()V

    return-object p0
.end method

.method private writeNetworkConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 246
    const-string p0, "WifiConfiguration"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 247
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeToXmlForBackup(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V

    .line 248
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 249
    const-string p0, "IpConfiguration"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 250
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil$IpConfigurationXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/IpConfiguration;)V

    .line 251
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private writeNetworkConfigurationsToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 7

    .line 211
    const-string v0, "NetworkList"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 212
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 214
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-nez v2, :cond_9

    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v2, :cond_26

    goto :goto_9

    .line 218
    :cond_26
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v3, v1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v2

    if-nez v2, :cond_48

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring network from an app with no config override permission: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 220
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 219
    const-string v2, "WifiBackupRestore"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 224
    :cond_48
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v2

    if-nez v2, :cond_5f

    .line 225
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    .line 226
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReason()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_5f

    goto :goto_9

    .line 233
    :cond_5f
    const-string v2, "Network"

    invoke-static {p1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 234
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiBackupRestore;->writeNetworkConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V

    .line 235
    invoke-static {p1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_9

    .line 237
    :cond_6b
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 447
    const-string p1, "Dump of WifiBackupRestore"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 448
    iget-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRetrieved:[B

    if-eqz p1, :cond_20

    .line 449
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last backup data retrieved: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRetrieved:[B

    .line 450
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiBackupRestore;->createLogFromBackupData([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 449
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 452
    :cond_20
    iget-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRestored:[B

    if-eqz p1, :cond_3b

    .line 453
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last backup data restored: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRestored:[B

    .line 454
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiBackupRestore;->createLogFromBackupData([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 453
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 456
    :cond_3b
    iget-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastSupplicantBackupDataRestored:[B

    if-eqz p1, :cond_56

    .line 457
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last old supplicant backup data restored: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastSupplicantBackupDataRestored:[B

    .line 458
    invoke-static {p3}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->createLogFromBackupData([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 457
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 461
    :cond_56
    iget-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastIpConfigBackupDataRestored:[B

    if-eqz p1, :cond_71

    .line 462
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last old ipconfig backup data restored: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastIpConfigBackupDataRestored:[B

    .line 463
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 462
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_71
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 430
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mVerboseLoggingEnabled:Z

    if-nez p1, :cond_d

    const/4 p1, 0x0

    .line 432
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRetrieved:[B

    .line 433
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRestored:[B

    .line 434
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastSupplicantBackupDataRestored:[B

    .line 435
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastIpConfigBackupDataRestored:[B

    :cond_d
    return-void
.end method

.method public retrieveBackupDataFromConfigurations(Ljava/util/List;)[B
    .registers 10

    .line 169
    const-string v0, "Error retrieving the backup data: "

    const-string v1, "WifiBackupData"

    const/4 v2, 0x0

    const-string v3, "WifiBackupRestore"

    if-nez p1, :cond_11

    .line 170
    const-string p0, "Invalid configuration list received"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    new-array p0, v2, [B

    return-object p0

    .line 175
    :cond_11
    :try_start_11
    new-instance v4, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;

    invoke-direct {v4}, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;-><init>()V

    .line 176
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 177
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 180
    invoke-static {v4, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 182
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBackupRestore;->getVersion()Ljava/lang/Float;

    move-result-object v6

    if-nez v6, :cond_2f

    const/4 p0, 0x0

    return-object p0

    .line 184
    :cond_2f
    const-string v7, "Version"

    invoke-static {v4, v7, v6}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 186
    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/WifiBackupRestore;->writeNetworkConfigurationsToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 188
    invoke-static {v4, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 192
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_49

    .line 193
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRetrieved:[B
    :try_end_44
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_44} :catch_47
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_44} :catch_45

    return-object p1

    :catch_45
    move-exception p0

    goto :goto_4a

    :catch_47
    move-exception p0

    goto :goto_5a

    :cond_49
    return-object p1

    .line 200
    :goto_4a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    .line 198
    :goto_5a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    :goto_69
    new-array p0, v2, [B

    return-object p0
.end method

.method public retrieveConfigurationsFromBackupData([B)Ljava/util/List;
    .registers 11

    .line 261
    const-string v0, "Version of backup data - major: "

    const/4 v1, 0x0

    const-string v2, "WifiBackupRestore"

    if-eqz p1, :cond_a2

    array-length v3, p1

    if-nez v3, :cond_c

    goto/16 :goto_a2

    .line 266
    :cond_c
    :try_start_c
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiBackupRestore;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_16

    .line 267
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastBackupDataRestored:[B

    goto :goto_16

    :catch_13
    move-exception p0

    goto/16 :goto_90

    .line 270
    :cond_16
    :goto_16
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 271
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 272
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v3, v4, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 275
    const-string p1, "WifiBackupData"

    invoke-static {v3, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoDocumentStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 276
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p1
    :try_end_31
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_31} :catch_13
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_31} :catch_13
    .catch Ljava/lang/ClassCastException; {:try_start_c .. :try_end_31} :catch_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_31} :catch_13

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 281
    :try_start_33
    const-string v6, "Version"

    invoke-static {v3, v6}, Lcom/android/server/wifi/util/XmlUtil;->readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 284
    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v6}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x2e

    .line 285
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_56

    .line 287
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_68

    .line 290
    :cond_56
    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v7, v4

    .line 291
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_67
    .catch Ljava/lang/ClassCastException; {:try_start_33 .. :try_end_67} :catch_68
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_33 .. :try_end_67} :catch_13
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_67} :catch_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_33 .. :try_end_67} :catch_13

    move v4, v8

    .line 298
    :catch_68
    :goto_68
    :try_start_68
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "; minor: "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiBackupRestore;->getWifiBackupDataParser(I)Lcom/android/server/wifi/WifiBackupDataParser;

    move-result-object p0

    if-nez p0, :cond_8b

    .line 303
    const-string p0, "Major version of backup data is unknown to this Android version; not restoring"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 307
    :cond_8b
    invoke-interface {p0, v3, p1, v5}, Lcom/android/server/wifi/WifiBackupDataParser;->parseNetworkConfigurationsFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Ljava/util/List;

    move-result-object p0
    :try_end_8f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_68 .. :try_end_8f} :catch_13
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_8f} :catch_13
    .catch Ljava/lang/ClassCastException; {:try_start_68 .. :try_end_8f} :catch_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_68 .. :try_end_8f} :catch_13

    return-object p0

    .line 311
    :goto_90
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Error parsing the backup data: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 262
    :cond_a2
    :goto_a2
    const-string p0, "Invalid backup data received"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public retrieveConfigurationsFromSupplicantBackupData([B[B)Ljava/util/List;
    .registers 8

    .line 375
    const-string v0, "WifiBackupRestore"

    if-eqz p1, :cond_85

    array-length v1, p1

    if-nez v1, :cond_9

    goto/16 :goto_85

    .line 380
    :cond_9
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_11

    .line 381
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastSupplicantBackupDataRestored:[B

    .line 382
    iput-object p2, p0, Lcom/android/server/wifi/WifiBackupRestore;->mDebugLastIpConfigBackupDataRestored:[B

    .line 385
    :cond_11
    new-instance p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetworks;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetworks;-><init>()V

    .line 388
    array-length v1, p1

    new-array v1, v1, [C

    const/4 v2, 0x0

    move v3, v2

    .line 389
    :goto_1b
    array-length v4, p1

    if-ge v3, v4, :cond_26

    .line 390
    aget-byte v4, p1, v3

    int-to-char v4, v4

    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 393
    :cond_26
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/CharArrayReader;

    invoke-direct {v3, v1}, Ljava/io/CharArrayReader;-><init>([C)V

    invoke-direct {p1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 394
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetworks;->readNetworksFromStream(Ljava/io/BufferedReader;)V

    .line 397
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetworks;->retrieveWifiConfigurations()Ljava/util/List;

    move-result-object p0

    if-eqz p2, :cond_7f

    .line 401
    array-length p1, p2

    if-eqz p1, :cond_7f

    .line 402
    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-direct {p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 403
    invoke-static {p1}, Lcom/android/server/wifi/util/IpConfigStore;->readIpAndProxyConfigurations(Ljava/io/InputStream;)Landroid/util/SparseArray;

    move-result-object p1

    if-eqz p1, :cond_79

    .line 406
    :goto_47
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    if-ge v2, p2, :cond_78

    .line 407
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p2

    .line 408
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_55
    :goto_55
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 410
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    if-ne v3, p2, :cond_55

    .line 411
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/IpConfiguration;

    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiConfiguration;->setIpConfiguration(Landroid/net/IpConfiguration;)V

    goto :goto_55

    :cond_75
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    :cond_78
    return-object p0

    .line 416
    :cond_79
    const-string p1, "Failed to parse ipconfig data"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 419
    :cond_7f
    const-string p1, "Invalid ipconfig backup data received"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 376
    :cond_85
    :goto_85
    const-string p0, "Invalid supplicant backup data received"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
