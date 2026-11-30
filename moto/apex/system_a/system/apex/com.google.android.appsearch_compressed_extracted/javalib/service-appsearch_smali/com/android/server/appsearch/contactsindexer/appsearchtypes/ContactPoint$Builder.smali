.class public final Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;
.super Landroid/app/appsearch/GenericDocument$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAddresses:Ljava/util/List;

.field public mAppIds:Ljava/util/List;

.field public mEmails:Ljava/util/List;

.field public mTelephones:Ljava/util/List;


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 72
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mAppIds:Ljava/util/List;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    new-array v2, v1, [Ljava/lang/String;

    .line 5
    .line 6
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast v0, [Ljava/lang/String;

    .line 11
    .line 12
    const-string v2, "appId"

    .line 13
    .line 14
    invoke-virtual {p0, v2, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mEmails:Ljava/util/List;

    .line 18
    .line 19
    new-array v2, v1, [Ljava/lang/String;

    .line 20
    .line 21
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, [Ljava/lang/String;

    .line 26
    .line 27
    const-string v2, "email"

    .line 28
    .line 29
    invoke-virtual {p0, v2, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mAddresses:Ljava/util/List;

    .line 33
    .line 34
    new-array v2, v1, [Ljava/lang/String;

    .line 35
    .line 36
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, [Ljava/lang/String;

    .line 41
    .line 42
    const-string v2, "address"

    .line 43
    .line 44
    invoke-virtual {p0, v2, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 45
    .line 46
    .line 47
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mTelephones:Ljava/util/List;

    .line 48
    .line 49
    new-array v1, v1, [Ljava/lang/String;

    .line 50
    .line 51
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    check-cast v0, [Ljava/lang/String;

    .line 56
    .line 57
    const-string v1, "telephone"

    .line 58
    .line 59
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 60
    .line 61
    .line 62
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    .line 63
    .line 64
    invoke-super {p0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 69
    .line 70
    .line 71
    return-object v0
.end method
