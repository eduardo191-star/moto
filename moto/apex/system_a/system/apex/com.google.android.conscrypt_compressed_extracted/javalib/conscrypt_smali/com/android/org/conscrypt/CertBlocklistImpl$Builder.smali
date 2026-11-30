.class public Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
.super Ljava/lang/Object;
.source "CertBlocklistImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/CertBlocklistImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field private static blacklist ANDROID_DATA:Ljava/lang/String;

.field private static blacklist BLOCKLIST_ROOT:Ljava/lang/String;

.field private static blacklist DEFAULT_PUBKEY_BLOCKLIST_PATH:Ljava/lang/String;

.field private static blacklist DEFAULT_PUBKEY_SHA256_BLOCKLIST_PATH:Ljava/lang/String;

.field private static blacklist DEFAULT_SERIAL_BLOCKLIST_PATH:Ljava/lang/String;


# instance fields
.field private blacklist metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

.field private blacklist serialBlocklist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/math/BigInteger;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist sha1PubkeyBlocklist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist sha256PubkeyBlocklist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/org/conscrypt/ByteArray;",
            "Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmetrics(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Lcom/android/org/conscrypt/metrics/StatsLog;
    .registers 1

    iget-object p0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetserialBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->serialBlocklist:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsha1PubkeyBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha1PubkeyBlocklist:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsha256PubkeyBlocklist(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha256PubkeyBlocklist:Ljava/util/Map;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 106
    const-string v0, "ANDROID_DATA"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->ANDROID_DATA:Ljava/lang/String;

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->ANDROID_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/misc/keychain/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->BLOCKLIST_ROOT:Ljava/lang/String;

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->BLOCKLIST_ROOT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "pubkey_blacklist.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_PUBKEY_BLOCKLIST_PATH:Ljava/lang/String;

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->BLOCKLIST_ROOT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "serial_blacklist.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_SERIAL_BLOCKLIST_PATH:Ljava/lang/String;

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->BLOCKLIST_ROOT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "pubkey_sha256_blocklist.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_PUBKEY_SHA256_BLOCKLIST_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Lcom/android/org/conscrypt/CertBlocklistImpl;
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha1PubkeyBlocklist:Ljava/util/Map;

    if-nez v0, :cond_a

    .line 151
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha1PubkeyBlocklist:Ljava/util/Map;

    .line 153
    :cond_a
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha256PubkeyBlocklist:Ljava/util/Map;

    if-nez v0, :cond_14

    .line 154
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha256PubkeyBlocklist:Ljava/util/Map;

    .line 156
    :cond_14
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->serialBlocklist:Ljava/util/Set;

    if-nez v0, :cond_1e

    .line 157
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->serialBlocklist:Ljava/util/Set;

    .line 159
    :cond_1e
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    if-nez v0, :cond_28

    .line 160
    invoke-static {}, Lcom/android/org/conscrypt/Platform;->getStatsLog()Lcom/android/org/conscrypt/metrics/StatsLog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    .line 162
    :cond_28
    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/org/conscrypt/CertBlocklistImpl;-><init>(Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;Lcom/android/org/conscrypt/CertBlocklistImpl-IA;)V

    return-object v0
.end method

.method public blacklist loadAllDefaults()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
    .registers 1

    .line 143
    invoke-virtual {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->loadSha1Default()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    .line 144
    invoke-virtual {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->loadSha256Default()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    .line 145
    invoke-virtual {p0}, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->loadSerialDefault()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;

    .line 146
    return-object p0
.end method

.method public blacklist loadSerialDefault()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
    .registers 2

    .line 138
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_SERIAL_BLOCKLIST_PATH:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/org/conscrypt/CertBlocklistImpl;->-$$Nest$smreadSerialBlockList(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->serialBlocklist:Ljava/util/Set;

    .line 139
    return-object p0
.end method

.method public blacklist loadSha1Default()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
    .registers 3

    .line 126
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_PUBKEY_BLOCKLIST_PATH:Ljava/lang/String;

    .line 127
    const-string v1, "SHA-1"

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/CertBlocklistImpl;->-$$Nest$smreadPublicKeyBlockList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha1PubkeyBlocklist:Ljava/util/Map;

    .line 128
    return-object p0
.end method

.method public blacklist loadSha256Default()Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
    .registers 3

    .line 132
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->DEFAULT_PUBKEY_SHA256_BLOCKLIST_PATH:Ljava/lang/String;

    .line 133
    const-string v1, "SHA-256"

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/CertBlocklistImpl;->-$$Nest$smreadPublicKeyBlockList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->sha256PubkeyBlocklist:Ljava/util/Map;

    .line 134
    return-object p0
.end method

.method public blacklist setMetrics(Lcom/android/org/conscrypt/metrics/StatsLog;)Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;
    .registers 2
    .param p1, "metrics"    # Lcom/android/org/conscrypt/metrics/StatsLog;

    .line 121
    iput-object p1, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Builder;->metrics:Lcom/android/org/conscrypt/metrics/StatsLog;

    .line 122
    return-object p0
.end method
