.class public Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mColumnNames:Ljava/util/List;

.field public mDistinct:Z

.field public mExtraReadRequests:Ljava/util/List;

.field public mFinalLimit:Ljava/lang/Integer;

.field public mFinalOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

.field public mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

.field public mLimit:Ljava/lang/Integer;

.field public mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

.field public final mPostJoinWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

.field public final mTableName:Ljava/lang/String;

.field public mUnionReadRequests:Ljava/util/List;

.field public final mUnionType:Ljava/lang/String;

.field public mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 5
    .line 6
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 12
    .line 13
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mPostJoinWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 22
    .line 23
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 24
    .line 25
    invoke-direct {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 29
    .line 30
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 31
    .line 32
    invoke-direct {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 39
    .line 40
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 41
    .line 42
    const-string v0, " UNION ALL "

    .line 43
    .line 44
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionType:Ljava/lang/String;

    .line 45
    .line 46
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mTableName:Ljava/lang/String;

    .line 47
    .line 48
    return-void
.end method


# virtual methods
.method public final buildReadQuery(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mTableName:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 25
    .line 26
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->getOrderBy()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 34
    .line 35
    if-nez p1, :cond_27

    .line 36
    .line 37
    const-string p0, ""

    .line 38
    .line 39
    goto :goto_37

    .line 40
    :cond_27
    new-instance p1, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    const-string v1, " LIMIT "

    .line 43
    .line 44
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    :goto_37
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    return-object p0
.end method

.method public getReadCommand()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 87
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getReadCommand(Z)Ljava/lang/String;
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionReadRequests:Ljava/util/List;

    .line 2
    .line 3
    if-eqz v0, :cond_51

    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_51

    .line 10
    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 14
    .line 15
    .line 16
    if-eqz p1, :cond_16

    .line 17
    .line 18
    const-string v1, "SELECT COUNT(*) FROM ("

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    :cond_16
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionReadRequests:Ljava/util/List;

    .line 24
    .line 25
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    const-string v3, ")"

    .line 34
    .line 35
    if-eqz v2, :cond_3f

    .line 36
    .line 37
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    check-cast v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 42
    .line 43
    const-string v4, "SELECT * FROM ("

    .line 44
    .line 45
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionType:Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    goto :goto_1c

    .line 64
    :cond_3f
    const/4 v1, 0x0

    .line 65
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadQuery(Z)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    if-eqz p1, :cond_4c

    .line 73
    .line 74
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    :cond_4c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0

    .line 82
    :cond_51
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadQuery(Z)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    return-object p0
.end method

.method public final getReadQuery(Z)Ljava/lang/String;
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SELECT "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    if-eqz p1, :cond_e

    .line 9
    .line 10
    const-string v1, "COUNT("

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    :cond_e
    iget-boolean v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 16
    .line 17
    if-eqz v1, :cond_17

    .line 18
    .line 19
    const-string v1, "DISTINCT "

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    :cond_17
    iget-boolean v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 25
    .line 26
    const-string v2, "*"

    .line 27
    .line 28
    if-nez v1, :cond_23

    .line 29
    .line 30
    if-eqz p1, :cond_23

    .line 31
    .line 32
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    goto :goto_38

    .line 36
    :cond_23
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 37
    .line 38
    if-eqz v1, :cond_35

    .line 39
    .line 40
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-nez v1, :cond_35

    .line 45
    .line 46
    const-string v1, ","

    .line 47
    .line 48
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 49
    .line 50
    invoke-static {v1, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    :cond_35
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    :goto_38
    if-eqz p1, :cond_3f

    .line 58
    .line 59
    const-string p1, ")"

    .line 60
    .line 61
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    :cond_3f
    const-string p1, " FROM "

    .line 65
    .line 66
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 74
    .line 75
    if-eqz v0, :cond_83

    .line 76
    .line 77
    const-string v0, "SELECT * FROM "

    .line 78
    .line 79
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->buildReadQuery(Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 84
    .line 85
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const-string p1, "( "

    .line 97
    .line 98
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    const-string p1, " ) AS inner_query_result "

    .line 105
    .line 106
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const/4 p1, 0x1

    .line 110
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->getJoinCommand(Z)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mPostJoinWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 122
    .line 123
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    goto :goto_b7

    .line 132
    :cond_83
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 133
    .line 134
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->getOrderBy()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    if-nez v0, :cond_a3

    .line 143
    .line 144
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 145
    .line 146
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->getOrderBy()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 151
    .line 152
    .line 153
    move-result v0

    .line 154
    if-eqz v0, :cond_9c

    .line 155
    .line 156
    goto :goto_a3

    .line 157
    :cond_9c
    const-string p0, "Without a join clause only one of orderByClause or finalOrderByClause may be set"

    .line 158
    .line 159
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    const/4 p0, 0x0

    .line 163
    return-object p0

    .line 164
    :cond_a3
    :goto_a3
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 165
    .line 166
    if-eqz v0, :cond_b3

    .line 167
    .line 168
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 169
    .line 170
    if-nez v0, :cond_ac

    .line 171
    .line 172
    goto :goto_b3

    .line 173
    :cond_ac
    const-string p0, "Without a join clause only one of the limit or finalLimit may be set"

    .line 174
    .line 175
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    const/4 p0, 0x0

    .line 179
    return-object p0

    .line 180
    :cond_b3
    :goto_b3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->buildReadQuery(Ljava/lang/String;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    :goto_b7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 185
    .line 186
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 193
    .line 194
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->getOrderBy()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object p1

    .line 198
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    iget-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 202
    .line 203
    if-nez p1, :cond_cf

    .line 204
    .line 205
    const-string p0, ""

    .line 206
    .line 207
    goto :goto_df

    .line 208
    :cond_cf
    new-instance p1, Ljava/lang/StringBuilder;

    .line 209
    .line 210
    const-string v1, " LIMIT "

    .line 211
    .line 212
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 216
    .line 217
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    :goto_df
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object p0

    .line 231
    return-object p0
.end method
