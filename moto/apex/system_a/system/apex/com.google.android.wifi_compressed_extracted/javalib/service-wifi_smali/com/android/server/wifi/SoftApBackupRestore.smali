.class public Lcom/android/server/wifi/SoftApBackupRestore;
.super Ljava/lang/Object;
.source "SoftApBackupRestore.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;)V
    .registers 3

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lcom/android/server/wifi/SoftApBackupRestore;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Lcom/android/server/wifi/SoftApBackupRestore;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    return-void
.end method

.method private macAddressListFromByteArray(Ljava/io/DataInputStream;I)Ljava/util/List;
    .registers 7

    .line 276
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    if-ge v1, p2, :cond_19

    const/4 v2, 0x6

    .line 278
    new-array v3, v2, [B

    .line 279
    invoke-virtual {p1, v3, v0, v2}, Ljava/io/DataInputStream;->read([BII)I

    .line 280
    invoke-static {v3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_19
    return-object p0
.end method

.method private writeMacAddressList(Ljava/io/DataOutputStream;Ljava/util/List;)V
    .registers 5

    .line 266
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 267
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 268
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_21

    .line 269
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/MacAddress;

    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x6

    .line 270
    invoke-virtual {p1, p2, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_b

    :cond_21
    return-void
.end method


# virtual methods
.method public retrieveBackupDataFromSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)[B
    .registers 9

    .line 92
    const-string v0, "SoftApBackupData"

    const-string v1, "SoftApBackupRestore"

    const/4 v2, 0x0

    if-nez p1, :cond_f

    .line 93
    const-string p0, "Invalid configuration received"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-array p0, v2, [B

    return-object p0

    .line 97
    :cond_f
    :try_start_f
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 98
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-direct {v4, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 99
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v5

    if-eqz v5, :cond_41

    const/16 p0, 0x9

    .line 100
    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 101
    new-instance p0, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;-><init>()V

    .line 102
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 103
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 106
    invoke-static {p0, p1, v4}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeSoftApConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/SoftApConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 109
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto/16 :goto_df

    :catch_3e
    move-exception p0

    goto/16 :goto_e4

    .line 112
    :cond_41
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_4d

    const/16 v0, 0x8

    .line 113
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    goto :goto_51

    :cond_4d
    const/4 v0, 0x7

    .line 115
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 117
    :goto_51
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSsid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/android/wifi/x/android/util/BackupUtils;->writeString(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 119
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 120
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/android/wifi/x/android/util/BackupUtils;->writeString(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 122
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 123
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 124
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getShutdownTimeoutMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 125
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result v0

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 126
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/android/server/wifi/SoftApBackupRestore;->writeMacAddressList(Ljava/io/DataOutputStream;Ljava/util/List;)V

    .line 127
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedClientList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/android/server/wifi/SoftApBackupRestore;->writeMacAddressList(Ljava/io/DataOutputStream;Ljava/util/List;)V

    .line 128
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isAutoShutdownEnabled()Z

    move-result p0

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 129
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_df

    .line 130
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBridgedModeOpportunisticShutdownEnabled()Z

    move-result p0

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 131
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSetting()I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 132
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 133
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    .line 134
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    move v5, v2

    :goto_c5
    if-ge v5, v0, :cond_d8

    .line 136
    invoke-virtual {p0, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 137
    invoke-virtual {p0, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeInt(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_c5

    .line 139
    :cond_d8
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211axEnabled()Z

    move-result p0

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 142
    :cond_df
    :goto_df
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_e3
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_e3} :catch_3e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_e3} :catch_3e

    return-object p0

    .line 144
    :goto_e4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Error retrieving the backup data from SoftApConfiguration: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", exception "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    new-array p0, v2, [B

    return-object p0
.end method

.method public retrieveSoftApConfigurationFromBackupData([B)Landroid/net/wifi/SoftApConfiguration;
    .registers 15

    .line 157
    const-string v0, "The backed-up version is "

    const-string v1, "SoftApBackupRestore"

    const/4 v2, 0x0

    if-eqz p1, :cond_17c

    array-length v3, p1

    if-nez v3, :cond_c

    goto/16 :goto_17c

    .line 161
    :cond_c
    new-instance v3, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v3}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    .line 163
    :try_start_11
    new-instance v4, Ljava/io/DataInputStream;

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v4, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 164
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 166
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v6

    const/16 v7, 0x8

    if-nez v6, :cond_29

    if-gt v5, v7, :cond_162

    :cond_29
    const/4 v6, 0x1

    if-lt v5, v6, :cond_162

    if-ne v5, v6, :cond_2f

    return-object v2

    .line 172
    :cond_2f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x9

    const/4 v8, 0x0

    if-lt v5, v0, :cond_6d

    .line 175
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 176
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-wide/16 v4, 0x4

    .line 178
    invoke-virtual {v3, v4, v5}, Ljava/io/ByteArrayInputStream;->skip(J)J

    .line 179
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v3, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 180
    const-string p1, "SoftApBackupData"

    invoke-static {v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoDocumentStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 181
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p1

    .line 182
    iget-object p0, p0, Lcom/android/server/wifi/SoftApBackupRestore;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    .line 183
    invoke-static {v0, p1, p0, v8, v2}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/util/SettingsMigrationDataHolder;ZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    :catch_6a
    move-exception p0

    goto/16 :goto_16a

    .line 186
    :cond_6d
    invoke-static {v4}, Lcom/android/wifi/x/android/util/BackupUtils;->readString(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    const/4 p1, 0x4

    if-ge v5, p1, :cond_80

    .line 190
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertWifiConfigBandToSoftApConfigBand(I)I

    move-result v0

    goto :goto_84

    .line 192
    :cond_80
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 194
    :goto_84
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    if-nez v9, :cond_8e

    .line 196
    invoke-virtual {v3, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_91

    .line 198
    :cond_8e
    invoke-virtual {v3, v9, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 200
    :goto_91
    invoke-static {v4}, Lcom/android/wifi/x/android/util/BackupUtils;->readString(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    if-ge v5, p1, :cond_a1

    if-ne v9, p1, :cond_a1

    .line 203
    invoke-virtual {v3, v0, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_a8

    :cond_a1
    if-lt v5, p1, :cond_a8

    if-eqz v9, :cond_a8

    .line 205
    invoke-virtual {v3, v0, v9}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_a8
    :goto_a8
    const/4 p1, 0x3

    if-lt v5, p1, :cond_b2

    .line 208
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result p1

    invoke-virtual {v3, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setHiddenSsid(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_b2
    const/4 p1, 0x5

    if-lt v5, p1, :cond_104

    .line 211
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxNumberOfClients(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    const/4 p1, 0x7

    if-lt v5, p1, :cond_c4

    .line 214
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v9

    goto :goto_c9

    .line 216
    :cond_c4
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    int-to-long v9, p1

    :goto_c9
    const-wide/16 v11, 0x0

    cmp-long p1, v9, v11

    if-nez p1, :cond_da

    const-wide/32 v11, 0xcb68ac8

    .line 218
    invoke-static {v11, v12}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result p1

    if-eqz p1, :cond_da

    const-wide/16 v9, -0x1

    .line 222
    :cond_da
    invoke-virtual {v3, v9, v10}, Landroid/net/wifi/SoftApConfiguration$Builder;->setShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 223
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result p1

    invoke-virtual {v3, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setClientControlByUserEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 224
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    .line 226
    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/SoftApBackupRestore;->macAddressListFromByteArray(Ljava/io/DataInputStream;I)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 227
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    .line 228
    new-instance v6, Ljava/util/ArrayList;

    .line 229
    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/SoftApBackupRestore;->macAddressListFromByteArray(Ljava/io/DataInputStream;I)Ljava/util/List;

    move-result-object p1

    invoke-direct {v6, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 230
    invoke-virtual {v3, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBlockedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 231
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_104
    const/4 p1, 0x6

    if-lt v5, p1, :cond_10f

    .line 234
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_124

    .line 237
    :cond_10f
    iget-object p0, p0, Lcom/android/server/wifi/SoftApBackupRestore;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    .line 238
    invoke-virtual {p0}, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->retrieveData()Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    move-result-object p0

    if-nez p0, :cond_11d

    .line 240
    const-string p0, "No migration data present"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_124

    .line 242
    :cond_11d
    invoke-virtual {p0}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isSoftApTimeoutEnabled()Z

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    :goto_124
    if-lt v5, v7, :cond_15d

    .line 245
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_15d

    .line 246
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBridgedModeOpportunisticShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 247
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 248
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 249
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1, p0}, Landroid/util/SparseIntArray;-><init>(I)V

    :goto_143
    if-ge v8, p0, :cond_153

    .line 251
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    invoke-virtual {p1, v0, v5}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_143

    .line 253
    :cond_153
    invoke-virtual {v3, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 254
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setIeee80211axEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 256
    :cond_15d
    invoke-virtual {v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 168
    :cond_162
    new-instance p0, Lcom/android/wifi/x/android/util/BackupUtils$BadVersionException;

    const-string p1, "Unknown Backup Serialization Version"

    invoke-direct {p0, p1}, Lcom/android/wifi/x/android/util/BackupUtils$BadVersionException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_16a
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_16a} :catch_6a
    .catch Lcom/android/wifi/x/android/util/BackupUtils$BadVersionException; {:try_start_11 .. :try_end_16a} :catch_6a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_16a} :catch_6a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_16a} :catch_6a

    .line 259
    :goto_16a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid backup data received, Exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 158
    :cond_17c
    :goto_17c
    const-string p0, "Invalid backup data received"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method
