.class public Lcom/android/server/wifi/BackupRestoreController;
.super Ljava/lang/Object;
.source "BackupRestoreController.java"


# static fields
.field private static final FORMATTER:Ljava/text/SimpleDateFormat;


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mDebugLastBackupDataRestored:[B

.field private mDebugLastBackupDataRetrieved:[B

.field private mLastBackupDataRestoredTimestamp:J

.field private mLastBackupDataRetrievedTimestamp:J

.field private mVerboseLoggingEnabled:Z

.field private final mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 49
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/BackupRestoreController;->FORMATTER:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiSettingsBackupRestore;Lcom/android/server/wifi/Clock;)V
    .registers 5

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/android/server/wifi/BackupRestoreController;->mVerboseLoggingEnabled:Z

    const-wide/16 v0, 0x0

    .line 60
    iput-wide v0, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRetrievedTimestamp:J

    .line 62
    iput-wide v0, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRestoredTimestamp:J

    .line 66
    iput-object p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

    .line 67
    iput-object p2, p0, Lcom/android/server/wifi/BackupRestoreController;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private createLogFromBackupData([B)Ljava/lang/String;
    .registers 6

    .line 182
    const-string p0, "\n"

    if-eqz p1, :cond_40

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 185
    :try_start_9
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 186
    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_27

    aget-object v3, p1, v2

    .line 187
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 189
    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_9 .. :try_end_2b} :catch_2c

    return-object p0

    :catch_2c
    move-exception p0

    .line 191
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "fail to create log from backup data. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BackupRestoreController"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_40
    const-string p0, ""

    return-object p0
.end method

.method private distpatchBackupData(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 5

    .line 99
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "WifiSettingsSection"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 104
    const-string p0, "unknown tag: (backed up from newer version?)"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "BackupRestoreController"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 101
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/BackupRestoreController;->mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

    invoke-virtual {p0, p2, p3}, Lcom/android/server/wifi/WifiSettingsBackupRestore;->restoreSettingsFromBackupData(Lorg/xmlpull/v1/XmlPullParser;I)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    .line 163
    const-string p1, "Dump of BackupRestoreController"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRetrieved:[B

    if-eqz p1, :cond_20

    .line 165
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last backup data retrieved: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRetrieved:[B

    .line 166
    invoke-direct {p0, p3}, Lcom/android/server/wifi/BackupRestoreController;->createLogFromBackupData([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 169
    :cond_20
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mLastBackupDataRetrievedTimestamp: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    iget-wide v0, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRetrievedTimestamp:J

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    const-string v0, "N/A"

    if-eqz p3, :cond_3f

    .line 171
    sget-object p3, Lcom/android/server/wifi/BackupRestoreController;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    iget-wide v4, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRetrievedTimestamp:J

    invoke-direct {v1, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p3, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p3

    goto :goto_40

    :cond_3f
    move-object p3, v0

    :goto_40
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 169
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 172
    iget-object p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRestored:[B

    if-eqz p1, :cond_65

    .line 173
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last backup data restored: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRestored:[B

    .line 174
    invoke-direct {p0, p3}, Lcom/android/server/wifi/BackupRestoreController;->createLogFromBackupData([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 173
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 176
    :cond_65
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mLastBackupDataRestoredTimestamp: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 177
    iget-wide v4, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRestoredTimestamp:J

    cmp-long p3, v4, v2

    if-eqz p3, :cond_7f

    .line 178
    sget-object p3, Lcom/android/server/wifi/BackupRestoreController;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRestoredTimestamp:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p3, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    :cond_7f
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 176
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 152
    iput-boolean p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public parserBackupDataAndDispatch([B)V
    .registers 8

    .line 114
    const-string v0, "BackupRestoreController"

    if-eqz p1, :cond_77

    array-length v1, p1

    if-nez v1, :cond_8

    goto :goto_77

    .line 118
    :cond_8
    iget-boolean v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_e

    .line 119
    iput-object p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRestored:[B

    .line 122
    :cond_e
    :try_start_e
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    .line 123
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 124
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 126
    const-string p1, "WifiSettingsBackupData"

    invoke-static {v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoDocumentStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 127
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p1

    const/4 v2, 0x1

    .line 128
    new-array v2, v2, [Ljava/lang/String;

    .line 129
    :goto_2c
    invoke-static {v1, v2, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result v3
    :try_end_30
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_30} :catch_5a
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_30} :catch_5a

    if-eqz v3, :cond_5c

    const/4 v3, 0x0

    .line 131
    :try_start_33
    aget-object v4, v2, v3

    if-eqz v4, :cond_3b

    .line 134
    invoke-direct {p0, v4, v1, p1}, Lcom/android/server/wifi/BackupRestoreController;->distpatchBackupData(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;I)V

    goto :goto_2c

    .line 132
    :cond_3b
    new-instance v4, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v5, "Missing value name"

    invoke-direct {v4, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_43
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_33 .. :try_end_43} :catch_43
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_43} :catch_43

    .line 136
    :catch_43
    :try_start_43
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error to parser tag: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v2, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :catch_5a
    move-exception p0

    goto :goto_65

    .line 139
    :cond_5c
    iget-object p1, p0, Lcom/android/server/wifi/BackupRestoreController;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRestoredTimestamp:J
    :try_end_64
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_43 .. :try_end_64} :catch_5a
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_64} :catch_5a

    goto :goto_76

    .line 141
    :goto_65
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Error :"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_76
    return-void

    .line 115
    :cond_77
    :goto_77
    const-string p0, "Invalid backup data received"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public retrieveBackupData()[B
    .registers 5

    .line 77
    const-string v0, "WifiSettingsBackupData"

    :try_start_2
    new-instance v1, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;

    invoke-direct {v1}, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;-><init>()V

    .line 78
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 79
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 80
    invoke-static {v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 82
    iget-object v3, p0, Lcom/android/server/wifi/BackupRestoreController;->mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

    invoke-virtual {v3, v1, v2}, Lcom/android/server/wifi/WifiSettingsBackupRestore;->retrieveBackupDataFromSettingsConfigStore(Lorg/xmlpull/v1/XmlSerializer;Ljava/io/ByteArrayOutputStream;)V

    .line 84
    invoke-static {v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 86
    iget-boolean v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_2a

    .line 87
    iput-object v0, p0, Lcom/android/server/wifi/BackupRestoreController;->mDebugLastBackupDataRetrieved:[B

    .line 89
    :cond_2a
    iget-object v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/BackupRestoreController;->mLastBackupDataRetrievedTimestamp:J
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_32} :catch_33

    return-object v0

    :catch_33
    move-exception p0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error retrieving the backup data: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BackupRestoreController"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 94
    new-array p0, p0, [B

    return-object p0
.end method
