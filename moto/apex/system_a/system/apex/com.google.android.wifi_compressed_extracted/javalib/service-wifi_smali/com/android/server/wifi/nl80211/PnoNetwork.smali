.class public final Lcom/android/server/wifi/nl80211/PnoNetwork;
.super Ljava/lang/Object;
.source "PnoNetwork.java"


# instance fields
.field private mFrequencies:[I

.field private mIsHidden:Z

.field private mSsid:[B


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 106
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    .line 107
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 113
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/nl80211/PnoNetwork;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 116
    :cond_a
    check-cast p1, Lcom/android/server/wifi/nl80211/PnoNetwork;

    .line 117
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    iget-object v3, p1, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    iget-object v3, p1, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    .line 118
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mIsHidden:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/nl80211/PnoNetwork;->mIsHidden:Z

    if-ne p0, p1, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public getFrequenciesMhz()[I
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    return-object p0
.end method

.method public getSsid()[B
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 124
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mIsHidden:Z

    .line 125
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    .line 126
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    .line 127
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 124
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isHidden()Z
    .registers 1

    .line 44
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mIsHidden:Z

    return p0
.end method

.method public setFrequenciesMhz([I)V
    .registers 2

    if-eqz p1, :cond_5

    .line 101
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mFrequencies:[I

    return-void

    .line 99
    :cond_5
    const-string p0, "null argument"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setHidden(Z)V
    .registers 2

    .line 54
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mIsHidden:Z

    return-void
.end method

.method public setSsid([B)V
    .registers 2

    if-eqz p1, :cond_5

    .line 75
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/PnoNetwork;->mSsid:[B

    return-void

    .line 73
    :cond_5
    const-string p0, "null argument"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
