.class public final Lcom/android/server/appsearch/AppSearchRateLimitConfig;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DEFAULT_API_COST:I = 0x1


# instance fields
.field public mApiCostsString:Ljava/lang/String;

.field public mTaskQueueApiCosts:Ljava/util/Map;

.field public mTaskQueuePerPackageCapacity:I

.field public mTaskQueueTotalCapacity:I


# direct methods
.method public static create(IFLjava/lang/String;)Lcom/android/server/appsearch/AppSearchRateLimitConfig;
    .registers 13

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Landroid/text/TextUtils;->getTrimmedLength(Ljava/lang/CharSequence;)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_10

    .line 9
    .line 10
    new-instance v0, Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 13
    .line 14
    .line 15
    goto/16 :goto_85

    .line 16
    .line 17
    :cond_10
    const-string v0, ";"

    .line 18
    .line 19
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    new-instance v1, Landroid/util/ArrayMap;

    .line 24
    .line 25
    array-length v2, v0

    .line 26
    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 27
    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    move v3, v2

    .line 31
    :goto_1e
    array-length v4, v0

    .line 32
    if-ge v3, v4, :cond_84

    .line 33
    .line 34
    aget-object v4, v0, v3

    .line 35
    .line 36
    const-string v5, ":"

    .line 37
    .line 38
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    const-string v6, "AppSearchRateLimitConfi"

    .line 43
    .line 44
    if-ltz v5, :cond_78

    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    add-int/lit8 v7, v7, -0x1

    .line 51
    .line 52
    if-lt v5, v7, :cond_36

    .line 53
    .line 54
    goto :goto_78

    .line 55
    :cond_36
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v7

    .line 59
    add-int/lit8 v5, v5, 0x1

    .line 60
    .line 61
    :try_start_3c
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 62
    .line 63
    .line 64
    move-result v8

    .line 65
    const/16 v9, 0xa

    .line 66
    .line 67
    invoke-static {v4, v5, v8, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/CharSequence;III)I

    .line 68
    .line 69
    .line 70
    move-result v5
    :try_end_46
    .catch Ljava/lang/NumberFormatException; {:try_start_3c .. :try_end_46} :catch_6e

    .line 71
    if-gez v5, :cond_52

    .line 72
    .line 73
    const-string v5, "API cost must be positive. Invalid entry: "

    .line 74
    .line 75
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v4

    .line 79
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    goto :goto_81

    .line 83
    :cond_52
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->getApiCallTypeFromName(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    if-nez v7, :cond_62

    .line 88
    .line 89
    const-string v5, "Invalid API name for entry: "

    .line 90
    .line 91
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    goto :goto_81

    .line 99
    :cond_62
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    invoke-virtual {v1, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    goto :goto_81

    .line 111
    :catch_6e
    const-string v5, "Invalid cost for API cost entry: "

    .line 112
    .line 113
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v4

    .line 117
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    .line 119
    .line 120
    goto :goto_81

    .line 121
    :cond_78
    :goto_78
    const-string v5, "No cost specified in entry: "

    .line 122
    .line 123
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v4

    .line 127
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    :goto_81
    add-int/lit8 v3, v3, 0x1

    .line 131
    .line 132
    goto :goto_1e

    .line 133
    :cond_84
    move-object v0, v1

    .line 134
    :goto_85
    new-instance v1, Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 135
    .line 136
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 137
    .line 138
    .line 139
    iput p0, v1, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueTotalCapacity:I

    .line 140
    .line 141
    int-to-float p0, p0

    .line 142
    mul-float/2addr p0, p1

    .line 143
    float-to-int p0, p0

    .line 144
    iput p0, v1, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueuePerPackageCapacity:I

    .line 145
    .line 146
    iput-object p2, v1, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mApiCostsString:Ljava/lang/String;

    .line 147
    .line 148
    iput-object v0, v1, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueApiCosts:Ljava/util/Map;

    .line 149
    .line 150
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 151
    .line 152
    .line 153
    return-object v1
.end method
