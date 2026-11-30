.class final Lcom/android/server/art/AutoValue_Utils_Abi;
.super Lcom/android/server/art/Utils$Abi;
.source "AutoValue_Utils_Abi.java"


# instance fields
.field private final isPrimaryAbi:Z

.field private final isa:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .line 18
    invoke-direct {p0}, Lcom/android/server/art/Utils$Abi;-><init>()V

    if-eqz p1, :cond_16

    .line 22
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->name:Ljava/lang/String;

    if-eqz p2, :cond_e

    .line 26
    iput-object p2, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isa:Ljava/lang/String;

    .line 27
    iput-boolean p3, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isPrimaryAbi:Z

    return-void

    .line 24
    :cond_e
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null isa"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_16
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null name"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 61
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/Utils$Abi;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    .line 62
    check-cast p1, Lcom/android/server/art/Utils$Abi;

    .line 63
    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->name:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isa:Ljava/lang/String;

    .line 64
    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isPrimaryAbi:Z

    .line 65
    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result p1

    if-ne p0, p1, :cond_2c

    return v0

    :cond_2c
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 74
    iget-object v0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 76
    iget-object v2, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isa:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 78
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isPrimaryAbi:Z

    if-eqz p0, :cond_1a

    const/16 p0, 0x4cf

    goto :goto_1c

    :cond_1a
    const/16 p0, 0x4d5

    :goto_1c
    xor-int/2addr p0, v0

    return p0
.end method

.method isPrimaryAbi()Z
    .registers 1

    .line 44
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isPrimaryAbi:Z

    return p0
.end method

.method isa()Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isa:Ljava/lang/String;

    return-object p0
.end method

.method name()Ljava/lang/String;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Abi{name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isa="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isa:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isPrimaryAbi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Utils_Abi;->isPrimaryAbi:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
