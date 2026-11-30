.class public final Lcom/android/server/adservices/consent/ConsentManager;
.super Ljava/lang/Object;
.source "ConsentManager.java"


# static fields
.field static final DEFAULT_AD_ID_STATE:Ljava/lang/String; = "DEFAULT_AD_ID_STATE"

.field static final DEFAULT_CONSENT:Ljava/lang/String; = "DEFAULT_CONSENT"

.field static final FLEDGE_DEFAULT_CONSENT:Ljava/lang/String; = "FLEDGE_DEFAULT_CONSENT"

.field static final IS_ADULT_ACCOUNT:Ljava/lang/String; = "IS_ADULT_ACCOUNT"

.field static final IS_AD_ID_ENABLED:Ljava/lang/String; = "IS_AD_ID_ENABLED"

.field static final IS_ENTRY_POINT_ENABLED:Ljava/lang/String; = "IS_ENTRY_POINT_ENABLED"

.field static final IS_MEASUREMENT_DATA_RESET:Ljava/lang/String; = "IS_MEASUREMENT_DATA_RESET"

.field static final IS_PA_DATA_RESET:Ljava/lang/String; = "IS_Pa_DATA_RESET"

.field static final IS_U18_ACCOUNT:Ljava/lang/String; = "IS_U18_ACCOUNT"

.field static final MANUAL_INTERACTION_WITH_CONSENT_RECORDED:Ljava/lang/String; = "MANUAL_INTERACTION_WITH_CONSENT_RECORDED"

.field static final MEASUREMENT_DEFAULT_CONSENT:Ljava/lang/String; = "MEASUREMENT_DEFAULT_CONSENT"

.field static final MODULE_ENROLLMENT_STATE:Ljava/lang/String; = "MODULE_ENROLLMENT_STATE"

.field static final NOTIFICATION_DISPLAYED_ONCE:Ljava/lang/String; = "NOTIFICATION-DISPLAYED-ONCE"

.field static final TOPICS_DEFAULT_CONSENT:Ljava/lang/String; = "TOPICS_DEFAULT_CONSENT"

.field static final WAS_U18_NOTIFICATION_DISPLAYED:Ljava/lang/String; = "WAS_U18_NOTIFICATION_DISPLAYED"


# instance fields
.field private final mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

.field private final mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;


