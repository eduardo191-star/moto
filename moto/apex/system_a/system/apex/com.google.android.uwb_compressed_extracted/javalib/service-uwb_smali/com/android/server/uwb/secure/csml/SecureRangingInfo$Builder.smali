.class Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;
.super Ljava/lang/Object;
.source "SecureRangingInfo.java"


# instance fields
.field private mSusAdditionalParams:Ljava/util/Optional;

.field private mUwbSessionKeyInfo:Ljava/util/Optional;

.field private mUwbSubSessionKeyInfo:Ljava/util/Optional;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSessionKeyInfo:Ljava/util/Optional;

    .line 89
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSubSessionKeyInfo:Ljava/util/Optional;

    .line 90
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mSusAdditionalParams:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/uwb/secure/csml/SecureRangingInfo;
    .registers 5

    .line 112
    new-instance v0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSessionKeyInfo:Ljava/util/Optional;

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSubSessionKeyInfo:Ljava/util/Optional;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mSusAdditionalParams:Ljava/util/Optional;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/SecureRangingInfo-IA;)V

    return-object v0
.end method

.method setUwbSessionKeyInfo([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;
    .registers 2

    .line 94
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSessionKeyInfo:Ljava/util/Optional;

    return-object p0
.end method

.method setUwbSubSessionKeyInfo([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;
    .registers 2

    .line 100
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->mUwbSubSessionKeyInfo:Ljava/util/Optional;

    return-object p0
.end method
