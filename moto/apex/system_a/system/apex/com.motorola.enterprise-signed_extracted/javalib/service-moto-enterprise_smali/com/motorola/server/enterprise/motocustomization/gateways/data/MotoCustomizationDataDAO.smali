.class public Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;
.super Ljava/lang/Object;
.source "MotoCustomizationDataDAO.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "MotoCustomizationDataDAO"

.field private static final lock:Ljava/util/concurrent/locks/Lock;


# instance fields
.field public final mUserData:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->mUserData:Landroid/util/SparseArray;

    return-void
.end method

.method private getPolicyFileDirectory(I)Ljava/io/File;
    .registers 2

    if-nez p1, :cond_a

    .line 164
    new-instance p0, Ljava/io/File;

    const-string p1, "/data/system/"

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_e

    .line 165
    :cond_a
    invoke-static {p1}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object p0

    :goto_e
    return-object p0
.end method

.method private loadSettingsLocked(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;I)V
    .registers 8

    .line 63
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1e

    .line 64
    sget-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadSettingsLocked() - mProtectedPackages: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getProtectedPackages()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :cond_1e
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;

    move-result-object p2

    .line 67
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->chooseForRead()Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    .line 70
    :try_start_27
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2c
    .catch Ljava/io/FileNotFoundException; {:try_start_27 .. :try_end_2c} :catch_8b
    .catch Ljava/lang/NullPointerException; {:try_start_27 .. :try_end_2c} :catch_74
    .catch Ljava/lang/NumberFormatException; {:try_start_27 .. :try_end_2c} :catch_74
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_27 .. :try_end_2c} :catch_74
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2c} :catch_74
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_27 .. :try_end_2c} :catch_74

    .line 71
    :try_start_2c
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 72
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 74
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    :goto_3d
    const/4 v3, 0x1

    if-eq v2, v3, :cond_8c

    .line 76
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    if-eq v2, v4, :cond_48

    goto :goto_53

    .line 79
    :cond_48
    const-string v2, "customization"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 80
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->parseCustomizationTagAttributes(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)V

    .line 91
    :goto_53
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_3d

    :catch_58
    move-exception p0

    move-object v0, v1

    goto :goto_75

    :catch_5b
    move-object v0, v1

    goto :goto_8b

    .line 82
    :cond_5d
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
    :try_end_74
    .catch Ljava/io/FileNotFoundException; {:try_start_2c .. :try_end_74} :catch_5b
    .catch Ljava/lang/NullPointerException; {:try_start_2c .. :try_end_74} :catch_58
    .catch Ljava/lang/NumberFormatException; {:try_start_2c .. :try_end_74} :catch_58
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2c .. :try_end_74} :catch_58
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_74} :catch_58
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2c .. :try_end_74} :catch_58

    :catch_74
    move-exception p0

    .line 97
    :goto_75
    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed parsing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_8b
    :goto_8b
    move-object v1, v0

    :cond_8c
    if-eqz v1, :cond_91

    .line 101
    :try_start_8e
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8e .. :try_end_91} :catch_91

    :catch_91
    :cond_91
    return-void
.end method

.method private makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;
    .registers 5

    .line 169
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->getPolicyFileDirectory(I)Ljava/io/File;

    move-result-object p0

    const-string p1, "moto_device_customization.xml"

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 174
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

.method private parseCustomizationTagAttributes(Lorg/xmlpull/v1/XmlPullParser;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)V
    .registers 5

    .line 51
    const-string p0, "protected-packages"

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 53
    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->setProtectedPackages(Ljava/lang/String;)V

    .line 56
    :cond_10
    const-string p0, "shutdown-logo"

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 57
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_23

    .line 58
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p2, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->setCustomShutdownLogoState(Z)V

    :cond_23
    return-void
.end method


# virtual methods
.method public getUserData()Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;
    .registers 2

    .line 182
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 183
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->getUserData(I)Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    move-result-object p0

    return-object p0
.end method

.method public getUserData(I)Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;
    .registers 6

    .line 188
    sget-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 190
    :try_start_5
    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->mUserData:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    if-nez v1, :cond_45

    .line 192
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;-><init>(I)V

    .line 193
    iget-object v2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->mUserData:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 194
    invoke-direct {p0, v1, p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->loadSettingsLocked(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;I)V

    .line 195
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_45

    .line 196
    sget-object p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUserData to userId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has values: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 196
    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_43

    goto :goto_45

    :catchall_43
    move-exception p0

    goto :goto_49

    .line 202
    :cond_45
    :goto_45
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :goto_49
    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 203
    throw p0
.end method

.method public saveSettings(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)Z
    .registers 3

    .line 109
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 110
    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->saveSettings(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;I)Z

    move-result p0

    return p0
.end method

.method public saveSettings(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;I)Z
    .registers 10

    .line 114
    const-string v0, "customization"

    .line 115
    sget-object v1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 117
    :try_start_7
    sget-boolean v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v1, :cond_29

    .line 118
    sget-object v1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saveSettings() : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    :catchall_26
    move-exception p0

    goto/16 :goto_a1

    .line 120
    :cond_29
    :goto_29
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->makeJournaledFile(I)Lcom/android/internal/util/JournaledFile;

    move-result-object p2
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_26

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 123
    :try_start_2f
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->chooseForWrite()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_38} :catch_8b
    .catchall {:try_start_2f .. :try_end_38} :catchall_26

    .line 124
    :try_start_38
    new-instance v4, Lcom/android/internal/util/FastXmlSerializer;

    invoke-direct {v4}, Lcom/android/internal/util/FastXmlSerializer;-><init>()V

    .line 125
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 126
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v1, v5}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 128
    invoke-interface {v4, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 129
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getProtectedPackages()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_65

    .line 130
    const-string v5, "protected-packages"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getProtectedPackages()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v1, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_65

    :catch_62
    move-exception p0

    move-object v1, v3

    goto :goto_8c

    .line 132
    :cond_65
    :goto_65
    const-string v5, "shutdown-logo"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getCustomShutdownLogoState()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, v1, v5, p1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 133
    invoke-interface {v4, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 135
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 136
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 137
    invoke-static {v3}, Landroid/os/FileUtils;->sync(Ljava/io/FileOutputStream;)Z

    .line 138
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 139
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->commit()V

    .line 141
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->mUserData:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_89} :catch_62
    .catchall {:try_start_38 .. :try_end_89} :catchall_26

    const/4 v2, 0x1

    goto :goto_9b

    :catch_8b
    move-exception p0

    .line 146
    :goto_8c
    :try_start_8c
    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->LOG_TAG:Ljava/lang/String;

    const-string v0, "failed writing file"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_93
    .catchall {:try_start_8c .. :try_end_93} :catchall_26

    if-eqz v1, :cond_98

    .line 149
    :try_start_95
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_98} :catch_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_26

    .line 154
    :catch_98
    :cond_98
    :try_start_98
    invoke-virtual {p2}, Lcom/android/internal/util/JournaledFile;->rollback()V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_26

    .line 158
    :goto_9b
    sget-object p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :goto_a1
    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 159
    throw p0
.end method
