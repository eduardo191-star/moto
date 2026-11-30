.class public Lcom/android/server/wm/ComponentLaunchStats;
.super Ljava/lang/Object;
.source "ComponentLaunchStats.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ComponentLaunchStats"


# instance fields
.field private coldCount:I

.field private coldMax:I

.field private coldMin:I

.field private fiveSecCold:I

.field private fiveSecHot:I

.field private fourSecCold:I

.field private fourSecHot:I

.field private moreThanFiveCold:I

.field private moreThanFiveHot:I

.field private oneSecCold:I

.field private oneSecHot:I

.field private final packageName:Ljava/lang/String;

.field private threeSecCold:I

.field private threeSecHot:I

.field private twoSecCold:I

.field private twoSecHot:I

.field private warmCount:I

.field private warmMax:I

.field private warmMin:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "pkg"    # Ljava/lang/String;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    .line 39
    return-void
.end method

.method private computeColdStats(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 7
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 53
    const-string v0, "ComponentLaunchStats"

    const-string v1, "SELECT COUNT(*), MAX(duration), MIN(duration), SUM(CASE WHEN duration < 1000 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 1000 AND 1999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 2000 AND 2999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 3000 AND 3999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 4000 AND 4999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration >= 5000 THEN 1 ELSE 0 END) FROM launch_info WHERE package=? AND type=\'cold\'"

    .line 63
    .local v1, "query":Ljava/lang/String;
    :try_start_4
    const-string v2, "SELECT COUNT(*), MAX(duration), MIN(duration), SUM(CASE WHEN duration < 1000 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 1000 AND 1999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 2000 AND 2999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 3000 AND 3999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 4000 AND 4999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration >= 5000 THEN 1 ELSE 0 END) FROM launch_info WHERE package=? AND type=\'cold\'"

    iget-object v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_73

    .line 64
    .local v2, "cursor":Landroid/database/Cursor;
    :try_start_10
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_59

    .line 65
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldCount:I

    .line 66
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldMax:I

    .line 67
    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldMin:I

    .line 68
    const/4 v3, 0x3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->oneSecCold:I

    .line 69
    const/4 v3, 0x4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->twoSecCold:I

    .line 70
    const/4 v3, 0x5

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->threeSecCold:I

    .line 71
    const/4 v3, 0x6

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->fourSecCold:I

    .line 72
    const/4 v3, 0x7

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->fiveSecCold:I

    .line 73
    const/16 v3, 0x8

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->moreThanFiveCold:I

    goto :goto_6f

    .line 63
    :catchall_57
    move-exception v3

    goto :goto_75

    .line 75
    :cond_59
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No cold launch data for package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catchall {:try_start_10 .. :try_end_6f} :catchall_57

    .line 77
    :goto_6f
    :try_start_6f
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_72} :catch_73

    .line 79
    .end local v2    # "cursor":Landroid/database/Cursor;
    goto :goto_96

    .line 77
    :catch_73
    move-exception v2

    goto :goto_81

    .line 63
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :goto_75
    if-eqz v2, :cond_7f

    :try_start_77
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_7b

    goto :goto_7f

    :catchall_7b
    move-exception v4

    :try_start_7c
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7f
    :goto_7f
    nop

    .end local v1    # "query":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/wm/ComponentLaunchStats;
    .end local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    throw v3
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_81} :catch_73

    .line 77
    .end local v2    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "query":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/wm/ComponentLaunchStats;
    .restart local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_81
    nop

    .line 78
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to compute cold stats: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_96
    return-void
.end method

