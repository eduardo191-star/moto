.class public final Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mNativeIsNumericQuery:Z

.field public mNativeNumDocumentsScored:I

.field public mNativeNumEmbeddingBytesRead:J

.field public mNativeNumEmbeddingShardsRead:I

.field public mNativeNumFetchedHitsIntegerIndex:I

.field public mNativeNumFetchedHitsLiteIndex:I

.field public mNativeNumFetchedHitsMainIndex:I

.field public mNativeNumNamespacesFiltered:I

.field public mNativeNumQuantizedEmbeddingsScored:I

.field public mNativeNumSchemaTypesFiltered:I

.field public mNativeNumTerms:I

.field public mNativeNumUnquantizedEmbeddingsScored:I

.field public mNativeParseQueryLatencyMillis:I

.field public mNativeQueryLength:I

.field public mNativeQueryProcessorLexerExtractTokenLatencyMillis:I

.field public mNativeQueryProcessorParserConsumeQueryLatencyMillis:I

.field public mNativeQueryProcessorQueryVisitorLatencyMillis:I

.field public mNativeRankingStrategy:I

.field public mNativeScoringLatencyMillis:I


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 4
    .line 5
    iget v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryLength:I

    .line 6
    .line 7
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumTerms:I

    .line 8
    .line 9
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumNamespacesFiltered:I

    .line 10
    .line 11
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumSchemaTypesFiltered:I

    .line 12
    .line 13
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeRankingStrategy:I

    .line 14
    .line 15
    iget v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumDocumentsScored:I

    .line 16
    .line 17
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeParseQueryLatencyMillis:I

    .line 18
    .line 19
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeScoringLatencyMillis:I

    .line 20
    .line 21
    iget-boolean v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeIsNumericQuery:Z

    .line 22
    .line 23
    iget v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsLiteIndex:I

    .line 24
    .line 25
    iget v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsMainIndex:I

    .line 26
    .line 27
    iget v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsIntegerIndex:I

    .line 28
    .line 29
    iget v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorLexerExtractTokenLatencyMillis:I

    .line 30
    .line 31
    iget v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorParserConsumeQueryLatencyMillis:I

    .line 32
    .line 33
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorQueryVisitorLatencyMillis:I

    .line 34
    .line 35
    move/from16 v16, v15

    .line 36
    .line 37
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumUnquantizedEmbeddingsScored:I

    .line 38
    .line 39
    move/from16 v17, v15

    .line 40
    .line 41
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumQuantizedEmbeddingsScored:I

    .line 42
    .line 43
    move/from16 v18, v15

    .line 44
    .line 45
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumEmbeddingShardsRead:I

    .line 46
    .line 47
    move/from16 v19, v14

    .line 48
    .line 49
    move/from16 v20, v15

    .line 50
    .line 51
    iget-wide v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumEmbeddingBytesRead:J

    .line 52
    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    move-wide/from16 v21, v14

    .line 56
    .line 57
    const-string v14, "SearchStats {\n  nativeQueryLength="

    .line 58
    .line 59
    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v1, ",\n  nativeNumTerms="

    .line 66
    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string v1, ",\n  nativeNumNamespacesFiltered="

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    const-string v1, ",\n  nativeNumSchemaTypesFiltered="

    .line 82
    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    const-string v1, ",\n  nativeRankingStrategy="

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v1, ",\n  nativeNumDocumentsScored="

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    const-string v1, ",\n  nativeParseQueryLatencyMillis="

    .line 106
    .line 107
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    const-string v1, ",\n  nativeScoringLatencyMillis="

    .line 114
    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    const-string v1, ",\n  nativeIsNumericQuery="

    .line 122
    .line 123
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    const-string v1, ",\n  nativeNumFetchedHitsLiteIndex="

    .line 130
    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    const-string v1, ",\n  nativeNumFetchedHitsMainIndex="

    .line 138
    .line 139
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    const-string v1, ",\n  nativeNumFetchedHitsIntegerIndex="

    .line 146
    .line 147
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string v1, ",\n  nativeQueryProcessorLexerExtractTokenLatencyMillis="

    .line 154
    .line 155
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    const-string v1, ",\n  nativeQueryProcessorParserConsumeQueryLatencyMillis="

    .line 162
    .line 163
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    move/from16 v1, v19

    .line 167
    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    const-string v1, ",\n  nativeQueryProcessorQueryVisitorLatencyMillis="

    .line 172
    .line 173
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    move/from16 v1, v16

    .line 177
    .line 178
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    const-string v1, "\n  nativeNumUnquantizedEmbeddingsScored="

    .line 182
    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    move/from16 v1, v17

    .line 187
    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    const-string v1, "\n  nativeNumQuantizedEmbeddingsScored="

    .line 192
    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    move/from16 v1, v18

    .line 197
    .line 198
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    const-string v1, "\n  nativeNumEmbeddingShardsRead="

    .line 202
    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    move/from16 v1, v20

    .line 207
    .line 208
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    const-string v1, "\n  nativeNumEmbeddingBytesRead="

    .line 212
    .line 213
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    move-wide/from16 v1, v21

    .line 217
    .line 218
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    const-string v1, "\n}"

    .line 222
    .line 223
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    return-object v0
.end method
