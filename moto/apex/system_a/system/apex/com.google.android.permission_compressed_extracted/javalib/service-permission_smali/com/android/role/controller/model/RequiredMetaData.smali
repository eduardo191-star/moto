.class public Lcom/android/role/controller/model/RequiredMetaData;
.super Ljava/lang/Object;
.source "RequiredMetaData.java"


# instance fields
.field private final mName:Ljava/lang/String;

.field private final mProhibited:Z

.field private final mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;Z)V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    .line 53
    iput-boolean p3, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2f

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_2f

    .line 103
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/RequiredMetaData;

    .line 104
    iget-object v2, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, p0, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    iget-object v3, p1, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    .line 105
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-boolean p0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    iget-boolean p1, p1, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    if-ne p0, p1, :cond_2f

    return v0

    :cond_2f
    :goto_2f
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    iget-boolean p0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isQualified(Landroid/os/Bundle;)Z
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 79
    iget-object v0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 80
    iget-object v0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iget-boolean p0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0

    .line 82
    :cond_1c
    iget-boolean p0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequiredMetaData{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredMetaData;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredMetaData;->mValue:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mProhibited="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/role/controller/model/RequiredMetaData;->mProhibited:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
