.class public Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"


# instance fields
.field public carrierId:I

.field public final extNetworkSuggestions:Ljava/util/Map;

.field public final featureId:Ljava/lang/String;

.field public hasUserApproved:Z

.field public maxSize:I

.field public final packageName:Ljava/lang/String;

.field public uid:I


# direct methods
.method static bridge synthetic -$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->isApproved()Z

    move-result p0

    return p0
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    const/4 v1, -0x1

    .line 239
    iput v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    .line 242
    iput v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    .line 247
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    .line 248
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 249
    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->featureId:Ljava/lang/String;

    return-void
.end method

.method private isApproved()Z
    .registers 2

    .line 279
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-nez v0, :cond_c

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 p0, 0x0

    return p0

    :cond_c
    :goto_c
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 286
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    if-nez v1, :cond_9

    return v0

    .line 287
    :cond_9
    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 288
    iget v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    if-ne v1, v2, :cond_2d

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 289
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 290
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-ne p0, p1, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 297
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public setCarrierId(I)V
    .registers 4

    .line 269
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 270
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    :cond_7
    return-void
.end method

.method public setUid(I)V
    .registers 4

    .line 259
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 260
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    :cond_7
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PerAppInfo[ uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 303
    iget v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", packageName="

    .line 304
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", hasUserApproved="

    .line 305
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", suggestions="

    .line 306
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " ]"

    .line 307
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
