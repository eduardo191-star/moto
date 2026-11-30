.class public final Lcom/android/server/healthconnect/storage/utils/SqlJoin;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAttachedJoins:Ljava/util/List;

.field public mJoinType:Ljava/lang/String;

.field public final mJoiningColumnNameToMatch:Ljava/lang/String;

.field public final mSelfColumnNameToMatch:Ljava/lang/String;

.field public final mSelfTableName:Ljava/lang/String;

.field public final mTableNameToJoinOn:Ljava/lang/String;

.field public mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "INNER"

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mSelfTableName:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableNameToJoinOn:Ljava/lang/String;

    .line 14
    .line 15
    iput-object p3, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mSelfColumnNameToMatch:Ljava/lang/String;

    .line 16
    .line 17
    iput-object p4, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoiningColumnNameToMatch:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mAttachedJoins:Ljava/util/List;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mAttachedJoins:Ljava/util/List;

    .line 11
    .line 12
    :cond_b
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mAttachedJoins:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final getJoinCommand(Z)Ljava/lang/String;
    .registers 14

    .line 1
    const-string v0, "."

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mSelfTableName:Ljava/lang/String;

    .line 4
    .line 5
    if-eqz p1, :cond_9

    .line 6
    .line 7
    const-string v2, "inner_query_result."

    .line 8
    .line 9
    goto :goto_18

    .line 10
    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    :goto_18
    iget-object v3, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 26
    .line 27
    new-instance v4, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v5, " "

    .line 30
    .line 31
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    iget-object v6, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-string v6, " JOIN "

    .line 40
    .line 41
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const/4 v6, 0x1

    .line 45
    const-string v7, ""

    .line 46
    .line 47
    iget-object v8, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableNameToJoinOn:Ljava/lang/String;

    .line 48
    .line 49
    if-nez v3, :cond_34

    .line 50
    .line 51
    move-object v3, v7

    .line 52
    goto :goto_5c

    .line 53
    :cond_34
    new-instance v9, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    const-string v10, "( "

    .line 56
    .line 57
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    new-instance v10, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v11, "SELECT * FROM "

    .line 63
    .line 64
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string v3, ") "

    .line 85
    .line 86
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    :goto_5c
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string v3, " ON "

    .line 100
    .line 101
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mSelfColumnNameToMatch:Ljava/lang/String;

    .line 108
    .line 109
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    const-string v2, " = "

    .line 113
    .line 114
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoiningColumnNameToMatch:Ljava/lang/String;

    .line 124
    .line 125
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mAttachedJoins:Ljava/util/List;

    .line 129
    .line 130
    if-nez v0, :cond_84

    .line 131
    .line 132
    goto :goto_c0

    .line 133
    :cond_84
    new-instance v0, Ljava/lang/StringBuilder;

    .line 134
    .line 135
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 136
    .line 137
    .line 138
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mAttachedJoins:Ljava/util/List;

    .line 139
    .line 140
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    :goto_8f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 145
    .line 146
    .line 147
    move-result v2

    .line 148
    if-eqz v2, :cond_bc

    .line 149
    .line 150
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    check-cast v2, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 155
    .line 156
    if-eqz p1, :cond_b0

    .line 157
    .line 158
    iget-object v3, v2, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mSelfTableName:Ljava/lang/String;

    .line 159
    .line 160
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 161
    .line 162
    .line 163
    move-result v3

    .line 164
    if-eqz v3, :cond_b0

    .line 165
    .line 166
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v2, v6}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->getJoinCommand(Z)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    goto :goto_8f

    .line 177
    :cond_b0
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    const/4 v3, 0x0

    .line 181
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->getJoinCommand(Z)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    goto :goto_8f

    .line 189
    :cond_bc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v7

    .line 193
    :goto_c0
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p0

    .line 200
    return-object p0
.end method
