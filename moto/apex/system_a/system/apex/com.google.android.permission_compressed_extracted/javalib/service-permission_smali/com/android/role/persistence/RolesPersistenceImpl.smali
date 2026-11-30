.class public Lcom/android/role/persistence/RolesPersistenceImpl;
.super Ljava/lang/Object;
.source "RolesPersistenceImpl.java"

# interfaces
.implements Lcom/android/role/persistence/RolesPersistence;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/role/persistence/RolesPersistenceImpl$Injector;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RolesPersistenceImpl"


# instance fields
.field private final mInjector:Lcom/android/role/persistence/RolesPersistenceImpl$Injector;


# direct methods
.method public static synthetic $r8$lambda$THULNVSBRg2pnry9LcQoYzCQjrM(Ljava/io/File;)V
    .registers 2

    .line 83
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 84
    invoke-static {p0}, Lcom/android/server/security/FileIntegrity;->setUpFsVerity(Ljava/io/File;)V

    :cond_9
    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 82
    new-instance v0, Lcom/android/role/persistence/RolesPersistenceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/role/persistence/RolesPersistenceImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/role/persistence/RolesPersistenceImpl;-><init>(Lcom/android/role/persistence/RolesPersistenceImpl$Injector;)V

    return-void
.end method

.method constructor <init>(Lcom/android/role/persistence/RolesPersistenceImpl$Injector;)V
    .registers 2

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/android/role/persistence/RolesPersistenceImpl;->mInjector:Lcom/android/role/persistence/RolesPersistenceImpl$Injector;

    return-void
.end method

