.class public final Lcom/android/server/wifi/nl80211/RadioChainInfo;
.super Ljava/lang/Object;
.source "RadioChainInfo.java"


# instance fields
.field public chainId:I

.field public level:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput p1, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    .line 66
    iput p2, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/nl80211/RadioChainInfo;)V
    .registers 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/RadioChainInfo;->getChainId()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    .line 72
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/RadioChainInfo;->getLevelDbm()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 78
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 81
    :cond_a
    check-cast p1, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    .line 85
    iget v1, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    if-ne v1, v3, :cond_19

    iget p0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    iget p1, p1, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    if-ne p0, p1, :cond_19

    return v0

    :cond_19
    return v2
.end method

.method public getChainId()I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    return p0
.end method

.method public getLevelDbm()I
    .registers 1

    .line 58
    iget p0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 90
    iget v0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->chainId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/wifi/nl80211/RadioChainInfo;->level:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
