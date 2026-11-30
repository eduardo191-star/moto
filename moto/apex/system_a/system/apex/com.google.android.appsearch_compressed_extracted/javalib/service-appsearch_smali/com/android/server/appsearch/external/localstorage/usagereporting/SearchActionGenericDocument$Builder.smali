.class public final Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument$Builder;
.super Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument$Builder;->build()Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;

    .line 2
    .line 3
    invoke-super {p0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method