.method static getFile(Landroid/os/UserHandle;)Ljava/io/File;
    .registers 3

    .line 301
    const-string v0, "com.android.permission"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 302
    invoke-virtual {v0, p0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDirForUser(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    .line 303
    new-instance v0, Ljava/io/File;

    const-string v1, "roles.xml"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;
    .registers 3

    .line 308
    const-string v0, "com.android.permission"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 309
    invoke-virtual {v0, p0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDirForUser(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    .line 310
    new-instance v0, Ljava/io/File;

    const-string v1, "roles.xml.reservecopy"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static parseRoleHolders(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Set;
    .registers 7

    .line 186
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 189
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 190
    :cond_b
    :goto_b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_37

    .line 191
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    if-ge v4, v1, :cond_1a

    const/4 v5, 0x3

    if-eq v3, v5, :cond_37

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 196
    :cond_20
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "holder"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    const/4 v3, 0x0

    .line 197
    const-string v4, "name"

    invoke-interface {p0, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 198
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_37
    return-object v0
.end method

.method private static parseRoles(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/role/persistence/RolesState;
    .registers 12

    .line 143
    const-string v0, "version"

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 144
    const-string v0, "packagesHash"

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 146
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 147
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 148
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 151
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 152
    :cond_26
    :goto_26
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    if-eq v8, v2, :cond_77

    .line 153
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    if-ge v9, v0, :cond_35

    const/4 v10, 0x3

    if-eq v8, v10, :cond_77

    :cond_35
    if-gt v9, v0, :cond_26

    const/4 v9, 0x2

    if-eq v8, v9, :cond_3b

    goto :goto_26

    .line 158
    :cond_3b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "role"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_26

    .line 159
    const-string v8, "name"

    invoke-interface {p0, v1, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 160
    const-string v9, "fallbackEnabled"

    invoke-interface {p0, v1, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 161
    invoke-static {v9}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5c

    .line 162
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 165
    :cond_5c
    const-string v9, "activeUserId"

    invoke-interface {p0, v1, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_6f

    .line 167
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    :cond_6f
    invoke-static {p0}, Lcom/android/role/persistence/RolesPersistenceImpl;->parseRoleHolders(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Set;

    move-result-object v9

    .line 171
    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26

    .line 176
    :cond_77
    new-instance v2, Lcom/android/role/persistence/RolesState;

    invoke-direct/range {v2 .. v7}, Lcom/android/role/persistence/RolesState;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    return-object v2
.end method

.method private static parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/role/persistence/RolesState;
    .registers 6

    .line 126
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 127
    :cond_6
    :goto_6
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    if-eq v2, v1, :cond_2c

    .line 128
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-ge v3, v0, :cond_15

    const/4 v4, 0x3

    if-eq v2, v4, :cond_2c

    :cond_15
    if-gt v3, v0, :cond_6

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1b

    goto :goto_6

    .line 133
    :cond_1b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "roles"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 134
    invoke-static {p0}, Lcom/android/role/persistence/RolesPersistenceImpl;->parseRoles(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/role/persistence/RolesState;

    move-result-object p0

    return-object p0

    .line 137
    :cond_2c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Missing <roles> in roles.xml"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static serializeRoleHolders(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Set;)V
    .registers 6

    .line 285
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    .line 286
    const-string v2, "holder"

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 287
    const-string v3, "name"

    invoke-interface {p0, v1, v3, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 288
    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_4

    :cond_1f
    return-void
.end method

.method private static serializeRoles(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/role/persistence/RolesState;)V
    .registers 12

    const/4 v0, 0x0

    .line 250
    const-string v1, "roles"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 252
    invoke-virtual {p1}, Lcom/android/role/persistence/RolesState;->getVersion()I

    move-result v2

    .line 253
    const-string v3, "version"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 254
    invoke-virtual {p1}, Lcom/android/role/persistence/RolesState;->getPackagesHash()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 256
    const-string v3, "packagesHash"

    invoke-interface {p0, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 259
    :cond_1e
    invoke-virtual {p1}, Lcom/android/role/persistence/RolesState;->getFallbackEnabledRoles()Ljava/util/Set;

    move-result-object v2

    .line 260
    invoke-virtual {p1}, Lcom/android/role/persistence/RolesState;->getActiveUserIds()Ljava/util/Map;

    move-result-object v3

    .line 261
    invoke-virtual {p1}, Lcom/android/role/persistence/RolesState;->getRoles()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_32
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 262
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 263
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 264
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 266
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 268
    const-string v8, "role"

    invoke-interface {p0, v0, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 269
    const-string v9, "name"

    invoke-interface {p0, v0, v9, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 270
    const-string v5, "fallbackEnabled"

    .line 271
    invoke-static {v6}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v6

    .line 270
    invoke-interface {p0, v0, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    if-eqz v7, :cond_76

    .line 274
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 273
    const-string v6, "activeUserId"

    invoke-interface {p0, v0, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 276
    :cond_76
    invoke-static {p0, v4}, Lcom/android/role/persistence/RolesPersistenceImpl;->serializeRoleHolders(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Set;)V

    .line 277
    invoke-interface {p0, v0, v8}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_32

    .line 280
    :cond_7d
    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public deleteForUser(Landroid/os/UserHandle;)V
    .registers 2

    .line 294
    invoke-static {p1}, Lcom/android/role/persistence/RolesPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 295
    invoke-static {p1}, Lcom/android/role/persistence/RolesPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public readForUser(Landroid/os/UserHandle;)Lcom/android/role/persistence/RolesState;
    .registers 7

    .line 97
    invoke-static {p1}, Lcom/android/role/persistence/RolesPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    .line 98
    :try_start_5
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v1
    :try_end_e
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_e} :catch_95
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e} :catch_1f

    .line 99
    :try_start_e
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 100
    invoke-interface {v2, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 101
    invoke-static {v2}, Lcom/android/role/persistence/RolesPersistenceImpl;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/role/persistence/RolesState;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_22

    if-eqz v1, :cond_21

    .line 102
    :try_start_1b
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1e
    .catch Ljava/io/FileNotFoundException; {:try_start_1b .. :try_end_1e} :catch_95
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1e} :catch_1f

    return-object v2

    :catch_1f
    move-exception v1

    goto :goto_2e

    :cond_21
    return-object v2

    :catchall_22
    move-exception v2

    if-eqz v1, :cond_2d

    .line 98
    :try_start_25
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v1

    :try_start_2a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2d
    :goto_2d
    throw v2
    :try_end_2e
    .catch Ljava/io/FileNotFoundException; {:try_start_2a .. :try_end_2e} :catch_95
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2e} :catch_1f

    .line 106
    :goto_2e
    invoke-static {p1}, Lcom/android/role/persistence/RolesPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p1

    .line 107
    sget-object v2, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Reading from reserve copy: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    :try_start_45
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v2}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_4e} :catch_5f

    .line 109
    :try_start_4e
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 110
    invoke-interface {v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 111
    invoke-static {v3}, Lcom/android/role/persistence/RolesPersistenceImpl;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/role/persistence/RolesState;

    move-result-object v0
    :try_end_59
    .catchall {:try_start_4e .. :try_end_59} :catchall_62

    if-eqz v2, :cond_61

    .line 112
    :try_start_5b
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_5f

    goto :goto_61

    :catch_5f
    move-exception v0

    goto :goto_6e

    :cond_61
    :goto_61
    return-object v0

    :catchall_62
    move-exception v0

    if-eqz v2, :cond_6d

    .line 108
    :try_start_65
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v2

    :try_start_6a
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6d
    :goto_6d
    throw v0
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_6e} :catch_5f

    .line 113
    :goto_6e
    sget-object v2, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to read reserve copy: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to read roles.xml: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 103
    :catch_95
    sget-object p0, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    const-string p1, "roles.xml not found"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public writeForUser(Lcom/android/role/persistence/RolesState;Landroid/os/UserHandle;)V
    .registers 11

    .line 206
    const-string v0, "Failed to write roles.xml, restoring backup: "

    invoke-static {p2}, Lcom/android/role/persistence/RolesPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v1

    .line 207
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 v3, 0x0

    .line 210
    :try_start_c
    invoke-virtual {v2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v4
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10} :catch_9c
    .catchall {:try_start_c .. :try_end_10} :catchall_9a

    .line 212
    :try_start_10
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v5

    .line 213
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 214
    const-string v6, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v7, 0x1

    invoke-interface {v5, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 215
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v5, v3, v6}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 217
    invoke-static {v5, p1}, Lcom/android/role/persistence/RolesPersistenceImpl;->serializeRoles(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/role/persistence/RolesState;)V

    .line 219
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 220
    invoke-virtual {v2, v4}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_31} :catch_97
    .catchall {:try_start_10 .. :try_end_31} :catchall_94

    .line 227
    invoke-static {v4}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 230
    invoke-static {p2}, Lcom/android/role/persistence/RolesPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 232
    :try_start_3b
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_40} :catch_56

    .line 233
    :try_start_40
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_45
    .catchall {:try_start_40 .. :try_end_45} :catchall_58

    .line 234
    :try_start_45
    invoke-static {p2, v0}, Landroid/os/FileUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 235
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_4f
    .catchall {:try_start_45 .. :try_end_4f} :catchall_5a

    .line 236
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_58

    :try_start_52
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_55} :catch_56

    goto :goto_80

    :catch_56
    move-exception p2

    goto :goto_6d

    :catchall_58
    move-exception v0

    goto :goto_64

    :catchall_5a
    move-exception v2

    .line 232
    :try_start_5b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    goto :goto_63

    :catchall_5f
    move-exception v0

    :try_start_60
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_63
    throw v2
    :try_end_64
    .catchall {:try_start_60 .. :try_end_64} :catchall_58

    :goto_64
    :try_start_64
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception p2

    :try_start_69
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw v0
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6d} :catch_56

    .line 237
    :goto_6d
    sget-object v0, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to write reserve copy: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 241
    :goto_80
    :try_start_80
    iget-object p2, p0, Lcom/android/role/persistence/RolesPersistenceImpl;->mInjector:Lcom/android/role/persistence/RolesPersistenceImpl$Injector;

    invoke-interface {p2, v1}, Lcom/android/role/persistence/RolesPersistenceImpl$Injector;->enableFsVerity(Ljava/io/File;)V

    .line 242
    iget-object p0, p0, Lcom/android/role/persistence/RolesPersistenceImpl;->mInjector:Lcom/android/role/persistence/RolesPersistenceImpl$Injector;

    invoke-interface {p0, p1}, Lcom/android/role/persistence/RolesPersistenceImpl$Injector;->enableFsVerity(Ljava/io/File;)V
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_8a} :catch_8b

    goto :goto_93

    :catch_8b
    move-exception p0

    .line 244
    sget-object p1, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Failed to verity-protect roles"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_93
    return-void

    :catchall_94
    move-exception p0

    move-object v3, v4

    goto :goto_b5

    :catch_97
    move-exception p0

    move-object v3, v4

    goto :goto_9d

    :catchall_9a
    move-exception p0

    goto :goto_b5

    :catch_9c
    move-exception p0

    .line 222
    :goto_9d
    :try_start_9d
    sget-object p1, Lcom/android/role/persistence/RolesPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 224
    invoke-virtual {v2, v3}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_b1
    .catchall {:try_start_9d .. :try_end_b1} :catchall_9a

    .line 227
    invoke-static {v3}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :goto_b5
    invoke-static {v3}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 228
    throw p0
.end method
