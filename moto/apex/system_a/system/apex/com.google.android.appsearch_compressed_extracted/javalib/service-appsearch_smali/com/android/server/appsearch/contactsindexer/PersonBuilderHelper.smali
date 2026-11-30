.class public final Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final EMPTY_BYTE_ARRAY:[B


# instance fields
.field public mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

.field public mContactPointBuilderHelpers:Ljava/util/Map;

.field public mCreationTimestampMillis:J

.field public mId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [B

    .line 3
    .line 4
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->EMPTY_BYTE_ARRAY:[B

    .line 5
    .line 6
    return-void
.end method

.method public static appendGenericDocumentString(Landroid/app/appsearch/GenericDocument;Ljava/lang/StringBuilder;)V
    .registers 12

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const-string v0, "properties: {\n"

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getPropertyNames()Ljava/util/Set;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, 0x0

    .line 14
    new-array v2, v1, [Ljava/lang/String;

    .line 15
    .line 16
    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, [Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    move v2, v1

    .line 26
    :goto_19
    array-length v3, v0

    .line 27
    const-string v4, "\n"

    .line 28
    .line 29
    if-ge v2, v3, :cond_af

    .line 30
    .line 31
    aget-object v3, v0, v2

    .line 32
    .line 33
    invoke-virtual {p0, v3}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    aget-object v5, v0, v2

    .line 41
    .line 42
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    const-string v6, "\""

    .line 46
    .line 47
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v5, "\": ["

    .line 54
    .line 55
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    instance-of v5, v3, [Landroid/app/appsearch/GenericDocument;

    .line 59
    .line 60
    const-string v7, "]"

    .line 61
    .line 62
    if-eqz v5, :cond_61

    .line 63
    .line 64
    check-cast v3, [Landroid/app/appsearch/GenericDocument;

    .line 65
    .line 66
    move v5, v1

    .line 67
    :goto_42
    array-length v6, v3

    .line 68
    if-ge v5, v6, :cond_5d

    .line 69
    .line 70
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    aget-object v6, v3, v5

    .line 74
    .line 75
    invoke-static {v6, p1}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->appendGenericDocumentString(Landroid/app/appsearch/GenericDocument;Ljava/lang/StringBuilder;)V

    .line 76
    .line 77
    .line 78
    array-length v6, v3

    .line 79
    add-int/lit8 v6, v6, -0x1

    .line 80
    .line 81
    if-eq v5, v6, :cond_57

    .line 82
    .line 83
    const-string v6, ","

    .line 84
    .line 85
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    :cond_57
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    add-int/lit8 v5, v5, 0x1

    .line 92
    .line 93
    goto :goto_42

    .line 94
    :cond_5d
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    goto :goto_a1

    .line 98
    :cond_61
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 99
    .line 100
    .line 101
    move-result v4

    .line 102
    move v5, v1

    .line 103
    :goto_66
    if-ge v5, v4, :cond_a1

    .line 104
    .line 105
    invoke-static {v3, v5}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v8

    .line 109
    instance-of v9, v8, Ljava/lang/String;

    .line 110
    .line 111
    if-eqz v9, :cond_7c

    .line 112
    .line 113
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    check-cast v8, Ljava/lang/String;

    .line 117
    .line 118
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    goto :goto_91

    .line 125
    :cond_7c
    instance-of v9, v8, [B

    .line 126
    .line 127
    if-eqz v9, :cond_8a

    .line 128
    .line 129
    check-cast v8, [B

    .line 130
    .line 131
    invoke-static {v8}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v8

    .line 135
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    goto :goto_91

    .line 139
    :cond_8a
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v8

    .line 143
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    :goto_91
    add-int/lit8 v8, v4, -0x1

    .line 147
    .line 148
    if-eq v5, v8, :cond_9b

    .line 149
    .line 150
    const-string v8, ", "

    .line 151
    .line 152
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    goto :goto_9e

    .line 156
    :cond_9b
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    :goto_9e
    add-int/lit8 v5, v5, 0x1

    .line 160
    .line 161
    goto :goto_66

    .line 162
    :cond_a1
    :goto_a1
    array-length v3, v0

    .line 163
    add-int/lit8 v3, v3, -0x1

    .line 164
    .line 165
    if-eq v2, v3, :cond_ab

    .line 166
    .line 167
    const-string v3, ",\n"

    .line 168
    .line 169
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    :cond_ab
    add-int/lit8 v2, v2, 0x1

    .line 173
    .line 174
    goto/16 :goto_19

    .line 175
    .line 176
    :cond_af
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    const-string p0, "}"

    .line 180
    .line 181
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    return-void
.end method

.method public static generateFingerprintStringForPerson(Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;)Ljava/lang/String;
    .registers 2

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-static {p0, v0}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->appendGenericDocumentString(Landroid/app/appsearch/GenericDocument;Ljava/lang/StringBuilder;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method


# virtual methods
.method public final buildPerson()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 2
    .line 3
    iget-wide v1, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mCreationTimestampMillis:J

    .line 4
    .line 5
    const-wide/16 v3, 0x0

    .line 6
    .line 7
    cmp-long v1, v1, v3

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    const/4 v5, 0x1

    .line 11
    if-ltz v1, :cond_e

    .line 12
    .line 13
    move v1, v5

    .line 14
    goto :goto_f

    .line 15
    :cond_e
    move v1, v2

    .line 16
    :goto_f
    if-eqz v1, :cond_e0

    .line 17
    .line 18
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mContactPointBuilderHelpers:Ljava/util/Map;

    .line 19
    .line 20
    check-cast v1, Landroid/util/ArrayMap;

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v6

    .line 34
    if-eqz v6, :cond_60

    .line 35
    .line 36
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    check-cast v6, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 41
    .line 42
    iget-object v7, v6, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 43
    .line 44
    invoke-virtual {v7, v3, v4}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 45
    .line 46
    .line 47
    move v7, v2

    .line 48
    :goto_2f
    iget-object v8, v6, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mPhoneNumberVariants:Ljava/util/List;

    .line 49
    .line 50
    check-cast v8, Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 53
    .line 54
    .line 55
    move-result v8

    .line 56
    iget-object v9, v6, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 57
    .line 58
    if-ge v7, v8, :cond_53

    .line 59
    .line 60
    iget-object v8, v6, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mPhoneNumberVariants:Ljava/util/List;

    .line 61
    .line 62
    check-cast v8, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v8

    .line 68
    check-cast v8, Ljava/lang/String;

    .line 69
    .line 70
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    iget-object v9, v9, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mTelephones:Ljava/util/List;

    .line 77
    .line 78
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    add-int/lit8 v7, v7, 0x1

    .line 82
    .line 83
    goto :goto_2f

    .line 84
    :cond_53
    invoke-virtual {v9}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    iget-object v7, v0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mContactPoints:Ljava/util/List;

    .line 92
    .line 93
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    goto :goto_1d

    .line 97
    :cond_60
    invoke-virtual {v0, v2}, Landroid/app/appsearch/GenericDocument$Builder;->setScore(I)Landroid/app/appsearch/GenericDocument$Builder;

    .line 98
    .line 99
    .line 100
    sget-object v1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->EMPTY_BYTE_ARRAY:[B

    .line 101
    .line 102
    filled-new-array {v1}, [[B

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    const-string v6, "fingerprint"

    .line 107
    .line 108
    invoke-virtual {v0, v6, v1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v0, v3, v4}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    :try_start_75
    const-string v3, "MD5"

    .line 119
    .line 120
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    invoke-static {v1}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->generateFingerprintStringForPerson(Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 129
    .line 130
    invoke-virtual {v4, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->update([B)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    .line 138
    .line 139
    .line 140
    move-result-object v3

    .line 141
    const-string v4, "contactPoints"

    .line 142
    .line 143
    invoke-virtual {v1, v4}, Landroid/app/appsearch/GenericDocument;->getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    array-length v7, v4

    .line 148
    new-array v8, v7, [Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    .line 149
    .line 150
    :goto_95
    if-ge v2, v7, :cond_a3

    .line 151
    .line 152
    new-instance v9, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    .line 153
    .line 154
    aget-object v10, v4, v2

    .line 155
    .line 156
    invoke-direct {v9, v10}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 157
    .line 158
    .line 159
    aput-object v9, v8, v2

    .line 160
    .line 161
    add-int/lit8 v2, v2, 0x1

    .line 162
    .line 163
    goto :goto_95

    .line 164
    :cond_a3
    add-int/2addr v7, v5

    .line 165
    const-string v2, "additionalNames"

    .line 166
    .line 167
    invoke-virtual {v1, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    array-length v2, v2

    .line 172
    add-int/2addr v7, v2

    .line 173
    invoke-virtual {v0, v7}, Landroid/app/appsearch/GenericDocument$Builder;->setScore(I)Landroid/app/appsearch/GenericDocument$Builder;

    .line 174
    .line 175
    .line 176
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    filled-new-array {v3}, [[B

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    invoke-virtual {v0, v6, v2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 184
    .line 185
    .line 186
    iget-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mCreationTimestampMillis:J

    .line 187
    .line 188
    invoke-virtual {v0, v2, v3}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;
    :try_end_be
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_75 .. :try_end_be} :catch_bf

    .line 189
    .line 190
    .line 191
    goto :goto_db

    .line 192
    :catch_bf
    move-exception p0

    .line 193
    sget-boolean v2, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 194
    .line 195
    if-eqz v2, :cond_db

    .line 196
    .line 197
    new-instance v2, Ljava/lang/StringBuilder;

    .line 198
    .line 199
    const-string v3, "Failed to generate fingerprint for contact "

    .line 200
    .line 201
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v1}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    const-string v2, "PersonBuilderHelper"

    .line 216
    .line 217
    invoke-static {v2, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 218
    .line 219
    .line 220
    :cond_db
    :goto_db
    invoke-virtual {v0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    return-object p0

    .line 225
    :cond_e0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 226
    .line 227
    const-string v0, "creationTimestamp must be explicitly set in the PersonBuilderHelper."

    .line 228
    .line 229
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    throw p0
.end method

.method public final getOrCreateContactPointBuilderHelper(Ljava/lang/String;)Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mContactPointBuilderHelpers:Ljava/util/Map;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    check-cast v0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 13
    .line 14
    if-nez v0, :cond_55

    .line 15
    .line 16
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 17
    .line 18
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 19
    .line 20
    const-string v2, "builtin:ContactPoint"

    .line 21
    .line 22
    const-string v3, ""

    .line 23
    .line 24
    invoke-direct {v1, v3, v3, v2}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    new-instance v2, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object v2, v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mAppIds:Ljava/util/List;

    .line 33
    .line 34
    new-instance v2, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v2, v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mAddresses:Ljava/util/List;

    .line 40
    .line 41
    new-instance v2, Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v2, v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mEmails:Ljava/util/List;

    .line 47
    .line 48
    new-instance v2, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v2, v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mTelephones:Ljava/util/List;

    .line 54
    .line 55
    const-string v2, "label"

    .line 56
    .line 57
    filled-new-array {p1}, [Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    invoke-virtual {v1, v2, v3}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 62
    .line 63
    .line 64
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    new-instance v2, Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object v2, v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mPhoneNumberVariants:Ljava/util/List;

    .line 73
    .line 74
    iput-object v1, v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 75
    .line 76
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 77
    .line 78
    .line 79
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mContactPointBuilderHelpers:Ljava/util/Map;

    .line 80
    .line 81
    check-cast p0, Landroid/util/ArrayMap;

    .line 82
    .line 83
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    :cond_55
    return-object v0
.end method
