.class public Lcom/android/server/perf/config/PerfConfig;
.super Ljava/lang/Object;
.source "PerfConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/perf/config/PerfConfig$Optimization;
    }
.end annotation


# static fields
.field private static final CHARGE_TYPE_18W:Ljava/lang/String; = "18w"

.field private static final CHARGE_TYPE_33W:Ljava/lang/String; = "33W"

.field private static final TAG:Ljava/lang/String; = "PerfConfig"

.field private static final mDebug:Z


# instance fields
.field mAppOpts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/perf/config/PerfConfig$Optimization;",
            ">;"
        }
    .end annotation
.end field

.field mDevThermalCfg:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    const-string v0, "PerfConfig"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/perf/config/PerfConfig;->mDebug:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/perf/config/PerfConfig;->mDevThermalCfg:Landroid/util/SparseArray;

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    return-void
.end method

.method private dumpConfigOpt()V
    .registers 4

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 156
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "Performance config:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    const-string v1, "Thermal config:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/server/perf/config/PerfConfig;->mDevThermalCfg:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    const-string v1, "App config:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    iget-object v1, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    new-instance v2, Lcom/android/server/perf/config/PerfConfig$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/perf/config/PerfConfig$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuilder;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 167
    const-string v1, "PerfConfig"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-void
.end method

.method static synthetic lambda$dumpConfigOpt$0(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/android/server/perf/config/PerfConfig$Optimization;)V
    .registers 4
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "k"    # Ljava/lang/String;
    .param p2, "v"    # Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 163
    const-string v0, "pkg:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    const-string v0, "  opt:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 165
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    return-void
.end method

.method public static parse(Ljava/io/File;)Lcom/android/server/perf/config/PerfConfig;
    .registers 3
    .param p0, "config"    # Ljava/io/File;

    .line 35
    new-instance v0, Lcom/android/server/perf/config/PerfConfig;

    invoke-direct {v0}, Lcom/android/server/perf/config/PerfConfig;-><init>()V

    .line 38
    .local v0, "perfConfig":Lcom/android/server/perf/config/PerfConfig;
    :try_start_5
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 39
    .local v1, "in":Ljava/io/FileInputStream;
    invoke-direct {v0, v1}, Lcom/android/server/perf/config/PerfConfig;->parse(Ljava/io/InputStream;)V
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_d} :catch_e

    .line 42
    .end local v1    # "in":Ljava/io/FileInputStream;
    goto :goto_f

    .line 40
    :catch_e
    move-exception v1

    .line 43
    :goto_f
    return-object v0
.end method

