.class public abstract Lcom/android/server/appsearch/appsindexer/AppFunctionDiffCalculator;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static clearTimestampsAndParentTypesInDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;
    .registers 8

    .line 1
    new-instance v0, Landroid/app/appsearch/GenericDocument$Builder;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x0

    .line 7
    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-string v1, "$$__AppSearch__parentTypes"

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/app/appsearch/GenericDocument$Builder;->clearProperty(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getPropertyNames()Ljava/util/Set;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    :cond_19
    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_45

    .line 31
    .line 32
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    check-cast v2, Ljava/lang/String;

    .line 37
    .line 38
    invoke-virtual {p0, v2}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    instance-of v4, v3, [Landroid/app/appsearch/GenericDocument;

    .line 43
    .line 44
    if-eqz v4, :cond_19

    .line 45
    .line 46
    check-cast v3, [Landroid/app/appsearch/GenericDocument;

    .line 47
    .line 48
    array-length v4, v3

    .line 49
    new-array v4, v4, [Landroid/app/appsearch/GenericDocument;

    .line 50
    .line 51
    const/4 v5, 0x0

    .line 52
    :goto_33
    array-length v6, v3

    .line 53
    if-ge v5, v6, :cond_41

    .line 54
    .line 55
    aget-object v6, v3, v5

    .line 56
    .line 57
    invoke-static {v6}, Lcom/android/server/appsearch/appsindexer/AppFunctionDiffCalculator;->clearTimestampsAndParentTypesInDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    aput-object v6, v4, v5

    .line 62
    .line 63
    add-int/lit8 v5, v5, 0x1

    .line 64
    .line 65
    goto :goto_33

    .line 66
    :cond_41
    invoke-virtual {v0, v2, v4}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 67
    .line 68
    .line 69
    goto :goto_19

    .line 70
    :cond_45
    invoke-virtual {v0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0
.end method
