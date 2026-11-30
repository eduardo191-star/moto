.class public final Landroid/app/appsearch/SearchSpecCreator;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/app/appsearch/SearchSpec;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CONTENT_DESCRIPTION:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static blacklist writeToParcel(Landroid/app/appsearch/SearchSpec;Landroid/os/Parcel;I)V
    .registers 7

    .line 1
    invoke-static {p1}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->beginObjectHeader(Landroid/os/Parcel;)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getTermMatch()I

    .line 7
    .line 8
    .line 9
    move-result v2

    .line 10
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterSchemas()Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const/4 v2, 0x2

    .line 18
    const/4 v3, 0x0

    .line 19
    invoke-static {p1, v2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x3

    .line 23
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterNamespaces()Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-static {p1, v1, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 28
    .line 29
    .line 30
    const/4 v1, 0x4

    .line 31
    iget-object v2, p0, Landroid/app/appsearch/SearchSpec;->mTypePropertyFilters:Landroid/os/Bundle;

    .line 32
    .line 33
    invoke-static {p1, v1, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeBundle(Landroid/os/Parcel;ILandroid/os/Bundle;Z)V

    .line 34
    .line 35
    .line 36
    const/4 v1, 0x5

    .line 37
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {p1, v1, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 42
    .line 43
    .line 44
    const/4 v1, 0x6

    .line 45
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getResultCountPerPage()I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 50
    .line 51
    .line 52
    const/4 v1, 0x7

    .line 53
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getRankingStrategy()I

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 58
    .line 59
    .line 60
    const/16 v1, 0x8

    .line 61
    .line 62
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getOrder()I

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 67
    .line 68
    .line 69
    const/16 v1, 0x9

    .line 70
    .line 71
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getSnippetCount()I

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 76
    .line 77
    .line 78
    const/16 v1, 0xa

    .line 79
    .line 80
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getSnippetCountPerProperty()I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 85
    .line 86
    .line 87
    const/16 v1, 0xb

    .line 88
    .line 89
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getMaxSnippetSize()I

    .line 90
    .line 91
    .line 92
    move-result v2

    .line 93
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 94
    .line 95
    .line 96
    const/16 v1, 0xc

    .line 97
    .line 98
    iget-object v2, p0, Landroid/app/appsearch/SearchSpec;->mProjectionTypePropertyMasks:Landroid/os/Bundle;

    .line 99
    .line 100
    invoke-static {p1, v1, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeBundle(Landroid/os/Parcel;ILandroid/os/Bundle;Z)V

    .line 101
    .line 102
    .line 103
    const/16 v1, 0xd

    .line 104
    .line 105
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getResultGroupingTypeFlags()I

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 110
    .line 111
    .line 112
    const/16 v1, 0xe

    .line 113
    .line 114
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    invoke-static {p1, v1, v2}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 119
    .line 120
    .line 121
    const/16 v1, 0xf

    .line 122
    .line 123
    iget-object v2, p0, Landroid/app/appsearch/SearchSpec;->mTypePropertyWeightsField:Landroid/os/Bundle;

    .line 124
    .line 125
    invoke-static {p1, v1, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeBundle(Landroid/os/Parcel;ILandroid/os/Bundle;Z)V

    .line 126
    .line 127
    .line 128
    const/16 v1, 0x10

    .line 129
    .line 130
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    invoke-static {p1, v1, v2, p2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    .line 135
    .line 136
    .line 137
    const/16 p2, 0x11

    .line 138
    .line 139
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getAdvancedRankingExpression()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeString(Landroid/os/Parcel;ILjava/lang/String;Z)V

    .line 144
    .line 145
    .line 146
    const/16 p2, 0x12

    .line 147
    .line 148
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getEnabledFeatures()Ljava/util/List;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 153
    .line 154
    .line 155
    const/16 p2, 0x13

    .line 156
    .line 157
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getSearchSourceLogTag()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeString(Landroid/os/Parcel;ILjava/lang/String;Z)V

    .line 162
    .line 163
    .line 164
    const/16 p2, 0x14

    .line 165
    .line 166
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getEmbeddingParameters()Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeTypedList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 171
    .line 172
    .line 173
    const/16 p2, 0x15

    .line 174
    .line 175
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getDefaultEmbeddingSearchMetricType()I

    .line 176
    .line 177
    .line 178
    move-result v1

    .line 179
    invoke-static {p1, p2, v1}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeInt(Landroid/os/Parcel;II)V

    .line 180
    .line 181
    .line 182
    const/16 p2, 0x16

    .line 183
    .line 184
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getInformationalRankingExpressions()Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 189
    .line 190
    .line 191
    const/16 p2, 0x17

    .line 192
    .line 193
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getSearchStringParameters()Ljava/util/List;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 198
    .line 199
    .line 200
    const/16 p2, 0x18

    .line 201
    .line 202
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterDocumentIds()Ljava/util/List;

    .line 203
    .line 204
    .line 205
    move-result-object v1

    .line 206
    invoke-static {p1, p2, v1, v3}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeStringList(Landroid/os/Parcel;ILjava/util/List;Z)V

    .line 207
    .line 208
    .line 209
    const/16 p2, 0x19

    .line 210
    .line 211
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->shouldRetrieveEmbeddingMatchInfos()Z

    .line 212
    .line 213
    .line 214
    move-result p0

    .line 215
    invoke-static {p1, p2, p0}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->writeBoolean(Landroid/os/Parcel;IZ)V

    .line 216
    .line 217
    .line 218
    invoke-static {p1, v0}, Landroid/app/appsearch/safeparcel/SafeParcelWriter;->finishObjectHeader(Landroid/os/Parcel;I)V

    .line 219
    .line 220
    .line 221
    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/SearchSpec;
    .registers 33

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    invoke-static {v0}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->validateObjectHeader(Landroid/os/Parcel;)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    const/4 v4, 0x1

    .line 10
    move v6, v2

    .line 11
    move v11, v6

    .line 12
    move v12, v11

    .line 13
    move v13, v12

    .line 14
    move v14, v13

    .line 15
    move v15, v14

    .line 16
    move/from16 v16, v15

    .line 17
    .line 18
    move/from16 v18, v16

    .line 19
    .line 20
    move/from16 v19, v18

    .line 21
    .line 22
    move/from16 v30, v19

    .line 23
    .line 24
    move-object v7, v3

    .line 25
    move-object v8, v7

    .line 26
    move-object v9, v8

    .line 27
    move-object v10, v9

    .line 28
    move-object/from16 v17, v10

    .line 29
    .line 30
    move-object/from16 v20, v17

    .line 31
    .line 32
    move-object/from16 v21, v20

    .line 33
    .line 34
    move-object/from16 v22, v21

    .line 35
    .line 36
    move-object/from16 v23, v22

    .line 37
    .line 38
    move-object/from16 v24, v23

    .line 39
    .line 40
    move-object/from16 v25, v24

    .line 41
    .line 42
    move-object/from16 v27, v25

    .line 43
    .line 44
    move-object/from16 v28, v27

    .line 45
    .line 46
    move-object/from16 v29, v28

    .line 47
    .line 48
    move/from16 v26, v4

    .line 49
    .line 50
    :goto_31
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-ge v2, v1, :cond_fc

    .line 55
    .line 56
    invoke-static {v0}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readHeader(Landroid/os/Parcel;)I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    invoke-static {v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->getFieldId(I)I

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    packed-switch v3, :pswitch_data_106

    .line 65
    .line 66
    .line 67
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->skipUnknownField(Landroid/os/Parcel;I)V

    .line 68
    .line 69
    .line 70
    goto :goto_31

    .line 71
    :pswitch_46
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readBoolean(Landroid/os/Parcel;I)Z

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    move/from16 v30, v2

    .line 76
    .line 77
    goto :goto_31

    .line 78
    :pswitch_4d
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    move-object/from16 v29, v2

    .line 83
    .line 84
    goto :goto_31

    .line 85
    :pswitch_54
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    move-object/from16 v28, v2

    .line 90
    .line 91
    goto :goto_31

    .line 92
    :pswitch_5b
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    move-object/from16 v27, v2

    .line 97
    .line 98
    goto :goto_31

    .line 99
    :pswitch_62
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    move/from16 v26, v2

    .line 104
    .line 105
    goto :goto_31

    .line 106
    :pswitch_69
    sget-object v3, Landroid/app/appsearch/EmbeddingVector;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 107
    .line 108
    invoke-static {v0, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createTypedList(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 109
    .line 110
    .line 111
    move-result-object v2

    .line 112
    move-object/from16 v25, v2

    .line 113
    .line 114
    goto :goto_31

    .line 115
    :pswitch_72
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createString(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    move-object/from16 v24, v2

    .line 120
    .line 121
    goto :goto_31

    .line 122
    :pswitch_79
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    move-object/from16 v23, v2

    .line 127
    .line 128
    goto :goto_31

    .line 129
    :pswitch_80
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createString(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    move-object/from16 v22, v2

    .line 134
    .line 135
    goto :goto_31

    .line 136
    :pswitch_87
    sget-object v3, Landroid/app/appsearch/JoinSpec;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 137
    .line 138
    invoke-static {v0, v2, v3}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    check-cast v2, Landroid/app/appsearch/JoinSpec;

    .line 143
    .line 144
    move-object/from16 v21, v2

    .line 145
    .line 146
    goto :goto_31

    .line 147
    :pswitch_92
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createBundle(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    move-object/from16 v20, v2

    .line 152
    .line 153
    goto :goto_31

    .line 154
    :pswitch_99
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    move/from16 v19, v2

    .line 159
    .line 160
    goto :goto_31

    .line 161
    :pswitch_a0
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 162
    .line 163
    .line 164
    move-result v2

    .line 165
    move/from16 v18, v2

    .line 166
    .line 167
    goto :goto_31

    .line 168
    :pswitch_a7
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createBundle(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    move-object/from16 v17, v2

    .line 173
    .line 174
    goto :goto_31

    .line 175
    :pswitch_ae
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 176
    .line 177
    .line 178
    move-result v2

    .line 179
    move/from16 v16, v2

    .line 180
    .line 181
    goto/16 :goto_31

    .line 182
    .line 183
    :pswitch_b6
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 184
    .line 185
    .line 186
    move-result v2

    .line 187
    move v15, v2

    .line 188
    goto/16 :goto_31

    .line 189
    .line 190
    :pswitch_bd
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 191
    .line 192
    .line 193
    move-result v2

    .line 194
    move v14, v2

    .line 195
    goto/16 :goto_31

    .line 196
    .line 197
    :pswitch_c4
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 198
    .line 199
    .line 200
    move-result v2

    .line 201
    move v13, v2

    .line 202
    goto/16 :goto_31

    .line 203
    .line 204
    :pswitch_cb
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 205
    .line 206
    .line 207
    move-result v2

    .line 208
    move v12, v2

    .line 209
    goto/16 :goto_31

    .line 210
    .line 211
    :pswitch_d2
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 212
    .line 213
    .line 214
    move-result v2

    .line 215
    move v11, v2

    .line 216
    goto/16 :goto_31

    .line 217
    .line 218
    :pswitch_d9
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    move-object v10, v2

    .line 223
    goto/16 :goto_31

    .line 224
    .line 225
    :pswitch_e0
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createBundle(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 226
    .line 227
    .line 228
    move-result-object v2

    .line 229
    move-object v9, v2

    .line 230
    goto/16 :goto_31

    .line 231
    .line 232
    :pswitch_e7
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 233
    .line 234
    .line 235
    move-result-object v2

    .line 236
    move-object v8, v2

    .line 237
    goto/16 :goto_31

    .line 238
    .line 239
    :pswitch_ee
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->createStringList(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 240
    .line 241
    .line 242
    move-result-object v2

    .line 243
    move-object v7, v2

    .line 244
    goto/16 :goto_31

    .line 245
    .line 246
    :pswitch_f5
    invoke-static {v0, v2}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->readInt(Landroid/os/Parcel;I)I

    .line 247
    .line 248
    .line 249
    move-result v2

    .line 250
    move v6, v2

    .line 251
    goto/16 :goto_31

    .line 252
    .line 253
    :cond_fc
    invoke-static {v0, v1}, Landroid/app/appsearch/safeparcel/SafeParcelReader;->ensureAtEnd(Landroid/os/Parcel;I)V

    .line 254
    .line 255
    .line 256
    new-instance v5, Landroid/app/appsearch/SearchSpec;

    .line 257
    .line 258
    invoke-direct/range {v5 .. v30}, Landroid/app/appsearch/SearchSpec;-><init>(ILjava/util/List;Ljava/util/List;Landroid/os/Bundle;Ljava/util/List;IIIIIILandroid/os/Bundle;IILandroid/os/Bundle;Landroid/app/appsearch/JoinSpec;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Ljava/util/List;Ljava/util/List;Z)V

    .line 259
    .line 260
    .line 261
    return-object v5

    .line 262
    nop

    .line 263
    :pswitch_data_106
    .packed-switch 0x1
        :pswitch_f5
        :pswitch_ee
        :pswitch_e7
        :pswitch_e0
        :pswitch_d9
        :pswitch_d2
        :pswitch_cb
        :pswitch_c4
        :pswitch_bd
        :pswitch_b6
        :pswitch_ae
        :pswitch_a7
        :pswitch_a0
        :pswitch_99
        :pswitch_92
        :pswitch_87
        :pswitch_80
        :pswitch_79
        :pswitch_72
        :pswitch_69
        :pswitch_62
        :pswitch_5b
        :pswitch_54
        :pswitch_4d
        :pswitch_46
    .end packed-switch
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 263
    invoke-virtual {p0, p1}, Landroid/app/appsearch/SearchSpecCreator;->createFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/SearchSpec;

    move-result-object p0

    return-object p0
.end method

.method public blacklist newArray(I)[Landroid/app/appsearch/SearchSpec;
    .registers 2

    .line 6
    new-array p0, p1, [Landroid/app/appsearch/SearchSpec;

    return-object p0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1}, Landroid/app/appsearch/SearchSpecCreator;->newArray(I)[Landroid/app/appsearch/SearchSpec;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
