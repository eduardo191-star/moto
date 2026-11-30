.class public Lcom/android/server/wifi/WifiSettingsBackupRestore;
.super Ljava/lang/Object;
.source "WifiSettingsBackupRestore.java"


# instance fields
.field private mRestoreSettingsMap:Ljava/util/Map;

.field private mVerboseLoggingEnabled:Z

.field private mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 7

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mRestoreSettingsMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mVerboseLoggingEnabled:Z

    .line 55
    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 56
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->getAllKeys()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_17
    if-ge v0, v1, :cond_29

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    check-cast v2, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 57
    iget-object v3, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mRestoreSettingsMap:Ljava/util/Map;

    iget-object v4, v2, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_29
    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 133
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public restoreSettingsFromBackupData(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 8

    .line 97
    const-string v0, "WifiSettingsBackupRestore"

    if-nez p1, :cond_a

    .line 98
    const-string p0, "Invalid backup data received"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 102
    :cond_a
    :try_start_a
    const-string v1, "Settings"

    add-int/lit8 v2, p2, 0x1

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V

    add-int/lit8 p2, p2, 0x2

    .line 105
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->deserializeSettingsData(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_8d

    .line 107
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 108
    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mRestoreSettingsMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2
    :try_end_33
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_33} :catch_5a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_33} :catch_5a
    .catch Ljava/lang/ClassCastException; {:try_start_a .. :try_end_33} :catch_5a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_33} :catch_5a

    const-string v3, " with value: "

    if-eqz v2, :cond_6e

    .line 109
    :try_start_37
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_5c

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Restored Settings: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 110
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5c

    :catch_5a
    move-exception p0

    goto :goto_8e

    .line 113
    :cond_5c
    :goto_5c
    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-object v3, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mRestoreSettingsMap:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 114
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 113
    invoke-virtual {v2, v3, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    goto :goto_21

    .line 116
    :cond_6e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpcected Settings found: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_37 .. :try_end_8c} :catch_5a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_8c} :catch_5a
    .catch Ljava/lang/ClassCastException; {:try_start_37 .. :try_end_8c} :catch_5a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_8c} :catch_5a

    goto :goto_21

    :cond_8d
    return-void

    .line 123
    :goto_8e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Error parsing the backup data: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public retrieveBackupDataFromSettingsConfigStore(Lorg/xmlpull/v1/XmlSerializer;Ljava/io/ByteArrayOutputStream;)V
    .registers 9

    .line 67
    const-string v0, "Settings"

    const-string v1, "WifiSettingsSection"

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 69
    :try_start_9
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 71
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 72
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 76
    iget-object p2, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->getAllBackupRestoreKeys()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_22
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 77
    iget-object v4, v3, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/WifiSettingsBackupRestore;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-virtual {v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    .line 79
    :cond_3a
    const-string p0, "Values"

    invoke-static {p1, p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 82
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 84
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    :try_end_45
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9 .. :try_end_45} :catch_46
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_45} :catch_46

    return-void

    :catch_46
    move-exception p0

    .line 86
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Error retrieving the backup data: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiSettingsBackupRestore"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
