.class public abstract Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;
.super Landroid/app/appsearch/GenericDocument;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static create(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;
    .registers 7

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const-string v0, "actionType"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 7
    .line 8
    .line 9
    move-result-wide v1

    .line 10
    long-to-int v1, v1

    .line 11
    const/4 v2, 0x1

    .line 12
    if-eq v1, v2, :cond_34

    .line 13
    .line 14
    const/4 v2, 0x2

    .line 15
    if-ne v1, v2, :cond_2c

    .line 16
    .line 17
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/usagereporting/ClickActionGenericDocument$Builder;

    .line 18
    .line 19
    invoke-direct {v1, p0}, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument$Builder;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 23
    .line 24
    .line 25
    move-result-wide v2

    .line 26
    const-wide/16 v4, 0x2

    .line 27
    .line 28
    cmp-long p0, v2, v4

    .line 29
    .line 30
    if-nez p0, :cond_24

    .line 31
    .line 32
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/usagereporting/ClickActionGenericDocument$Builder;->build()Lcom/android/server/appsearch/external/localstorage/usagereporting/ClickActionGenericDocument;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    return-object p0

    .line 37
    :cond_24
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 38
    .line 39
    const-string v0, "Invalid action type for ClickActionGenericDocument"

    .line 40
    .line 41
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    throw p0

    .line 45
    :cond_2c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 46
    .line 47
    const-string v0, "Cannot create taken action generic document with unknown action type"

    .line 48
    .line 49
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p0

    .line 53
    :cond_34
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument$Builder;

    .line 54
    .line 55
    invoke-direct {v1, p0}, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument$Builder;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, v0}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 59
    .line 60
    .line 61
    move-result-wide v2

    .line 62
    const-wide/16 v4, 0x1

    .line 63
    .line 64
    cmp-long p0, v2, v4

    .line 65
    .line 66
    if-nez p0, :cond_48

    .line 67
    .line 68
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument$Builder;->build()Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0

    .line 73
    :cond_48
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 74
    .line 75
    const-string v0, "Invalid action type for SearchActionGenericDocument"

    .line 76
    .line 77
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    throw p0
.end method