# direct methods
.method public static synthetic $r8$lambda$1ke5Zbyh0jXcJZQ1TXmNyXnO_m0(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 3

    .line 124
    const-string v0, "NOTIFICATION-DISPLAYED-ONCE"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBooleanIfNew(Ljava/lang/String;Z)V

    .line 125
    const-string v0, "GA-UX-NOTIFICATION-DISPLAYED-ONCE"

    invoke-interface {p0, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBooleanIfNew(Ljava/lang/String;Z)V

    .line 126
    const-string v0, "TOPICS-CONSENT-PAGE-DISPLAYED"

    invoke-interface {p0, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBooleanIfNew(Ljava/lang/String;Z)V

    .line 127
    const-string v0, "FLDEGE-AND-MSMT-CONDENT-PAGE-DISPLAYED"

    invoke-interface {p0, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBooleanIfNew(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$3KXXapSn2cGblTSzH1XdFtror4o(Lcom/android/server/adservices/consent/ConsentManager;Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/consent/ConsentManager;->lambda$setEnrollmentChannel$9(Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6hG9-zPlcUQaIzKC_L8OC058yHU(Ljava/lang/String;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 7

    .line 485
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_1c

    aget-object v3, v0, v2

    .line 487
    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    .line 488
    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 486
    invoke-interface {p1, v4, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1c
    return-void
.end method

.method public static synthetic $r8$lambda$8wEvT_03u6DauOc_yMwX8DTWVUw(Ljava/lang/String;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 4

    .line 680
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1, p0}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;)V

    .line 681
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A6E6f7l3s8EEItFr3sMGIR9rzao(Lcom/android/server/adservices/consent/ConsentManager;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->lambda$getEnrollmentChannel$10(Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Bk2LRpfvGzHcY4LRkDito0bCuOE(Lcom/android/server/adservices/consent/ConsentManager;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->lambda$getUx$6(Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$MKrgVgQzmBy9oLmjn0xtQk6Gg4w(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)V
    .registers 4

    .line 628
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 629
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 627
    invoke-interface {p0, v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$NGeByati8dfcvKCB6O6PtFaTuZs(Lcom/android/server/adservices/consent/ConsentManager;Landroid/app/adservices/consent/ConsentParcel;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/consent/ConsentManager;->lambda$setConsent$1(Landroid/app/adservices/consent/ConsentParcel;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wpkGibpu9qeoL3VKaterOndqJz4(Ljava/lang/String;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 4

    .line 624
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1, p0}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;)V

    .line 625
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yrbgq8DqvtDvfaLdaE-RN0aEf6M(Lcom/android/server/adservices/consent/ConsentManager;Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/consent/ConsentManager;->lambda$setUx$5(Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)V

    return-void
.end method

.method public static synthetic $r8$lambda$z_SExpsycNw6QfEEgSw93Ak1jnM(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)V
    .registers 4

    .line 684
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 685
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 686
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 683
    invoke-interface {p0, v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore;)V
    .registers 3

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 89
    const-string v0, "datastore cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    return-void
.end method

.method static createAndInitAtomicFileDatastore(Ljava/lang/String;)Lcom/android/adservices/shared/storage/AtomicFileDatastore;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    new-instance v0, Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v1, Ljava/io/File;

    const-string v2, "ConsentManagerStorageIdentifier.xml"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "android.app.adservices.consent.VERSION"

    .line 118
    invoke-static {}, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->getInstance()Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, p0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;-><init>(Ljava/io/File;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;)V

    .line 119
    invoke-virtual {v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->initialize()V

    .line 121
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/adservices/Flags;->getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z

    move-result p0

    if-eqz p0, :cond_29

    .line 122
    new-instance p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda6;

    invoke-direct {p0}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V

    return-object v0

    .line 131
    :cond_29
    const-string p0, "NOTIFICATION-DISPLAYED-ONCE"

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_35

    .line 132
    invoke-virtual {v0, p0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 134
    :cond_35
    const-string p0, "GA-UX-NOTIFICATION-DISPLAYED-ONCE"

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_40

    .line 135
    invoke-virtual {v0, p0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 137
    :cond_40
    const-string p0, "TOPICS-CONSENT-PAGE-DISPLAYED"

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_4b

    .line 138
    invoke-virtual {v0, p0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 140
    :cond_4b
    const-string p0, "FLDEGE-AND-MSMT-CONDENT-PAGE-DISPLAYED"

    invoke-virtual {v0, p0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_56

    .line 141
    invoke-virtual {v0, p0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    :cond_56
    return-object v0
.end method

.method public static createConsentManager(Ljava/lang/String;I)Lcom/android/server/adservices/consent/ConsentManager;
    .registers 3

    .line 95
    const-string v0, "Base dir must be provided."

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 101
    invoke-static {p0, p1}, Lcom/android/server/adservices/consent/ConsentDatastoreLocationHelper;->getConsentDataStoreDirAndCreateDir(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 103
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Creating datastore for user %d on dir %s"

    invoke-static {v0, p1}, Lcom/android/server/adservices/LogUtil;->i(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 104
    invoke-static {p0}, Lcom/android/server/adservices/consent/ConsentManager;->createAndInitAtomicFileDatastore(Ljava/lang/String;)Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    move-result-object p0

    .line 106
    new-instance p1, Lcom/android/server/adservices/consent/ConsentManager;

    invoke-direct {p1, p0}, Lcom/android/server/adservices/consent/ConsentManager;-><init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore;)V

    return-object p1
.end method

.method private getStringValueWithLock(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 809
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 811
    :try_start_9
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12

    goto :goto_14

    .line 812
    :cond_12
    const-string p1, ""
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_1e

    .line 814
    :goto_14
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_1e
    move-exception p1

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 815
    throw p1
.end method

.method private getValueWithLock(Ljava/lang/String;)Z
    .registers 3

    .line 777
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 779
    :try_start_9
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_18

    .line 780
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_16

    goto :goto_19

    :catchall_16
    move-exception p1

    goto :goto_23

    :cond_18
    const/4 p1, 0x0

    .line 782
    :goto_19
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1

    :goto_23
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 783
    throw p1
.end method

.method private synthetic lambda$getEnrollmentChannel$10(Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)Z
    .registers 3

    .line 723
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 724
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    .line 723
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$getUx$6(Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)Z
    .registers 3

    .line 662
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$setConsent$1(Landroid/app/adservices/consent/ConsentParcel;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 8

    .line 197
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->getConsentApiType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 198
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v1

    .line 196
    invoke-interface {p2, v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    .line 199
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->getConsentApiType()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v4, :cond_3b

    .line 202
    invoke-virtual {p0, v3}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v3

    .line 201
    invoke-interface {p2, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    .line 205
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 206
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v2

    .line 204
    invoke-interface {p2, v0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    .line 208
    invoke-virtual {p0, v1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object p0

    .line 209
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result p1

    .line 207
    invoke-interface {p2, p0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    return-void

    .line 212
    :cond_3b
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 213
    invoke-virtual {p0, v3}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 212
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_68

    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 217
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_68

    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 221
    invoke-virtual {p0, v1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 220
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 226
    invoke-virtual {p0, v4}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-interface {p2, p0, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    return-void

    .line 229
    :cond_68
    invoke-virtual {p0, v4}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object p0

    .line 228
    invoke-interface {p2, p0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$setEnrollmentChannel$9(Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)V
    .registers 4

    .line 699
    :try_start_0
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 700
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 701
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 699
    invoke-virtual {p0, v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 703
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "IOException caught while setting the current enrollment channel."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 706
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 703
    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$setUx$5(Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)V
    .registers 4

    .line 642
    :try_start_0
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 643
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 642
    invoke-virtual {p0, v0, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 648
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 645
    const-string p1, "IOException caught while setting the current UX. %s"

    invoke-static {p1, p0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method private setStringValueWithLock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 819
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 821
    :try_start_9
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {v0, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_e} :catch_1a
    .catchall {:try_start_9 .. :try_end_e} :catchall_18

    .line 829
    :goto_e
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_18
    move-exception p1

    goto :goto_29

    :catch_1a
    move-exception p1

    .line 823
    :try_start_1b
    const-string p2, "%s operation failed due to IOException thrown by Datastore: %s"

    .line 827
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    .line 823
    invoke-static {p1, p2, p3}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_18

    goto :goto_e

    .line 829
    :goto_29
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 830
    throw p1
.end method

.method private setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V
    .registers 5

    .line 794
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 796
    :try_start_9
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_12} :catch_1e
    .catchall {:try_start_9 .. :try_end_12} :catchall_1c

    .line 804
    :goto_12
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_1c
    move-exception p1

    goto :goto_2d

    :catch_1e
    move-exception p1

    .line 798
    :try_start_1f
    const-string p2, "%s operation failed due to IOException thrown by Datastore: %s"

    .line 802
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    .line 798
    invoke-static {p1, p2, p3}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2c
    .catchall {:try_start_1f .. :try_end_2c} :catchall_1c

    goto :goto_12

    .line 804
    :goto_2d
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 805
    throw p1
.end method


# virtual methods
.method public deleteUserDirectory(Ljava/io/File;)Z
    .registers 10

    .line 523
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 526
    :try_start_9
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_39

    .line 529
    array-length v3, v0

    move v4, v1

    move v5, v2

    :goto_14
    if-ge v4, v3, :cond_3a

    aget-object v6, v0, v4

    .line 530
    invoke-virtual {p0, v6}, Lcom/android/server/adservices/consent/ConsentManager;->deleteUserDirectory(Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_36

    .line 531
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to delete "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    move v5, v1

    goto :goto_36

    :catchall_34
    move-exception p1

    goto :goto_4d

    :cond_36
    :goto_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_39
    move v5, v2

    :cond_3a
    if-eqz v5, :cond_43

    .line 536
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_40
    .catchall {:try_start_9 .. :try_end_40} :catchall_34

    if-eqz p1, :cond_43

    move v1, v2

    .line 538
    :cond_43
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v1

    :goto_4d
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 539
    throw p1
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5

    .line 835
    const-string v0, "%sConsentManager:\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 838
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public getConsent(I)Landroid/app/adservices/consent/ConsentParcel;
    .registers 5

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConsentManager.getConsent() is invoked for consentApiType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 152
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 154
    :try_start_1d
    new-instance v0, Landroid/app/adservices/consent/ConsentParcel$Builder;

    invoke-direct {v0}, Landroid/app/adservices/consent/ConsentParcel$Builder;-><init>()V

    .line 155
    invoke-virtual {v0, p1}, Landroid/app/adservices/consent/ConsentParcel$Builder;->setConsentApiType(I)Landroid/app/adservices/consent/ConsentParcel$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 156
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/adservices/consent/ConsentParcel$Builder;->setIsGiven(Ljava/lang/Boolean;)Landroid/app/adservices/consent/ConsentParcel$Builder;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Landroid/app/adservices/consent/ConsentParcel$Builder;->build()Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p1
    :try_end_38
    .catch Ljava/lang/NullPointerException; {:try_start_1d .. :try_end_38} :catch_44
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_38} :catch_44
    .catchall {:try_start_1d .. :try_end_38} :catchall_42

    .line 162
    :goto_38
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_42
    move-exception p1

    goto :goto_4f

    :catch_44
    move-exception v0

    .line 159
    :try_start_45
    const-string v1, "getConsent method failed. Revoked consent is returned as fallback."

    invoke-static {v0, v1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 160
    invoke-static {p1}, Landroid/app/adservices/consent/ConsentParcel;->createRevokedConsent(I)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p1
    :try_end_4e
    .catchall {:try_start_45 .. :try_end_4e} :catchall_42

    goto :goto_38

    .line 162
    :goto_4f
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 163
    throw p1
.end method

.method getConsentApiTypeKey(I)Ljava/lang/String;
    .registers 3

    .line 544
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CONSENT_API_TYPE_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConsentNullable(I)Landroid/app/adservices/consent/ConsentParcel;
    .registers 4

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConsentManager.getConsent() is invoked for consentApiType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 170
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 172
    :try_start_1d
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_27
    .catch Ljava/lang/NullPointerException; {:try_start_1d .. :try_end_27} :catch_51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_27} :catch_51
    .catchall {:try_start_1d .. :try_end_27} :catchall_4f

    if-nez v0, :cond_34

    .line 184
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x0

    return-object p0

    .line 176
    :cond_34
    :try_start_34
    new-instance v1, Landroid/app/adservices/consent/ConsentParcel$Builder;

    invoke-direct {v1}, Landroid/app/adservices/consent/ConsentParcel$Builder;-><init>()V

    .line 177
    invoke-virtual {v1, p1}, Landroid/app/adservices/consent/ConsentParcel$Builder;->setConsentApiType(I)Landroid/app/adservices/consent/ConsentParcel$Builder;

    move-result-object v1

    .line 178
    invoke-virtual {v1, v0}, Landroid/app/adservices/consent/ConsentParcel$Builder;->setIsGiven(Ljava/lang/Boolean;)Landroid/app/adservices/consent/ConsentParcel$Builder;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Landroid/app/adservices/consent/ConsentParcel$Builder;->build()Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p1
    :try_end_45
    .catch Ljava/lang/NullPointerException; {:try_start_34 .. :try_end_45} :catch_51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_45} :catch_51
    .catchall {:try_start_34 .. :try_end_45} :catchall_4f

    .line 184
    :goto_45
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_4f
    move-exception p1

    goto :goto_5c

    :catch_51
    move-exception v0

    .line 181
    :try_start_52
    const-string v1, "getConsent method failed. Revoked consent is returned as fallback."

    invoke-static {v0, v1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 182
    invoke-static {p1}, Landroid/app/adservices/consent/ConsentParcel;->createRevokedConsent(I)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p1
    :try_end_5b
    .catchall {:try_start_52 .. :try_end_5b} :catchall_4f

    goto :goto_45

    .line 184
    :goto_5c
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 185
    throw p1
.end method

.method public getDefaultAdIdState()Z
    .registers 2

    .line 472
    const-string v0, "DEFAULT_AD_ID_STATE"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getDefaultConsent()Z
    .registers 2

    .line 435
    const-string v0, "DEFAULT_CONSENT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getEnrollmentChannel()Ljava/lang/String;
    .registers 3

    .line 717
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 720
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/adservices/consent/ConsentManager;)V

    .line 721
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 725
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 726
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    if-eqz v0, :cond_37

    .line 728
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_35

    .line 731
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_35
    move-exception v0

    goto :goto_41

    :cond_37
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :goto_41
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 732
    throw v0
.end method

.method public getFledgeDefaultConsent()Z
    .registers 2

    .line 454
    const-string v0, "FLEDGE_DEFAULT_CONSENT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getMeasurementDefaultConsent()Z
    .registers 2

    .line 463
    const-string v0, "MEASUREMENT_DEFAULT_CONSENT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getModuleEnrollmentState()Ljava/lang/String;
    .registers 2

    .line 767
    const-string v0, "MODULE_ENROLLMENT_STATE"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getStringValueWithLock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTopicsDefaultConsent()Z
    .registers 2

    .line 444
    const-string v0, "TOPICS_DEFAULT_CONSENT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getUserManualInteractionWithConsent()I
    .registers 3

    .line 413
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 415
    :try_start_9
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    const-string v1, "MANUAL_INTERACTION_WITH_CONSENT_RECORDED"

    .line 416
    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_3c

    if-nez v0, :cond_1e

    .line 425
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x0

    return p0

    .line 419
    :cond_1e
    :try_start_1e
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_3c

    if-eqz v0, :cond_31

    .line 425
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x1

    return p0

    :cond_31
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, -0x1

    return p0

    :catchall_3c
    move-exception v0

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 426
    throw v0
.end method

.method public getUx()Ljava/lang/String;
    .registers 3

    .line 659
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 661
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/adservices/consent/ConsentManager;)V

    .line 662
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 663
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 664
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 665
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_9 .. :try_end_2a} :catchall_34

    .line 667
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_34
    move-exception v0

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 668
    throw v0
.end method

.method public isAdIdEnabled()Z
    .registers 2

    .line 551
    const-string v0, "IS_AD_ID_ENABLED"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isAdultAccount()Z
    .registers 2

    .line 590
    const-string v0, "IS_ADULT_ACCOUNT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isEntryPointEnabled()Z
    .registers 2

    .line 575
    const-string v0, "IS_ENTRY_POINT_ENABLED"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isMeasurementDataReset()Z
    .registers 2

    .line 740
    const-string v0, "IS_MEASUREMENT_DATA_RESET"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isPaDataReset()Z
    .registers 2

    .line 755
    const-string v0, "IS_Pa_DATA_RESET"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isPrivacySandboxFeatureEnabled(Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;)Z
    .registers 2

    .line 515
    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isU18Account()Z
    .registers 2

    .line 563
    const-string v0, "IS_U18_ACCOUNT"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public recordDefaultAdIdState(Z)V
    .registers 4

    .line 379
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordDefaultAdIdState"

    .line 378
    const-string v1, "DEFAULT_AD_ID_STATE"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordDefaultConsent(Z)V
    .registers 4

    .line 349
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordDefaultConsent"

    const-string v1, "DEFAULT_CONSENT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordFledgeDefaultConsent(Z)V
    .registers 4

    .line 364
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordFledgeDefaultConsent"

    .line 362
    const-string v1, "FLEDGE_DEFAULT_CONSENT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordGaUxNotificationDisplayed(Z)V
    .registers 4

    .line 296
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordGaUxNotificationDisplayed"

    .line 294
    const-string v1, "GA-UX-NOTIFICATION-DISPLAYED-ONCE"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordMeasurementDefaultConsent(Z)V
    .registers 4

    .line 372
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordMeasurementDefaultConsent"

    .line 370
    const-string v1, "MEASUREMENT_DEFAULT_CONSENT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordNotificationDisplayed(Z)V
    .registers 4

    .line 276
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordNotificationDisplayed"

    .line 274
    const-string v1, "NOTIFICATION-DISPLAYED-ONCE"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordPasNotificationDisplayed(Z)V
    .registers 4

    .line 316
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordPasNotificationDisplayed"

    .line 314
    const-string v1, "PAS_NOTIFICATION_DISPLAYED_ONCE"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordPasNotificationOpened(Z)V
    .registers 4

    .line 335
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordPasNotificationOpened"

    .line 334
    const-string v1, "PAS_NOTIFICATION_OPENED"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordTopicsDefaultConsent(Z)V
    .registers 4

    .line 356
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "recordTopicsDefaultConsent"

    .line 354
    const-string v1, "TOPICS_DEFAULT_CONSENT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public recordUserManualInteractionWithConsent(I)V
    .registers 4

    .line 384
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v0, -0x1

    .line 386
    const-string v1, "MANUAL_INTERACTION_WITH_CONSENT_RECORDED"

    if-eq p1, v0, :cond_37

    if-eqz p1, :cond_31

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1d

    .line 394
    :try_start_13
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p1, v1, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_3d

    :catchall_19
    move-exception p1

    goto :goto_55

    :catch_1b
    move-exception p1

    goto :goto_47

    .line 397
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "InteractionId < %d > can not be handled."

    .line 398
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 391
    :cond_31
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p1, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->remove(Ljava/lang/String;)V

    goto :goto_3d

    .line 388
    :cond_37
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_3d} :catch_1b
    .catchall {:try_start_13 .. :try_end_3d} :catchall_19

    .line 407
    :goto_3d
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 401
    :goto_47
    :try_start_47
    const-string v0, "Record manual interaction with consent failed due to IOException thrown by Datastore: %s"

    .line 405
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 401
    invoke-static {p1, v0, v1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_54
    .catchall {:try_start_47 .. :try_end_54} :catchall_19

    goto :goto_3d

    .line 407
    :goto_55
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 408
    throw p1
.end method

.method public setAdIdEnabled(Z)V
    .registers 4

    .line 556
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "setAdIdEnabled"

    const-string v1, "IS_AD_ID_ENABLED"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setAdultAccount(Z)V
    .registers 4

    .line 595
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "setAdultAccount"

    const-string v1, "IS_ADULT_ACCOUNT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setConsent(Landroid/app/adservices/consent/ConsentParcel;)V
    .registers 7

    .line 190
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 192
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v0

    .line 193
    invoke-interface {v0}, Lcom/android/server/adservices/Flags;->getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 194
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/adservices/consent/ConsentManager;Landroid/app/adservices/consent/ConsentParcel;)V

    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V

    goto/16 :goto_9d

    :catchall_1f
    move-exception p1

    goto/16 :goto_a7

    .line 234
    :cond_22
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 235
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->getConsentApiType()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v1

    .line 236
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v2

    .line 234
    invoke-virtual {v0, v1, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 237
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->getConsentApiType()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v4, :cond_65

    .line 239
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 240
    invoke-virtual {p0, v3}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v4

    .line 239
    invoke-virtual {v0, v3, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 241
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 242
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result v3

    .line 241
    invoke-virtual {v0, v2, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    .line 243
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 244
    invoke-virtual {p0, v1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v1

    .line 245
    invoke-virtual {p1}, Landroid/app/adservices/consent/ConsentParcel;->isIsGiven()Z

    move-result p1

    .line 243
    invoke-virtual {v0, v1, p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_9d

    .line 248
    :cond_65
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 249
    invoke-virtual {p0, v3}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 248
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_94

    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 252
    invoke-virtual {p0, v2}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_94

    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 255
    invoke-virtual {p0, v1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_94

    .line 258
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, v4}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_9d

    .line 260
    :cond_94
    iget-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    invoke-virtual {p0, v4}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentApiTypeKey(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_9d
    .catchall {:try_start_9 .. :try_end_9d} :catchall_1f

    .line 265
    :goto_9d
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_a7
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 266
    throw p1
.end method

.method public setCurrentPrivacySandboxFeature(Ljava/lang/String;)V
    .registers 9

    .line 477
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 479
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v0

    .line 480
    invoke-interface {v0}, Lcom/android/server/adservices/Flags;->getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_20

    const-string v1, "IOException caught while saving privacy sandbox feature. %s"

    if-eqz v0, :cond_2f

    .line 482
    :try_start_15
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v2, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda8;

    invoke-direct {v2, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1f} :catch_22
    .catchall {:try_start_15 .. :try_end_1f} :catchall_20

    goto :goto_5a

    :catchall_20
    move-exception p1

    goto :goto_64

    :catch_22
    move-exception p1

    .line 494
    :try_start_23
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 492
    invoke-static {v1, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_5a

    .line 497
    :cond_2f
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v2, :cond_5a

    aget-object v4, v0, v3
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_20

    .line 499
    :try_start_39
    iget-object v5, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    .line 500
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 499
    invoke-virtual {v5, v6, v4}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->putBoolean(Ljava/lang/String;Z)V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_4a} :catch_4b
    .catchall {:try_start_39 .. :try_end_4a} :catchall_20

    goto :goto_57

    :catch_4b
    move-exception v4

    .line 504
    :try_start_4c
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 502
    invoke-static {v1, v4}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_57
    .catchall {:try_start_4c .. :try_end_57} :catchall_20

    :goto_57
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 509
    :cond_5a
    :goto_5a
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_64
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 510
    throw p1
.end method

.method public setEnrollmentChannel(Ljava/lang/String;)V
    .registers 4

    .line 673
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 675
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v0

    .line 676
    invoke-interface {v0}, Lcom/android/server/adservices/Flags;->getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_1e

    if-eqz v0, :cond_3a

    .line 678
    :try_start_13
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_20
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1e

    goto :goto_4a

    :catchall_1e
    move-exception p1

    goto :goto_54

    :catch_20
    move-exception p1

    .line 690
    :try_start_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IOException caught while saving privacy sandbox feature."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 690
    invoke-static {p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    goto :goto_4a

    .line 695
    :cond_3a
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/adservices/consent/ConsentManager;Ljava/lang/String;)V

    .line 696
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_4a
    .catchall {:try_start_21 .. :try_end_4a} :catchall_1e

    .line 711
    :goto_4a
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_54
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 712
    throw p1
.end method

.method public setEntryPointEnabled(Z)V
    .registers 4

    .line 582
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "setEntryPointEnabled"

    .line 580
    const-string v1, "IS_ENTRY_POINT_ENABLED"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setMeasurementDataReset(Z)V
    .registers 4

    .line 747
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "isMeasurementDataReset"

    .line 745
    const-string v1, "IS_MEASUREMENT_DATA_RESET"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setModuleEnrollmentState(Ljava/lang/String;)V
    .registers 4

    .line 772
    const-string v0, "MODULE_ENROLLMENT_STATE"

    const-string v1, "enrollmentState"

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/adservices/consent/ConsentManager;->setStringValueWithLock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPaDataReset(Z)V
    .registers 4

    .line 760
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "isPaDataReset"

    const-string v1, "IS_Pa_DATA_RESET"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setU18Account(Z)V
    .registers 4

    .line 568
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "setU18Account"

    const-string v1, "IS_U18_ACCOUNT"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setU18NotificationDisplayed(Z)V
    .registers 4

    .line 611
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "setU18NotificationDisplayed"

    .line 609
    const-string v1, "WAS_U18_NOTIFICATION_DISPLAYED"

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/adservices/consent/ConsentManager;->setValueWithLock(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public setUx(Ljava/lang/String;)V
    .registers 4

    .line 617
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 619
    :try_start_9
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v0

    .line 620
    invoke-interface {v0}, Lcom/android/server/adservices/Flags;->getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_1e

    if-eqz v0, :cond_2f

    .line 622
    :try_start_13
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mDatastore:Lcom/android/adservices/shared/storage/AtomicFileDatastore;

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->update(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_20
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1e

    goto :goto_3f

    :catchall_1e
    move-exception p1

    goto :goto_49

    :catch_20
    move-exception p1

    .line 633
    :try_start_21
    const-string v0, "IOException caught while saving privacy sandbox feature. %s"

    .line 635
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 633
    invoke-static {v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_3f

    .line 638
    :cond_2f
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/adservices/consent/ConsentManager;Ljava/lang/String;)V

    .line 639
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_3f
    .catchall {:try_start_21 .. :try_end_3f} :catchall_1e

    .line 653
    :goto_3f
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_49
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 654
    throw p1
.end method

.method public wasGaUxNotificationDisplayed()Z
    .registers 2

    .line 306
    const-string v0, "GA-UX-NOTIFICATION-DISPLAYED-ONCE"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public wasNotificationDisplayed()Z
    .registers 2

    .line 286
    const-string v0, "NOTIFICATION-DISPLAYED-ONCE"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public wasPasNotificationDisplayed()Z
    .registers 2

    .line 326
    const-string v0, "PAS_NOTIFICATION_DISPLAYED_ONCE"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public wasPasNotificationOpened()Z
    .registers 2

    .line 344
    const-string v0, "PAS_NOTIFICATION_OPENED"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public wasU18NotificationDisplayed()Z
    .registers 2

    .line 603
    const-string v0, "WAS_U18_NOTIFICATION_DISPLAYED"

    invoke-direct {p0, v0}, Lcom/android/server/adservices/consent/ConsentManager;->getValueWithLock(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
