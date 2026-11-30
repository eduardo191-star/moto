.class final Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;
.super Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;
.source "AutoValue_BackgroundDexoptJob_CompletedResult.java"


# instance fields
.field private final dexoptResultByPass:Ljava/util/Map;

.field private final durationMsByPass:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
    .registers 3

    .line 17
    invoke-direct {p0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;-><init>()V

    if-eqz p1, :cond_14

    .line 21
    iput-object p1, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->dexoptResultByPass:Ljava/util/Map;

    if-eqz p2, :cond_c

    .line 25
    iput-object p2, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->durationMsByPass:Ljava/util/Map;

    return-void

    .line 23
    :cond_c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null durationMsByPass"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 19
    :cond_14
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexoptResultByPass"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method dexoptResultByPass()Ljava/util/Map;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->dexoptResultByPass:Ljava/util/Map;

    return-object p0
.end method

.method durationMsByPass()Ljava/util/Map;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->durationMsByPass:Ljava/util/Map;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 53
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    .line 54
    check-cast p1, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    .line 55
    iget-object v1, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->dexoptResultByPass:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->dexoptResultByPass()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    iget-object p0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->durationMsByPass:Ljava/util/Map;

    .line 56
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->durationMsByPass()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    return v0

    :cond_24
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->dexoptResultByPass:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 67
    iget-object p0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->durationMsByPass:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CompletedResult{dexoptResultByPass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->dexoptResultByPass:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", durationMsByPass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;->durationMsByPass:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
