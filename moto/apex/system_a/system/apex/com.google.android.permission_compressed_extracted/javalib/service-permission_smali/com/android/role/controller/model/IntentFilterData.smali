.class public Lcom/android/role/controller/model/IntentFilterData;
.super Ljava/lang/Object;
.source "IntentFilterData.java"


# instance fields
.field private final mAction:Ljava/lang/String;

.field private final mCategories:Ljava/util/List;

.field private final mDataScheme:Ljava/lang/String;

.field private final mDataType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    .line 67
    iput-object p3, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    .line 68
    iput-object p4, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public createIntent()Landroid/content/Intent;
    .registers 6

    .line 98
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    const-string v3, ""

    invoke-static {v1, v3, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 100
    :cond_12
    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_19
    if-ge v3, v1, :cond_29

    .line 102
    iget-object v4, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 103
    invoke-virtual {v0, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 105
    :cond_29
    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public createIntentFilter()Landroid/content/IntentFilter;
    .registers 5

    .line 116
    new-instance v0, Landroid/content/IntentFilter;

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 117
    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1e

    .line 119
    iget-object v3, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 120
    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 122
    :cond_1e
    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    if-eqz v1, :cond_25

    .line 123
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 125
    :cond_25
    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    if-eqz p0, :cond_34

    .line 127
    :try_start_29
    invoke-virtual {v0, p0}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V
    :try_end_2c
    .catch Landroid/content/IntentFilter$MalformedMimeTypeException; {:try_start_29 .. :try_end_2c} :catch_2d

    return-object v0

    :catch_2d
    move-exception p0

    .line 130
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_34
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_3d

    .line 151
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_3d

    .line 154
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/IntentFilterData;

    .line 155
    iget-object v2, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    iget-object v3, p1, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    .line 156
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    .line 157
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    .line 158
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    return v0

    :cond_3d
    :goto_3d
    return v1
.end method

.method public getDataScheme()Ljava/lang/String;
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    return-object p0
.end method

.method public getDataType()Ljava/lang/String;
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 163
    iget-object v0, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    iget-object v2, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IntentFilterData{mAction=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mAction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mCategories=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mCategories:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\', mDataScheme=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataScheme:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mDataType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/model/IntentFilterData;->mDataType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
