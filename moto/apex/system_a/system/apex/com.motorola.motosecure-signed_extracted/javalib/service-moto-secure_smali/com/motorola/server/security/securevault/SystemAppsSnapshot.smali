.class public Lcom/motorola/server/security/securevault/SystemAppsSnapshot;
.super Ljava/lang/Object;
.source "SystemAppsSnapshot.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SystemAppsSnapshot"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->mContext:Landroid/content/Context;

    return-void
.end method

.method private closeQuietly(Ljava/lang/AutoCloseable;)V
    .registers 3

    if-eqz p1, :cond_e

    .line 183
    :try_start_2
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_5} :catch_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_e

    goto :goto_e

    :catch_6
    move-exception p0

    .line 185
    sget-object p1, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v0, "Exception trying to close file"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_e
    :cond_e
    :goto_e
    return-void
.end method

.method private getFolder()Ljava/io/File;
    .registers 3

    .line 176
    invoke-static {}, Lcom/android/server/SystemServiceManager;->ensureSystemDir()Ljava/io/File;

    move-result-object p0

    .line 177
    new-instance v0, Ljava/io/File;

    const-string v1, "system_apps"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private getSystemAppsFile()Ljava/io/File;
    .registers 3

    .line 172
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->getFolder()Ljava/io/File;

    move-result-object p0

    const-string v1, "vault_system_apps.xml"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private readSystemApps(Ljava/io/File;)Ljava/util/Set;
    .registers 12

    .line 126
    const-string v0, "Exception trying to read the system apps"

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 128
    :try_start_7
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_b} :catch_a3

    if-nez v2, :cond_e

    return-object v1

    .line 136
    :cond_e
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    .line 138
    :try_start_14
    invoke-virtual {v2}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_18} :catch_93
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_14 .. :try_end_18} :catch_88
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_18} :catch_7e
    .catchall {:try_start_14 .. :try_end_18} :catchall_7a

    .line 140
    :try_start_18
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 141
    invoke-interface {v3, v2, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 142
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 145
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    .line 146
    :cond_26
    :goto_26
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_73

    const/4 v6, 0x3

    if-ne v5, v6, :cond_40

    .line 147
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v7

    if-le v7, v4, :cond_73

    goto :goto_40

    :catchall_37
    move-exception p1

    goto/16 :goto_9f

    :catch_3a
    move-exception p1

    goto :goto_82

    :catch_3c
    move-exception p1

    goto :goto_8b

    :catch_3e
    move-exception p1

    goto :goto_96

    :cond_40
    :goto_40
    if-eq v5, v6, :cond_26

    const/4 v6, 0x4

    if-ne v5, v6, :cond_46

    goto :goto_26

    .line 151
    :cond_46
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 152
    const-string v6, "item"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5c

    .line 153
    const-string v5, "value"

    invoke-interface {v3, p1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 155
    :cond_5c
    sget-object v6, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unknown tag: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 158
    :cond_73
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_76} :catch_3e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_18 .. :try_end_76} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_76} :catch_3a
    .catchall {:try_start_18 .. :try_end_76} :catchall_37

    .line 166
    :goto_76
    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->closeQuietly(Ljava/lang/AutoCloseable;)V

    goto :goto_9e

    :catchall_7a
    move-exception v0

    move-object v2, p1

    move-object p1, v0

    goto :goto_9f

    :catch_7e
    move-exception v2

    move-object v9, v2

    move-object v2, p1

    move-object p1, v9

    .line 164
    :goto_82
    :try_start_82
    sget-object v3, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    invoke-static {v3, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_76

    :catch_88
    move-exception v0

    move-object v2, p1

    move-object p1, v0

    .line 162
    :goto_8b
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v3, "XmlPullParserException trying to read the system apps"

    invoke-static {v0, v3, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_76

    :catch_93
    move-exception v0

    move-object v2, p1

    move-object p1, v0

    .line 160
    :goto_96
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v3, "IOException trying to read the system apps"

    invoke-static {v0, v3, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9d
    .catchall {:try_start_82 .. :try_end_9d} :catchall_37

    goto :goto_76

    :goto_9e
    return-object v1

    .line 166
    :goto_9f
    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 167
    throw p1

    :catch_a3
    move-exception p0

    .line 132
    sget-object p1, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private declared-synchronized writeSystemApps(Ljava/util/Set;Ljava/io/File;)V
    .registers 8

    monitor-enter p0

    if-eqz p1, :cond_68

    .line 95
    :try_start_3
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_66
    .catchall {:try_start_3 .. :try_end_7} :catchall_48

    if-eqz v0, :cond_a

    goto :goto_68

    .line 104
    :cond_a
    :try_start_a
    new-instance v0, Landroid/util/AtomicFile;

    invoke-direct {v0, p2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_48

    const/4 p2, 0x0

    .line 106
    :try_start_10
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_14} :catch_59
    .catchall {:try_start_10 .. :try_end_14} :catchall_48

    .line 107
    :try_start_14
    new-instance v2, Lcom/android/internal/util/FastXmlSerializer;

    invoke-direct {v2}, Lcom/android/internal/util/FastXmlSerializer;-><init>()V

    .line 108
    const-string v3, "utf-8"

    invoke-interface {v2, v1, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 109
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 110
    const-string v3, "system-apps"

    invoke-interface {v2, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 111
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 112
    const-string v4, "item"

    invoke-interface {v2, p2, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 113
    const-string v4, "value"

    invoke-interface {v2, p2, v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 114
    const-string v3, "item"

    invoke-interface {v2, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_2c

    :catchall_48
    move-exception p1

    goto :goto_76

    :catch_4a
    move-exception p1

    move-object p2, v1

    goto :goto_5a

    .line 116
    :cond_4d
    const-string p1, "system-apps"

    invoke-interface {v2, p2, p1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 117
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 118
    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_58} :catch_4a
    .catchall {:try_start_14 .. :try_end_58} :catchall_48

    goto :goto_64

    :catch_59
    move-exception p1

    .line 120
    :goto_5a
    :try_start_5a
    invoke-virtual {v0, p2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 121
    sget-object p2, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v0, "IOException trying to write the system apps"

    invoke-static {p2, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_64
    .catchall {:try_start_5a .. :try_end_64} :catchall_48

    .line 123
    :goto_64
    monitor-exit p0

    return-void

    :catch_66
    move-exception p1

    goto :goto_6d

    .line 96
    :cond_68
    :goto_68
    :try_start_68
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6b} :catch_66
    .catchall {:try_start_68 .. :try_end_6b} :catchall_48

    .line 97
    monitor-exit p0

    return-void

    .line 100
    :goto_6d
    :try_start_6d
    sget-object p2, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v0, "Exception trying to delete system apps file"

    invoke-static {p2, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_48

    .line 101
    monitor-exit p0

    return-void

    :goto_76
    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public getSnapshot()Ljava/util/Set;
    .registers 3

    .line 62
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "getSnapshot"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :try_start_7
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->getSystemAppsFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->readSystemApps(Ljava/io/File;)Ljava/util/Set;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    move-exception p0

    .line 66
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "getSnapshot "

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public hasSnapshot()Z
    .registers 3

    .line 49
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "hasSnapshot"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    :try_start_7
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->getSystemAppsFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_f} :catch_10

    return p0

    :catch_10
    move-exception p0

    .line 53
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "hasSnapshot "

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public declared-synchronized takeNewSnapshot(Landroid/content/pm/PackageManager;)V
    .registers 4

    monitor-enter p0

    .line 75
    :try_start_1
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "takeNewSnapshot"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_1b

    .line 77
    :try_start_8
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->getSystemAppsFile()Ljava/io/File;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 79
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getInstalledSystemApps(Landroid/content/pm/PackageManager;)Ljava/util/Set;

    move-result-object p1

    .line 80
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->writeSystemApps(Ljava/util/Set;Ljava/io/File;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_1a} :catch_1d
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1b

    goto :goto_25

    :catchall_1b
    move-exception p1

    goto :goto_27

    :catch_1d
    move-exception p1

    .line 82
    :try_start_1e
    sget-object v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->TAG:Ljava/lang/String;

    const-string v1, "takeNewSnapshot "

    invoke-static {v0, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_25
    .catchall {:try_start_1e .. :try_end_25} :catchall_1b

    .line 84
    :goto_25
    monitor-exit p0

    return-void

    :goto_27
    monitor-exit p0

    throw p1
.end method
