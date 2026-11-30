.class public Lcom/android/server/adservices/consent/AppConsentManager;
.super Ljava/lang/Object;
.source "AppConsentManager.java"


# static fields
.field static final BASE_DIR_MUST_BE_PROVIDED_ERROR_MESSAGE:Ljava/lang/String; = "Base dir must be provided."

.field static final DATASTORE_KEY_SEPARATOR:Ljava/lang/String; = "  "

.field public static final DATASTORE_NAME:Ljava/lang/String; = "adservices.appconsent.xml"

.field public static final DATASTORE_VERSION:I = 0x1

.field static final DUMP_PREFIX:Ljava/lang/String; = "  "

.field static final VERSION_KEY:Ljava/lang/String; = "android.app.adservices.consent.VERSION"


# instance fields
.field private final mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;


# direct methods
.method public constructor <init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const-string v0, "datastore cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    return-void
.end method

.method public static createAppConsentManager(Ljava/lang/String;I)Lcom/android/server/adservices/consent/AppConsentManager;
    .registers 5

    .line 68
    const-string v0, "Base dir must be provided."

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 74
    invoke-static {p0, p1}, Lcom/android/server/adservices/consent/ConsentDatastoreLocationHelper;->getConsentDataStoreDirAndCreateDir(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 77
    new-instance p1, Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v0, Ljava/io/File;

    const-string v1, "adservices.appconsent.xml"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "android.app.adservices.consent.VERSION"

    .line 82
    invoke-static {}, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->getInstance()Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p1, v0, v2, p0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;-><init>(Ljava/io/File;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V

    .line 83
    invoke-virtual {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->initialize()V

    .line 85
    new-instance p0, Lcom/android/server/adservices/consent/AppConsentManager;

    invoke-direct {p0, p1}, Lcom/android/server/adservices/consent/AppConsentManager;-><init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore;)V

    return-object p0
.end method


# virtual methods
.method public clearAllAppConsentData()V
    .registers 1

    .line 177
    iget-object p0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->clear()V

    return-void
.end method

.method public clearConsentForUninstalledApp(Ljava/lang/String;I)V
    .registers 4

    .line 200
    iget-object v0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->toDatastoreKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->remove(Ljava/lang/String;)V

    return-void
.end method

.method public clearKnownAppsWithConsent()V
    .registers 1

    .line 187
    iget-object p0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->clearAllFalse()V

    return-void
.end method

.method datastoreKeyToPackageName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 228
    const-string p0, "datastoreKey cannot be null"

    invoke-static {p1, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 229
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 v0, 0x1

    xor-int/2addr p0, v0

    const-string v1, "Empty input datastore key"

    invoke-static {p0, v1}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 230
    const-string p0, "  "

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x0

    if-lez p0, :cond_1a

    goto :goto_1b

    :cond_1a
    move v0, v1

    .line 231
    :goto_1b
    const-string v2, "Invalid datastore key (%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 232
    invoke-virtual {p1, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5

    .line 237
    const-string v0, "%sAppConsentManager:\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 241
    const-string v1, "%sDatastore:\n"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 242
    iget-object p0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public getAppsWithRevokedConsent(Ljava/util/List;)Ljava/util/List;
    .registers 6

    .line 111
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 114
    iget-object v1, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->keySetTrue()Ljava/util/Set;

    move-result-object v1

    .line 115
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 116
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/AppConsentManager;->datastoreKeyToPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 118
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 122
    :cond_2c
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public getKnownAppsWithConsent(Ljava/util/List;)Ljava/util/List;
    .registers 6

    .line 90
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 93
    iget-object v1, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->keySetFalse()Ljava/util/Set;

    move-result-object v1

    .line 94
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 95
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/AppConsentManager;->datastoreKeyToPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 97
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 101
    :cond_2c
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public isConsentRevokedForApp(Ljava/lang/String;I)Z
    .registers 5

    .line 168
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->toDatastoreKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setConsentForApp(Ljava/lang/String;IZ)V
    .registers 5

    .line 134
    iget-object v0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->toDatastoreKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setConsentForAppIfNew(Ljava/lang/String;IZ)Z
    .registers 5

    .line 151
    iget-object v0, p0, Lcom/android/server/adservices/consent/AppConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 152
    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->toDatastoreKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-virtual {v0, p0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBooleanIfNew(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method toDatastoreKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 212
    const-string p0, "Package name must be provided"

    invoke-static {p1, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 213
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 v0, 0x1

    xor-int/2addr p0, v0

    const-string v1, "Package name cannot be empty"

    invoke-static {p0, v1}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-lez p2, :cond_13

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 214
    :goto_14
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid package UID (%d)"

    invoke-static {v0, v1, p0}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 215
    const-string p0, "  "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