.method private parse(Ljava/io/InputStream;)V
    .registers 10
    .param p1, "inputStream"    # Ljava/io/InputStream;

    .line 51
    const-string v0, "PerfConfig"

    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    .line 54
    .local v1, "parser":Lorg/xmlpull/v1/XmlPullParser;
    :try_start_6
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 55
    invoke-static {v1}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 56
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    .line 58
    .local v2, "type":I
    const/4 v3, 0x2

    if-ne v2, v3, :cond_6d

    .line 62
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "perf-optimization"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_65

    .line 66
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    .line 67
    .local v4, "outerDepth":I
    const-string v5, "version"

    const/4 v6, 0x0

    invoke-interface {v1, v6, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 68
    .local v5, "version":Ljava/lang/String;
    :goto_30
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    move v2, v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_60

    const/4 v6, 0x3

    if-ne v2, v6, :cond_41

    .line 69
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v6

    if-le v6, v4, :cond_60

    .line 70
    :cond_41
    if-eq v2, v3, :cond_44

    .line 71
    goto :goto_30

    .line 74
    :cond_44
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    .line 75
    .local v6, "name":Ljava/lang/String;
    const-string v7, "thermal-config"

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_54

    .line 76
    invoke-direct {p0, v1}, Lcom/android/server/perf/config/PerfConfig;->parseThermalConfig(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_5f

    .line 77
    :cond_54
    const-string v7, "optimization"

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    .line 78
    invoke-direct {p0, v1}, Lcom/android/server/perf/config/PerfConfig;->parseAppOptimization(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_5f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_5f} :catch_85
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_5f} :catch_77
    .catchall {:try_start_6 .. :try_end_5f} :catchall_75

    .line 80
    .end local v6    # "name":Ljava/lang/String;
    :cond_5f
    :goto_5f
    goto :goto_30

    .line 86
    .end local v2    # "type":I
    .end local v4    # "outerDepth":I
    .end local v5    # "version":Ljava/lang/String;
    :cond_60
    sget-boolean v0, Lcom/android/server/perf/config/PerfConfig;->mDebug:Z

    if-eqz v0, :cond_95

    .line 87
    goto :goto_92

    .line 63
    .restart local v2    # "type":I
    :cond_65
    :try_start_65
    new-instance v3, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v4, "Unexpected start tag in config"

    invoke-direct {v3, v4}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v1    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local p0    # "this":Lcom/android/server/perf/config/PerfConfig;
    .end local p1    # "inputStream":Ljava/io/InputStream;
    throw v3

    .line 59
    .restart local v1    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local p0    # "this":Lcom/android/server/perf/config/PerfConfig;
    .restart local p1    # "inputStream":Ljava/io/InputStream;
    :cond_6d
    new-instance v3, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v4, "No start tag found"

    invoke-direct {v3, v4}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v1    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local p0    # "this":Lcom/android/server/perf/config/PerfConfig;
    .end local p1    # "inputStream":Ljava/io/InputStream;
    throw v3
    :try_end_75
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_65 .. :try_end_75} :catch_85
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_75} :catch_77
    .catchall {:try_start_65 .. :try_end_75} :catchall_75

    .line 86
    .end local v2    # "type":I
    .restart local v1    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local p0    # "this":Lcom/android/server/perf/config/PerfConfig;
    .restart local p1    # "inputStream":Ljava/io/InputStream;
    :catchall_75
    move-exception v0

    goto :goto_96

    .line 83
    :catch_77
    move-exception v2

    .line 84
    .local v2, "e":Ljava/io/IOException;
    :try_start_78
    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7f
    .catchall {:try_start_78 .. :try_end_7f} :catchall_75

    .line 86
    nop

    .end local v2    # "e":Ljava/io/IOException;
    sget-boolean v0, Lcom/android/server/perf/config/PerfConfig;->mDebug:Z

    if-eqz v0, :cond_95

    .line 87
    goto :goto_92

    .line 81
    :catch_85
    move-exception v2

    .line 82
    .local v2, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_86
    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8d
    .catchall {:try_start_86 .. :try_end_8d} :catchall_75

    .line 86
    nop

    .end local v2    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    sget-boolean v0, Lcom/android/server/perf/config/PerfConfig;->mDebug:Z

    if-eqz v0, :cond_95

    .line 87
    :goto_92
    invoke-direct {p0}, Lcom/android/server/perf/config/PerfConfig;->dumpConfigOpt()V

    .line 90
    :cond_95
    return-void

    .line 86
    :goto_96
    sget-boolean v2, Lcom/android/server/perf/config/PerfConfig;->mDebug:Z

    if-eqz v2, :cond_9d

    .line 87
    invoke-direct {p0}, Lcom/android/server/perf/config/PerfConfig;->dumpConfigOpt()V

    .line 89
    :cond_9d
    throw v0
.end method

