.class final Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;
.super Ljava/lang/Object;
.source "ThreadNetworkCountryCode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkCountryCode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CountryCodeInfo"
.end annotation


# instance fields
.field private mCountryCode:Ljava/lang/String;

.field private mSource:Ljava/lang/String;

.field private final mUpdatedTimestamp:Ljava/time/Instant;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 173
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;)V
    .registers 5

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 158
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mCountryCode:Ljava/lang/String;

    .line 159
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mSource:Ljava/lang/String;

    .line 160
    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mUpdatedTimestamp:Ljava/time/Instant;

    return-void

    .line 155
    :cond_10
    const-string p0, "Country code is invalid: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 177
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public isCountryCodeMatch(Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 185
    :cond_4
    iget-object p1, p1, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mCountryCode:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mCountryCode:Ljava/lang/String;

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CountryCodeInfo{ mCountryCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSource: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mSource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUpdatedTimestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->mUpdatedTimestamp:Ljava/time/Instant;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
