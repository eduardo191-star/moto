.class public final Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mClicksStats:Ljava/util/List;

.field public final mCurrQuery:Ljava/lang/String;

.field public final mDatabase:Ljava/lang/String;

.field public final mNumResultsFetched:I

.field public final mPackageName:Ljava/lang/String;

.field public final mPrevQuery:Ljava/lang/String;

.field public final mQueryCorrectionType:I

.field public final mTimestampMillis:J


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mDatabase:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mDatabase:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPrevQuery:Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPrevQuery:Ljava/lang/String;

    .line 15
    .line 16
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mCurrQuery:Ljava/lang/String;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mCurrQuery:Ljava/lang/String;

    .line 19
    .line 20
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mTimestampMillis:J

    .line 21
    .line 22
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mTimestampMillis:J

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mNumResultsFetched:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mNumResultsFetched:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mQueryCorrectionType:I

    .line 31
    .line 32
    iget-object p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 33
    .line 34
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mClicksStats:Ljava/util/List;

    .line 35
    .line 36
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SearchIntentStats {\n"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPackageName:Ljava/lang/String;

    .line 9
    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v3, "  packageName="

    .line 13
    .line 14
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-string v1, ",\n"

    .line 21
    .line 22
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mDatabase:Ljava/lang/String;

    .line 33
    .line 34
    new-instance v3, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string v4, "  database="

    .line 37
    .line 38
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPrevQuery:Ljava/lang/String;

    .line 55
    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-string v4, "  prevQuery="

    .line 59
    .line 60
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mCurrQuery:Ljava/lang/String;

    .line 77
    .line 78
    new-instance v3, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string v4, "  currQuery="

    .line 81
    .line 82
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    iget-wide v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mTimestampMillis:J

    .line 99
    .line 100
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    const-string v3, "  timestampMillis=%d,\n"

    .line 109
    .line 110
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    iget v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mNumResultsFetched:I

    .line 118
    .line 119
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    const-string v3, "  numResultsFetched=%d,\n"

    .line 128
    .line 129
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    iget v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mQueryCorrectionType:I

    .line 137
    .line 138
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    const-string v3, "  queryCorrectionType=%d,\n"

    .line 147
    .line 148
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v2

    .line 152
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    const-string v2, "  clicksStats=[\n"

    .line 156
    .line 157
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    const/4 v2, 0x0

    .line 161
    :goto_a0
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mClicksStats:Ljava/util/List;

    .line 162
    .line 163
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    if-ge v2, v3, :cond_c8

    .line 168
    .line 169
    const-string v3, "    "

    .line 170
    .line 171
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    .line 173
    .line 174
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mClicksStats:Ljava/util/List;

    .line 175
    .line 176
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    const-string v4, "\n"

    .line 185
    .line 186
    const-string v5, "\n    "

    .line 187
    .line 188
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v3

    .line 192
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    add-int/lit8 v2, v2, 0x1

    .line 199
    .line 200
    goto :goto_a0

    .line 201
    :cond_c8
    const-string v1, "  ],\n"

    .line 202
    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    invoke-super {p0}, Landroid/app/appsearch/stats/BaseStats;->toString()Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    const-string p0, "}"

    .line 214
    .line 215
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    return-object p0
.end method
