.class final Lcom/android/server/art/model/AutoValue_Config_Callback;
.super Lcom/android/server/art/model/Config$Callback;
.source "AutoValue_Config_Callback.java"


# instance fields
.field private final executor:Ljava/util/concurrent/Executor;

.field private final extra:Ljava/lang/Object;

.field private final get:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/util/concurrent/Executor;Ljava/lang/Object;)V
    .registers 4

    .line 21
    invoke-direct {p0}, Lcom/android/server/art/model/Config$Callback;-><init>()V

    if-eqz p1, :cond_16

    .line 25
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->get:Ljava/lang/Object;

    if-eqz p2, :cond_e

    .line 29
    iput-object p2, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->executor:Ljava/util/concurrent/Executor;

    .line 30
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->extra:Ljava/lang/Object;

    return-void

    .line 27
    :cond_e
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null executor"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_16
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null get"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 65
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/Config$Callback;

    const/4 v2, 0x0

    if-eqz v1, :cond_39

    .line 66
    check-cast p1, Lcom/android/server/art/model/Config$Callback;

    .line 67
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->get:Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->executor:Ljava/util/concurrent/Executor;

    .line 68
    invoke-virtual {p1}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->extra:Ljava/lang/Object;

    if-nez p0, :cond_2e

    .line 69
    invoke-virtual {p1}, Lcom/android/server/art/model/Config$Callback;->extra()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_39

    goto :goto_38

    :cond_2e
    invoke-virtual {p1}, Lcom/android/server/art/model/Config$Callback;->extra()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    :goto_38
    return v0

    :cond_39
    return v2
.end method

.method public executor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public extra()Ljava/lang/Object;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->extra:Ljava/lang/Object;

    return-object p0
.end method

.method public get()Ljava/lang/Object;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->get:Ljava/lang/Object;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 78
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->get:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 80
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->executor:Ljava/util/concurrent/Executor;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 82
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->extra:Ljava/lang/Object;

    if-nez p0, :cond_19

    const/4 p0, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_1d
    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Callback{get="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->get:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", executor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->executor:Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", extra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_Config_Callback;->extra:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
