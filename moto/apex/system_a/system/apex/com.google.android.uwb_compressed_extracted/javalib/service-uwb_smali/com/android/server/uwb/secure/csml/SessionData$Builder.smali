.class public Lcom/android/server/uwb/secure/csml/SessionData$Builder;
.super Ljava/lang/Object;
.source "SessionData.java"


# instance fields
.field private mConfigurationParams:Ljava/util/Optional;

.field private mSecureRangingInfo:Ljava/util/Optional;

.field private mSessionId:I

.field private mSubSessionId:Ljava/util/Optional;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSubSessionId:Ljava/util/Optional;

    .line 152
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mConfigurationParams:Ljava/util/Optional;

    .line 153
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSecureRangingInfo:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/uwb/secure/csml/SessionData;
    .registers 7

    .line 183
    new-instance v0, Lcom/android/server/uwb/secure/csml/SessionData;

    iget v1, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSessionId:I

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSubSessionId:Ljava/util/Optional;

    iget-object v3, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mConfigurationParams:Ljava/util/Optional;

    iget-object v4, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSecureRangingInfo:Ljava/util/Optional;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/uwb/secure/csml/SessionData;-><init>(ILjava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/SessionData-IA;)V

    return-object v0
.end method

.method setConfigParams(Lcom/android/server/uwb/secure/csml/ConfigurationParams;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;
    .registers 2

    .line 171
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mConfigurationParams:Ljava/util/Optional;

    return-object p0
.end method

.method setSecureRangingInfo(Lcom/android/server/uwb/secure/csml/SecureRangingInfo;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;
    .registers 2

    .line 177
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSecureRangingInfo:Ljava/util/Optional;

    return-object p0
.end method

.method setSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;
    .registers 2

    .line 159
    iput p1, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSessionId:I

    return-object p0
.end method

.method setSubSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;
    .registers 2

    .line 164
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->mSubSessionId:Ljava/util/Optional;

    return-object p0
.end method
