.class public Lcom/android/server/wifi/nl80211/Nl80211Response;
.super Ljava/lang/Object;
.source "Nl80211Response.java"


# instance fields
.field private final mErrorCode:I

.field private final mMessages:Ljava/util/List;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    .line 43
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    return-void
.end method

.method public varargs constructor <init>([Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {p1}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    const/4 p1, 0x0

    .line 38
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 80
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Response;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 81
    :cond_a
    check-cast p1, Lcom/android/server/wifi/nl80211/Nl80211Response;

    .line 82
    iget v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getErrorCode()I
    .registers 1

    .line 67
    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    return p0
.end method

.method public getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    return-object p0
.end method

.method public getMessages()Ljava/util/List;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isError()Z
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Nl80211Response{mMessages="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mMessages:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mErrorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Response;->mErrorCode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
