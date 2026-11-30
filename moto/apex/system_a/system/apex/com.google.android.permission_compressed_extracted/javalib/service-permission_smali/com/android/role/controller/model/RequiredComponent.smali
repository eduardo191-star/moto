.class public abstract Lcom/android/role/controller/model/RequiredComponent;
.super Lcom/android/role/controller/model/Requirement;
.source "RequiredComponent.java"


# instance fields
.field private final mFlags:I

.field private final mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

.field private final mMetaData:Ljava/util/List;

.field private final mPermission:Ljava/lang/String;

.field private final mQueryFlags:I


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V
    .registers 8

    .line 79
    invoke-direct {p0, p1, p5}, Lcom/android/role/controller/model/Requirement;-><init>(Ljava/util/function/Supplier;I)V

    .line 81
    iput p2, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    .line 82
    iput-object p3, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    .line 83
    iput-object p4, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    .line 84
    iput-object p6, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    .line 85
    iput p7, p0, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    return-void
.end method

.method private getQualifyingComponentsAsUserInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 13

    .line 155
    iget-object v0, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    invoke-virtual {v0}, Lcom/android/role/controller/model/IntentFilterData;->createIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz p1, :cond_b

    .line 157
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    :cond_b
    iget p1, p0, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    const/high16 v1, 0xc0000

    or-int/2addr v1, p1

    .line 161
    iget-object v2, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1c

    const v1, 0xc0080

    or-int/2addr v1, p1

    .line 165
    :cond_1c
    invoke-virtual {p0, v0, v1, p2, p3}, Lcom/android/role/controller/model/RequiredComponent;->queryIntentComponentsAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 168
    new-instance p2, Landroid/util/ArraySet;

    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V

    .line 169
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 170
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v3, v1

    :goto_30
    if-ge v3, v0, :cond_9e

    .line 172
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 174
    invoke-virtual {p0, v4}, Lcom/android/role/controller/model/RequiredComponent;->isComponentQualified(Landroid/content/pm/ResolveInfo;)Z

    move-result v5

    if-nez v5, :cond_3f

    goto :goto_9b

    .line 178
    :cond_3f
    iget v5, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    if-eqz v5, :cond_4d

    .line 179
    invoke-virtual {p0, v4}, Lcom/android/role/controller/model/RequiredComponent;->getComponentFlags(Landroid/content/pm/ResolveInfo;)I

    move-result v5

    .line 180
    iget v6, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    and-int/2addr v5, v6

    if-eq v5, v6, :cond_4d

    goto :goto_9b

    .line 185
    :cond_4d
    iget-object v5, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    if-eqz v5, :cond_5e

    .line 186
    invoke-virtual {p0, v4}, Lcom/android/role/controller/model/RequiredComponent;->getComponentPermission(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;

    move-result-object v5

    .line 187
    iget-object v6, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5e

    goto :goto_9b

    .line 192
    :cond_5e
    invoke-virtual {p0, v4}, Lcom/android/role/controller/model/RequiredComponent;->getComponentComponentInfo(Landroid/content/pm/ResolveInfo;)Landroid/content/pm/ComponentInfo;

    move-result-object v4

    if-nez v2, :cond_85

    .line 194
    iget-object v5, v4, Landroid/content/pm/ComponentInfo;->metaData:Landroid/os/Bundle;

    if-nez v5, :cond_6a

    .line 196
    sget-object v5, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 199
    :cond_6a
    iget-object v6, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    move v7, v1

    :goto_71
    if-ge v7, v6, :cond_85

    .line 201
    iget-object v8, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/role/controller/model/RequiredMetaData;

    .line 203
    invoke-virtual {v8, v5}, Lcom/android/role/controller/model/RequiredMetaData;->isQualified(Landroid/os/Bundle;)Z

    move-result v8

    if-nez v8, :cond_82

    goto :goto_9b

    :cond_82
    add-int/lit8 v7, v7, 0x1

    goto :goto_71

    .line 213
    :cond_85
    iget-object v5, v4, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    .line 214
    invoke-virtual {p2, v5}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8e

    goto :goto_9b

    .line 217
    :cond_8e
    invoke-virtual {p2, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v6, Landroid/content/ComponentName;

    iget-object v4, v4, Landroid/content/pm/ComponentInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v5, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-interface {p3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    :cond_9e
    return-object p3
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_46

    .line 290
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_46

    .line 293
    :cond_12
    invoke-super {p0, p1}, Lcom/android/role/controller/model/Requirement;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    return v1

    .line 296
    :cond_19
    check-cast p1, Lcom/android/role/controller/model/RequiredComponent;

    .line 297
    iget v2, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    iget v3, p1, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    if-ne v2, v3, :cond_46

    iget-object v2, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    iget-object v3, p1, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    .line 298
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    iget-object v2, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    iget-object v3, p1, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    .line 299
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    iget-object v2, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    .line 300
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    iget p0, p0, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    iget p1, p1, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    if-ne p0, p1, :cond_46

    return v0

    :cond_46
    :goto_46
    return v1
.end method

.method protected abstract getComponentComponentInfo(Landroid/content/pm/ResolveInfo;)Landroid/content/pm/ComponentInfo;
.end method

.method protected abstract getComponentFlags(Landroid/content/pm/ResolveInfo;)I
.end method

.method protected abstract getComponentPermission(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
.end method

.method public getIntentFilterData()Lcom/android/role/controller/model/IntentFilterData;
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    return-object p0
.end method

.method public getQualifyingComponentForPackageAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/ComponentName;
    .registers 4

    .line 130
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/model/RequiredComponent;->getQualifyingComponentsAsUserInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 132
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    return-object p0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public getQualifyingComponentsAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4

    const/4 v0, 0x0

    .line 149
    invoke-direct {p0, v0, p1, p2}, Lcom/android/role/controller/model/RequiredComponent;->getQualifyingComponentsAsUserInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 8

    .line 306
    invoke-super {p0}, Lcom/android/role/controller/model/Requirement;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    iget-object v4, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    iget-object v5, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    iget p0, p0, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    .line 307
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 306
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected isComponentQualified(Landroid/content/pm/ResolveInfo;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isQualifiedAsUser(Landroid/content/pm/PackageInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 114
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/role/controller/model/RequiredComponent;->getQualifyingComponentForPackageAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method protected abstract queryIntentComponentsAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequiredComponent{mFlags=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/role/controller/model/RequiredComponent;->mFlags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', mIntentFilterData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredComponent;->mIntentFilterData:Lcom/android/role/controller/model/IntentFilterData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMetaData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredComponent;->mMetaData:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPermission=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredComponent;->mPermission:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mQueryFlags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/RequiredComponent;->mQueryFlags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    invoke-super {p0}, Lcom/android/role/controller/model/Requirement;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