.method private computeWarmStats(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 7
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 86
    const-string v0, "ComponentLaunchStats"

    const-string v1, "SELECT COUNT(*), MAX(duration), MIN(duration), SUM(CASE WHEN duration < 1000 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 1000 AND 1999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 2000 AND 2999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 3000 AND 3999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 4000 AND 4999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration >= 5000 THEN 1 ELSE 0 END) FROM launch_info WHERE package=? AND type=\'warm\'"

    .line 96
    .local v1, "query":Ljava/lang/String;
    :try_start_4
    const-string v2, "SELECT COUNT(*), MAX(duration), MIN(duration), SUM(CASE WHEN duration < 1000 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 1000 AND 1999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 2000 AND 2999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 3000 AND 3999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration BETWEEN 4000 AND 4999 THEN 1 ELSE 0 END), SUM(CASE WHEN duration >= 5000 THEN 1 ELSE 0 END) FROM launch_info WHERE package=? AND type=\'warm\'"

    iget-object v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_73

    .line 97
    .local v2, "cursor":Landroid/database/Cursor;
    :try_start_10
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_59

    .line 98
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmCount:I

    .line 99
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmMax:I

    .line 100
    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmMin:I

    .line 101
    const/4 v3, 0x3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->oneSecHot:I

    .line 102
    const/4 v3, 0x4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->twoSecHot:I

    .line 103
    const/4 v3, 0x5

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->threeSecHot:I

    .line 104
    const/4 v3, 0x6

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->fourSecHot:I

    .line 105
    const/4 v3, 0x7

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->fiveSecHot:I

    .line 106
    const/16 v3, 0x8

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ComponentLaunchStats;->moreThanFiveHot:I

    goto :goto_6f

    .line 96
    :catchall_57
    move-exception v3

    goto :goto_75

    .line 108
    :cond_59
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No warm launch data for package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catchall {:try_start_10 .. :try_end_6f} :catchall_57

    .line 110
    :goto_6f
    :try_start_6f
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_72} :catch_73

    .line 112
    .end local v2    # "cursor":Landroid/database/Cursor;
    goto :goto_96

    .line 110
    :catch_73
    move-exception v2

    goto :goto_81

    .line 96
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :goto_75
    if-eqz v2, :cond_7f

    :try_start_77
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_7b

    goto :goto_7f

    :catchall_7b
    move-exception v4

    :try_start_7c
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7f
    :goto_7f
    nop

    .end local v1    # "query":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/wm/ComponentLaunchStats;
    .end local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    throw v3
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_81} :catch_73

    .line 110
    .end local v2    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "query":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/wm/ComponentLaunchStats;
    .restart local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_81
    nop

    .line 111
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to compute warm stats: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_96
    return-void
.end method


# virtual methods
.method public coldMax()I
    .registers 2

    .line 117
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldMax:I

    return v0
.end method

.method public coldMin()I
    .registers 2

    .line 118
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldMin:I

    return v0
.end method

.method public computeStats(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 45
    invoke-direct {p0, p1}, Lcom/android/server/wm/ComponentLaunchStats;->computeColdStats(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 46
    invoke-direct {p0, p1}, Lcom/android/server/wm/ComponentLaunchStats;->computeWarmStats(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 47
    return-void
.end method

.method public getColdCount()I
    .registers 2

    .line 116
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldCount:I

    return v0
.end method

.method public getFiveSecCold()I
    .registers 2

    .line 123
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->fiveSecCold:I

    return v0
.end method

.method public getFiveSecHot()I
    .registers 2

    .line 133
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->fiveSecHot:I

    return v0
.end method

.method public getFourSecCold()I
    .registers 2

    .line 122
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->fourSecCold:I

    return v0
.end method

.method public getFourSecHot()I
    .registers 2

    .line 132
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->fourSecHot:I

    return v0
.end method

.method public getMoreThanFiveCold()I
    .registers 2

    .line 124
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->moreThanFiveCold:I

    return v0
.end method

.method public getMoreThanFiveHot()I
    .registers 2

    .line 134
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->moreThanFiveHot:I

    return v0
.end method

.method public getOneSecCold()I
    .registers 2

    .line 119
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->oneSecCold:I

    return v0
.end method

.method public getOneSecHot()I
    .registers 2

    .line 129
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->oneSecHot:I

    return v0
.end method

.method public getThreeSecCold()I
    .registers 2

    .line 121
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->threeSecCold:I

    return v0
.end method

.method public getThreeSecHot()I
    .registers 2

    .line 131
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->threeSecHot:I

    return v0
.end method

.method public getTwoSecCold()I
    .registers 2

    .line 120
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->twoSecCold:I

    return v0
.end method

.method public getTwoSecHot()I
    .registers 2

    .line 130
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->twoSecHot:I

    return v0
.end method

.method public getWarmCount()I
    .registers 2

    .line 126
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmCount:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ComponentLaunchStats{pkg=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/ComponentLaunchStats;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", coldCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/ComponentLaunchStats;->coldCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", warmCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public warmMax()I
    .registers 2

    .line 127
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmMax:I

    return v0
.end method

.method public warmMin()I
    .registers 2

    .line 128
    iget v0, p0, Lcom/android/server/wm/ComponentLaunchStats;->warmMin:I

    return v0
.end method
