.class public Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;
.super Ljava/lang/Object;
.source "NetworkStatsMetricsLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;
    }
.end annotation


# instance fields
.field final mDeps:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;

.field mReadIndex:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 54
    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mReadIndex:I

    .line 84
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mDeps:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;)V
    .registers 3

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 54
    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mReadIndex:I

    .line 89
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mDeps:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;

    return-void
.end method

.method private static emptyIfNull([Ljava/lang/String;)[Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    const/4 p0, 0x0

    .line 135
    new-array p0, p0, [Ljava/lang/String;

    :cond_5
    return-object p0
.end method

.method private static getStatsFilesAttributes(Ljava/io/File;Ljava/lang/String;)Landroid/util/Pair;
    .registers 9

    const/4 v0, 0x0

    .line 112
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_5d

    .line 119
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "^"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\\.[0-9]+-[0-9]*$"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    .line 123
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->emptyIfNull([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    move v4, v3

    :goto_30
    if-ge v0, v2, :cond_4f

    aget-object v5, v1, v0

    .line 124
    invoke-virtual {p1, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-nez v6, :cond_3f

    goto :goto_4c

    :cond_3f
    add-int/lit8 v3, v3, 0x1

    .line 128
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v5

    long-to-int v5, v5

    add-int/2addr v4, v5

    :goto_4c
    add-int/lit8 v0, v0, 0x1

    goto :goto_30

    .line 131
    :cond_4f
    new-instance p0, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 112
    :cond_5d
    :goto_5d
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private static prefixToRecorderType(Ljava/lang/String;)I
    .registers 6

    .line 93
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_38

    goto :goto_2f

    :sswitch_f
    const-string v0, "uid"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_18

    goto :goto_2f

    :cond_18
    move v4, v1

    goto :goto_2f

    :sswitch_1a
    const-string v0, "xt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23

    goto :goto_2f

    :cond_23
    move v4, v2

    goto :goto_2f

    :sswitch_25
    const-string v0, "uid_tag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move v4, v3

    :goto_2f
    packed-switch v4, :pswitch_data_46

    return v3

    :pswitch_33
    return v1

    :pswitch_34
    return v2

    :pswitch_35
    const/4 p0, 0x3

    return p0

    nop

    :sswitch_data_38
    .sparse-switch
        -0x19ebf4d5 -> :sswitch_25
        0xefc -> :sswitch_1a
        0x1c450 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_35
        :pswitch_34
        :pswitch_33
    .end packed-switch
.end method


# virtual methods
.method public logRecorderFileReading(Ljava/lang/String;ILjava/io/File;Landroid/net/NetworkStatsCollection;Z)V
    .registers 20

    .line 144
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 146
    invoke-virtual/range {p4 .. p4}, Landroid/net/NetworkStatsCollection;->getEntries()Ljava/util/Map;

    move-result-object v1

    .line 148
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/NetworkStatsCollection$Key;

    .line 149
    iget v3, v3, Landroid/net/NetworkStatsCollection$Key;->uid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 153
    :cond_27
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v12, v3

    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/NetworkStatsHistory;

    .line 154
    invoke-virtual {v3}, Landroid/net/NetworkStatsHistory;->size()I

    move-result v3

    add-int/2addr v12, v3

    goto :goto_31

    :cond_43
    move-object/from16 v4, p3

    .line 157
    invoke-static {v4, p1}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->getStatsFilesAttributes(Ljava/io/File;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    .line 158
    iget-object v4, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mDeps:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;

    invoke-static {p1}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->prefixToRecorderType(Ljava/lang/String;)I

    move-result v5

    iget v6, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mReadIndex:I

    add-int/lit8 v3, v6, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->mReadIndex:I

    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    .line 161
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object p0, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    .line 162
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 163
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v10

    .line 164
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v11

    move/from16 v7, p2

    move/from16 v13, p5

    .line 158
    invoke-virtual/range {v4 .. v13}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;->writeRecorderFileReadingStats(IIIIIIIIZ)V

    return-void
.end method
