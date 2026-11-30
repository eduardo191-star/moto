.class public Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
.super Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;
.source "SynchronizedDescriptiveStatistics.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;-><init>(I)V

    .line 42
    return-void
.end method

.method public constructor <init>(I)V
    .registers 2
    .param p1, "window"    # I

    .line 49
    invoke-direct {p0, p1}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;-><init>(I)V

    .line 50
    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;)V
    .registers 2
    .param p1, "original"    # Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;

    .line 57
    invoke-direct {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;-><init>()V

    .line 58
    invoke-static {p1, p0}, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;->copy(Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;)V

    .line 59
    return-void
.end method

.method public static copy(Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;)V
    .registers 3
    .param p0, "source"    # Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .param p1, "dest"    # Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;

    .line 166
    monitor-enter p0

    .line 167
    :try_start_1
    monitor-enter p1
    :try_end_2
    .catchall {:try_start_1 .. :try_end_2} :catchall_8

    .line 168
    :try_start_2
    invoke-static {p0, p1}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->copy(Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;)V

    .line 169
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_a

    .line 170
    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_8

    .line 171
    return-void

    .line 170
    :catchall_8
    move-exception v0

    goto :goto_d

    .line 169
    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p1
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    .end local p0    # "source":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p1    # "dest":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :try_start_c
    throw v0

    .line 170
    .restart local p0    # "source":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .restart local p1    # "dest":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :goto_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_c .. :try_end_e} :catchall_8

    throw v0
.end method


# virtual methods
.method public declared-synchronized addValue(D)V
    .registers 3
    .param p1, "v"    # D

    monitor-enter p0

    .line 66
    :try_start_1
    invoke-super {p0, p1, p2}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->addValue(D)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 67
    monitor-exit p0

    return-void

    .line 65
    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p1    # "v":D
    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized apply(Lorg/apache/commons/math/stat/descriptive/UnivariateStatistic;)D
    .registers 4
    .param p1, "stat"    # Lorg/apache/commons/math/stat/descriptive/UnivariateStatistic;

    monitor-enter p0

    .line 74
    :try_start_1
    invoke-super {p0, p1}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->apply(Lorg/apache/commons/math/stat/descriptive/UnivariateStatistic;)D

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-wide v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p1    # "stat":Lorg/apache/commons/math/stat/descriptive/UnivariateStatistic;
    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized clear()V
    .registers 2

    monitor-enter p0

    .line 82
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->clear()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 83
    monitor-exit p0

    return-void

    .line 81
    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public bridge synthetic copy()Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;
    .registers 2

    .line 32
    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;->copy()Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized copy()Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .registers 2

    monitor-enter p0

    .line 149
    :try_start_1
    new-instance v0, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;

    invoke-direct {v0}, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;-><init>()V

    .line 151
    .local v0, "result":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    invoke-static {p0, v0}, Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;->copy(Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 152
    monitor-exit p0

    return-object v0

    .line 148
    .end local v0    # "result":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getElement(I)D
    .registers 4
    .param p1, "index"    # I

    monitor-enter p0

    .line 90
    :try_start_1
    invoke-super {p0, p1}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->getElement(I)D

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-wide v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p1    # "index":I
    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getN()J
    .registers 3

    monitor-enter p0

    .line 98
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->getN()J

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-wide v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getStandardDeviation()D
    .registers 3

    monitor-enter p0

    .line 106
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->getStandardDeviation()D

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-wide v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getValues()[D
    .registers 2

    monitor-enter p0

    .line 114
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->getValues()[D

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getWindowSize()I
    .registers 2

    monitor-enter p0

    .line 122
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->getWindowSize()I

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setWindowSize(I)V
    .registers 2
    .param p1, "windowSize"    # I

    monitor-enter p0

    .line 130
    :try_start_1
    invoke-super {p0, p1}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->setWindowSize(I)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 131
    monitor-exit p0

    return-void

    .line 129
    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    .end local p1    # "windowSize":I
    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized toString()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 138
    :try_start_1
    invoke-super {p0}, Lorg/apache/commons/math/stat/descriptive/DescriptiveStatistics;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lorg/apache/commons/math/stat/descriptive/SynchronizedDescriptiveStatistics;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method
