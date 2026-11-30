.class public final synthetic Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 1
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 2
    .line 3
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    invoke-virtual {p2}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method