.method private parseAppOptimization(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 8
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    const-string v0, "name"

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    .local v0, "name":Ljava/lang/String;
    const-string v2, "parent"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "parent":Ljava/lang/String;
    const-string v3, "refs"

    invoke-interface {p1, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 118
    .local v1, "reference":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/android/server/perf/config/PerfConfig;->parseOptimization(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v3

    .line 119
    .local v3, "opt":Lcom/android/server/perf/config/PerfConfig$Optimization;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    .line 120
    iget-object v4, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 121
    .local v4, "parentOpts":Lcom/android/server/perf/config/PerfConfig$Optimization;
    if-eqz v4, :cond_2f

    .line 122
    invoke-virtual {v4}, Lcom/android/server/perf/config/PerfConfig$Optimization;->copy()Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v5

    .line 123
    .local v5, "optCopy":Lcom/android/server/perf/config/PerfConfig$Optimization;
    invoke-virtual {v5, v3}, Lcom/android/server/perf/config/PerfConfig$Optimization;->overrideOpt(Lcom/android/server/perf/config/PerfConfig$Optimization;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v3

    .line 125
    .end local v4    # "parentOpts":Lcom/android/server/perf/config/PerfConfig$Optimization;
    .end local v5    # "optCopy":Lcom/android/server/perf/config/PerfConfig$Optimization;
    :cond_2f
    goto :goto_44

    :cond_30
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 126
    iget-object v4, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 127
    .local v4, "refOpts":Lcom/android/server/perf/config/PerfConfig$Optimization;
    if-eqz v4, :cond_44

    .line 128
    invoke-virtual {v4}, Lcom/android/server/perf/config/PerfConfig$Optimization;->copy()Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v3

    .line 132
    .end local v4    # "refOpts":Lcom/android/server/perf/config/PerfConfig$Optimization;
    :cond_44
    :goto_44
    iget-object v4, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    invoke-interface {v4, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    return-void
.end method

.method private parseOptimization(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/perf/config/PerfConfig$Optimization;
    .registers 9
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    new-instance v0, Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-direct {v0}, Lcom/android/server/perf/config/PerfConfig$Optimization;-><init>()V

    .line 137
    .local v0, "opt":Lcom/android/server/perf/config/PerfConfig$Optimization;
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    .line 139
    .local v1, "outerDepth":I
    :goto_9
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    move v3, v2

    .local v3, "type":I
    const/4 v4, 0x3

    if-ne v2, v4, :cond_19

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    if-le v2, v1, :cond_18

    goto :goto_19

    .line 151
    :cond_18
    return-object v0

    .line 140
    :cond_19
    :goto_19
    const/4 v2, 0x2

    if-eq v3, v2, :cond_1d

    .line 141
    goto :goto_9

    .line 144
    :cond_1d
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 145
    .local v2, "name":Ljava/lang/String;
    const-string v4, "thermal"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 146
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    .line 147
    .local v4, "thermalName":Ljava/lang/String;
    iget-object v5, p0, Lcom/android/server/perf/config/PerfConfig;->mDevThermalCfg:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v5

    .line 148
    .local v5, "index":I
    iget-object v6, p0, Lcom/android/server/perf/config/PerfConfig;->mDevThermalCfg:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v6

    iput v6, v0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    .line 150
    .end local v2    # "name":Ljava/lang/String;
    .end local v4    # "thermalName":Ljava/lang/String;
    .end local v5    # "index":I
    :cond_3b
    goto :goto_9
.end method

.method private parseThermalConfig(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 9
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    const-string v0, "ro.boot.chg_power"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "33"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 94
    const-string v0, "33W"

    goto :goto_13

    :cond_11
    const-string v0, "18w"

    .line 95
    .local v0, "chargeType":Ljava/lang/String;
    :goto_13
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    .line 97
    .local v1, "outerDepth":I
    :cond_17
    :goto_17
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    move v3, v2

    .local v3, "type":I
    const/4 v4, 0x3

    if-ne v2, v4, :cond_27

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    if-le v2, v1, :cond_26

    goto :goto_27

    .line 111
    :cond_26
    return-void

    .line 98
    :cond_27
    :goto_27
    const/4 v2, 0x2

    if-eq v3, v2, :cond_2b

    .line 99
    goto :goto_17

    .line 102
    :cond_2b
    const-string v2, "config"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 103
    const-string v2, "name"

    const/4 v4, 0x0

    invoke-interface {p1, v4, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 104
    .local v2, "policyName":Ljava/lang/String;
    const-string v5, "policy"

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 105
    .local v5, "policyConfig":I
    const-string v6, "charge"

    invoke-interface {p1, v4, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 106
    .local v4, "charge":Ljava/lang/String;
    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_59

    .line 107
    iget-object v6, p0, Lcom/android/server/perf/config/PerfConfig;->mDevThermalCfg:Landroid/util/SparseArray;

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 109
    .end local v2    # "policyName":Ljava/lang/String;
    .end local v4    # "charge":Ljava/lang/String;
    .end local v5    # "policyConfig":I
    :cond_59
    goto :goto_17
.end method


# virtual methods
.method public findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 47
    iget-object v0, p0, Lcom/android/server/perf/config/PerfConfig;->mAppOpts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/perf/config/PerfConfig$Optimization;

    return-object v0
.end method
