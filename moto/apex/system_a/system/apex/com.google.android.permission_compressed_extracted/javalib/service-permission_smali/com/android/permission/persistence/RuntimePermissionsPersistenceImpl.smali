.class public Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;
.super Ljava/lang/Object;
.source "RuntimePermissionsPersistenceImpl.java"

# interfaces
.implements Lcom/android/permission/persistence/RuntimePermissionsPersistence;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RuntimePermissionsPersistenceImpl"


# instance fields
.field private final mInjector:Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;


# direct methods
.method public static synthetic $r8$lambda$UttRlzRQpCN5koaFaB3D8dqERv4(Ljava/io/File;)V
    .registers 2

    .line 85
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 86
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

    .line 84
    new-instance v0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;-><init>(Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;)V

    return-void
.end method

.method constructor <init>(Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;)V
    .registers 2

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput-object p1, p0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->mInjector:Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;

    return-void
.end method

.method static getFile(Landroid/os/UserHandle;)Ljava/io/File;
    .registers 3

    .line 320
    const-string v0, "com.android.permission"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 321
    invoke-virtual {v0, p0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDirForUser(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    .line 322
    new-instance v0, Ljava/io/File;

    const-string v1, "runtime-permissions.xml"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;
    .registers 3

    .line 327
    const-string v0, "com.android.permission"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 328
    invoke-virtual {v0, p0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDirForUser(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    .line 329
    new-instance v0, Ljava/io/File;

    const-string v1, "runtime-permissions.xml.reservecopy"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static parsePermissions(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;
    .registers 8

    .line 190
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 194
    :cond_b
    :goto_b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_52

    .line 195
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    if-ge v4, v1, :cond_1a

    const/4 v5, 0x3

    if-eq v3, v5, :cond_52

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 200
    :cond_20
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "permission"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 201
    const-string v3, "name"

    const/4 v4, 0x0

    invoke-interface {p0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 202
    const-string v5, "granted"

    invoke-interface {p0, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 204
    const-string v6, "flags"

    invoke-interface {p0, v4, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 206
    new-instance v6, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;

    invoke-direct {v6, v3, v5, v4}, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;-><init>(Ljava/lang/String;ZI)V

    .line 208
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_52
    return-object v0
.end method

.method private static parseRuntimePermissions(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/permission/persistence/RuntimePermissionsState;
    .registers 11

    .line 147
    const-string v0, "version"

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 148
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_f

    :cond_e
    const/4 v0, -0x1

    .line 150
    :goto_f
    const-string v2, "fingerprint"

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 152
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 154
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 158
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 159
    :cond_25
    :goto_25
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    if-eq v7, v6, :cond_6c

    .line 160
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    if-ge v8, v5, :cond_34

    const/4 v9, 0x3

    if-eq v7, v9, :cond_6c

    :cond_34
    if-gt v8, v5, :cond_25

    const/4 v8, 0x2

    if-eq v7, v8, :cond_3a

    goto :goto_25

    .line 165
    :cond_3a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    const-string v8, "package"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "name"

    if-nez v8, :cond_60

    const-string v8, "shared-user"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_54

    goto :goto_25

    .line 174
    :cond_54
    invoke-interface {p0, v1, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 175
    invoke-static {p0}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->parsePermissions(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;

    move-result-object v8

    .line 177
    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_25

    .line 167
    :cond_60
    invoke-interface {p0, v1, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 168
    invoke-static {p0}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->parsePermissions(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;

    move-result-object v8

    .line 170
    invoke-interface {v3, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_25

    .line 183
    :cond_6c
    new-instance p0, Lcom/android/permission/persistence/RuntimePermissionsState;

    invoke-direct {p0, v0, v2, v3, v4}, Lcom/android/permission/persistence/RuntimePermissionsState;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    return-object p0
.end method

.method private static parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/permission/persistence/RuntimePermissionsState;
    .registers 6

    .line 129
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 130
    :cond_6
    :goto_6
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    if-eq v2, v1, :cond_2c

    .line 131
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

    .line 136
    :cond_1b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "runtime-permissions"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 137
    invoke-static {p0}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->parseRuntimePermissions(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/permission/persistence/RuntimePermissionsState;

    move-result-object p0

    return-object p0

    .line 140
    :cond_2c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Missing <runtime-permissions> in runtime-permissions.xml"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static serializePermissions(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 10

    .line 296
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_4b

    .line 298
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;

    const/4 v4, 0x0

    .line 300
    const-string v5, "permission"

    invoke-interface {p0, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 301
    const-string v6, "name"

    invoke-virtual {v3}, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v4, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 303
    invoke-virtual {v3}, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->isGranted()Z

    move-result v6

    if-eqz v6, :cond_2e

    invoke-virtual {v3}, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->getFlags()I

    move-result v6

    const/high16 v7, 0x10000

    and-int/2addr v6, v7

    if-nez v6, :cond_2e

    const/4 v6, 0x1

    goto :goto_2f

    :cond_2e
    move v6, v1

    .line 302
    :goto_2f
    invoke-static {v6}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v6

    const-string v7, "granted"

    invoke-interface {p0, v4, v7, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 306
    invoke-virtual {v3}, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->getFlags()I

    move-result v3

    .line 305
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    const-string v6, "flags"

    invoke-interface {p0, v4, v6, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 307
    invoke-interface {p0, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_4b
    return-void
.end method

.method private static serializeRuntimePermissions(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/permission/persistence/RuntimePermissionsState;)V
    .registers 9

    const/4 v0, 0x0

    .line 260
    const-string v1, "runtime-permissions"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 262
    invoke-virtual {p1}, Lcom/android/permission/persistence/RuntimePermissionsState;->getVersion()I

    move-result v2

    .line 263
    const-string v3, "version"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 264
    invoke-virtual {p1}, Lcom/android/permission/persistence/RuntimePermissionsState;->getFingerprint()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 266
    const-string v3, "fingerprint"

    invoke-interface {p0, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 270
    :cond_1e
    invoke-virtual {p1}, Lcom/android/permission/persistence/RuntimePermissionsState;->getPackagePermissions()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "name"

    if-eqz v3, :cond_53

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 271
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 272
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 274
    const-string v6, "package"

    invoke-interface {p0, v0, v6}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 275
    invoke-interface {p0, v0, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 276
    invoke-static {p0, v3}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->serializePermissions(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 277
    invoke-interface {p0, v0, v6}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_2a

    .line 281
    :cond_53
    invoke-virtual {p1}, Lcom/android/permission/persistence/RuntimePermissionsState;->getSharedUserPermissions()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 282
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 283
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 285
    const-string v5, "shared-user"

    invoke-interface {p0, v0, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 286
    invoke-interface {p0, v0, v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 287
    invoke-static {p0, v2}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->serializePermissions(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 288
    invoke-interface {p0, v0, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_5f

    .line 291
    :cond_86
    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public deleteForUser(Landroid/os/UserHandle;)V
    .registers 2

    .line 313
    invoke-static {p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 314
    invoke-static {p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public readForUser(Landroid/os/UserHandle;)Lcom/android/permission/persistence/RuntimePermissionsState;
    .registers 7

    .line 99
    invoke-static {p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    .line 100
    :try_start_5
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v1
    :try_end_e
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_e} :catch_95
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e} :catch_1f

    .line 101
    :try_start_e
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 102
    invoke-interface {v2, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 103
    invoke-static {v2}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/permission/persistence/RuntimePermissionsState;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_22

    if-eqz v1, :cond_21

    .line 104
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

    .line 100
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

    .line 108
    :goto_2e
    invoke-static {p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p1

    .line 109
    sget-object v2, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Reading from reserve copy: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    :try_start_45
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v2}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_4e} :catch_5f

    .line 111
    :try_start_4e
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 112
    invoke-interface {v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 113
    invoke-static {v3}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/permission/persistence/RuntimePermissionsState;

    move-result-object v0
    :try_end_59
    .catchall {:try_start_4e .. :try_end_59} :catchall_62

    if-eqz v2, :cond_61

    .line 114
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

    .line 110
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

    .line 115
    :goto_6e
    sget-object v2, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to read reserve copy: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to read runtime-permissions.xml: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 105
    :catch_95
    sget-object p0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    const-string p1, "runtime-permissions.xml not found"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public writeForUser(Lcom/android/permission/persistence/RuntimePermissionsState;Landroid/os/UserHandle;)V
    .registers 10

    .line 217
    const-string v0, "Failed to write runtime-permissions.xml, restoring backup: "

    invoke-static {p2}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v1

    .line 218
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 v3, 0x0

    .line 221
    :try_start_c
    invoke-virtual {v2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v4
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10} :catch_96
    .catchall {:try_start_c .. :try_end_10} :catchall_94

    .line 223
    :try_start_10
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v5

    .line 224
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 225
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v5, v3, v6}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 227
    invoke-static {v5, p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->serializeRuntimePermissions(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/permission/persistence/RuntimePermissionsState;)V

    .line 229
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 230
    invoke-virtual {v2, v4}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_2b} :catch_91
    .catchall {:try_start_10 .. :try_end_2b} :catchall_8e

    .line 237
    invoke-static {v4}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 240
    invoke-static {p2}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->getReserveCopyFile(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p1

    .line 241
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 242
    :try_start_35
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_3a} :catch_50

    .line 243
    :try_start_3a
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_52

    .line 244
    :try_start_3f
    invoke-static {p2, v0}, Landroid/os/FileUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 245
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_54

    .line 246
    :try_start_49
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_52

    :try_start_4c
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4f} :catch_50

    goto :goto_7a

    :catch_50
    move-exception p2

    goto :goto_67

    :catchall_52
    move-exception v0

    goto :goto_5e

    :catchall_54
    move-exception v2

    .line 242
    :try_start_55
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5d

    :catchall_59
    move-exception v0

    :try_start_5a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5d
    throw v2
    :try_end_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_52

    :goto_5e
    :try_start_5e
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    goto :goto_66

    :catchall_62
    move-exception p2

    :try_start_63
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_66
    throw v0
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_67} :catch_50

    .line 247
    :goto_67
    sget-object v0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to write reserve copy: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 251
    :goto_7a
    :try_start_7a
    iget-object p2, p0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->mInjector:Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;

    invoke-interface {p2, v1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;->enableFsVerity(Ljava/io/File;)V

    .line 252
    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->mInjector:Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;

    invoke-interface {p0, p1}, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl$Injector;->enableFsVerity(Ljava/io/File;)V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_84} :catch_85

    goto :goto_8d

    :catch_85
    move-exception p0

    .line 254
    sget-object p1, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Failed to verity-protect runtime-permissions"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_8d
    return-void

    :catchall_8e
    move-exception p0

    move-object v3, v4

    goto :goto_af

    :catch_91
    move-exception p0

    move-object v3, v4

    goto :goto_97

    :catchall_94
    move-exception p0

    goto :goto_af

    :catch_96
    move-exception p0

    .line 232
    :goto_97
    :try_start_97
    sget-object p1, Lcom/android/permission/persistence/RuntimePermissionsPersistenceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 234
    invoke-virtual {v2, v3}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_ab
    .catchall {:try_start_97 .. :try_end_ab} :catchall_94

    .line 237
    invoke-static {v3}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :goto_af
    invoke-static {v3}, Lcom/android/permission/persistence/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 238
    throw p0
.end method
