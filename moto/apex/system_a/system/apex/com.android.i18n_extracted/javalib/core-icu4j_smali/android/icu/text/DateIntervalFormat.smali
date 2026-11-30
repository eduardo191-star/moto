.class public Landroid/icu/text/DateIntervalFormat;
.super Landroid/icu/text/UFormat;
.source "DateIntervalFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/text/DateIntervalFormat$FormatOutput;,
        Landroid/icu/text/DateIntervalFormat$SpanField;,
        Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;,
        Landroid/icu/text/DateIntervalFormat$BestMatchInfo;,
        Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;
    }
.end annotation


# static fields
.field private static greylist-max-o LOCAL_PATTERN_CACHE:Landroid/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final whitelist serialVersionUID:J = 0x1L


# instance fields
.field private blacklist fCapitalizationSetting:Landroid/icu/text/DisplayContext;

.field private greylist-max-o fDateFormat:Landroid/icu/text/SimpleDateFormat;

.field private greylist-max-o fDatePattern:Ljava/lang/String;

.field private greylist-max-o fDateTimeFormat:Ljava/lang/String;

.field private greylist-max-o fFromCalendar:Landroid/icu/util/Calendar;

.field private greylist-max-o fInfo:Landroid/icu/text/DateIntervalInfo;

.field private transient greylist-max-o fIntervalPatterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o fSkeleton:Ljava/lang/String;

.field private greylist-max-o fTimePattern:Ljava/lang/String;

.field private greylist-max-o fToCalendar:Landroid/icu/util/Calendar;

.field private greylist-max-o isDateIntervalInfoDefault:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 428
    new-instance v0, Landroid/icu/impl/SimpleCache;

    invoke-direct {v0}, Landroid/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Landroid/icu/text/DateIntervalFormat;->LOCAL_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    return-void
.end method

.method private constructor greylist-max-r <init>()V
    .registers 2

    .line 487
    invoke-direct {p0}, Landroid/icu/text/UFormat;-><init>()V

    .line 457
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    .line 468
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    .line 473
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    .line 474
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    .line 475
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 480
    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    .line 488
    return-void
.end method

.method public constructor greylist-max-o <init>(Ljava/lang/String;Landroid/icu/text/DateIntervalInfo;Landroid/icu/text/SimpleDateFormat;)V
    .registers 6
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "dtItvInfo"    # Landroid/icu/text/DateIntervalInfo;
    .param p3, "simpleDateFormat"    # Landroid/icu/text/SimpleDateFormat;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 510
    invoke-direct {p0}, Landroid/icu/text/UFormat;-><init>()V

    .line 457
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    .line 468
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    .line 473
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    .line 474
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    .line 475
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 480
    sget-object v1, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    iput-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    .line 511
    iput-object p3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 513
    invoke-virtual {p2}, Landroid/icu/text/DateIntervalInfo;->freeze()Landroid/icu/text/DateIntervalInfo;

    .line 514
    iput-object p1, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    .line 515
    iput-object p2, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 516
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/icu/text/DateIntervalFormat;->isDateIntervalInfoDefault:Z

    .line 517
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1}, Landroid/icu/text/SimpleDateFormat;->getCalendar()Landroid/icu/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/util/Calendar;

    iput-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    .line 518
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1}, Landroid/icu/text/SimpleDateFormat;->getCalendar()Landroid/icu/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/util/Calendar;

    iput-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    .line 519
    invoke-direct {p0, v0}, Landroid/icu/text/DateIntervalFormat;->initializePattern(Landroid/icu/impl/ICUCache;)V

    .line 520
    return-void
.end method

.method private constructor greylist-max-o <init>(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/SimpleDateFormat;)V
    .registers 5
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "locale"    # Landroid/icu/util/ULocale;
    .param p3, "simpleDateFormat"    # Landroid/icu/text/SimpleDateFormat;

    .line 524
    invoke-direct {p0}, Landroid/icu/text/UFormat;-><init>()V

    .line 457
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    .line 468
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    .line 473
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    .line 474
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    .line 475
    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 480
    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    .line 525
    iput-object p3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 526
    iput-object p1, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    .line 527
    new-instance v0, Landroid/icu/text/DateIntervalInfo;

    invoke-direct {v0, p2}, Landroid/icu/text/DateIntervalInfo;-><init>(Landroid/icu/util/ULocale;)V

    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo;->freeze()Landroid/icu/text/DateIntervalInfo;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 528
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/text/DateIntervalFormat;->isDateIntervalInfoDefault:Z

    .line 529
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->getCalendar()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/util/Calendar;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    .line 530
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->getCalendar()Landroid/icu/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/util/Calendar;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    .line 531
    sget-object v0, Landroid/icu/text/DateIntervalFormat;->LOCAL_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    invoke-direct {p0, v0}, Landroid/icu/text/DateIntervalFormat;->initializePattern(Landroid/icu/impl/ICUCache;)V

    .line 532
    return-void
.end method

.method private static blacklist adjustFieldWidth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 23
    .param p0, "inputSkeleton"    # Ljava/lang/String;
    .param p1, "bestMatchSkeleton"    # Ljava/lang/String;
    .param p2, "bestMatchIntervalPattern"    # Ljava/lang/String;
    .param p3, "differenceInfo"    # I
    .param p4, "suppressDayPeriodField"    # Z

    .line 2076
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    if-nez v1, :cond_8

    .line 2077
    const/4 v2, 0x0

    return-object v2

    .line 2079
    :cond_8
    const/16 v2, 0x3a

    new-array v3, v2, [I

    .line 2080
    .local v3, "inputSkeletonFieldWidth":[I
    new-array v2, v2, [I

    .line 2096
    .local v2, "bestMatchSkeletonFieldWidth":[I
    const/16 v4, 0x41

    .line 2098
    .local v4, "PATTERN_CHAR_BASE":I
    invoke-static {v0, v3}, Landroid/icu/text/DateIntervalInfo;->parseSkeleton(Ljava/lang/String;[I)V

    .line 2099
    move-object/from16 v5, p1

    invoke-static {v5, v2}, Landroid/icu/text/DateIntervalInfo;->parseSkeleton(Ljava/lang/String;[I)V

    .line 2100
    const-string v6, "a"

    const/4 v7, -0x1

    if-eqz p4, :cond_70

    .line 2101
    const-string v8, " a"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    const-string v10, ""

    if-eq v9, v7, :cond_2c

    .line 2102
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .local v1, "bestMatchIntervalPattern":Ljava/lang/String;
    goto :goto_6c

    .line 2103
    .end local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_2c
    const-string v8, "\u00a0a"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_39

    .line 2104
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    goto :goto_6c

    .line 2105
    .end local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_39
    const-string v8, "\u202fa"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_46

    .line 2106
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    goto :goto_6c

    .line 2107
    .end local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_46
    const-string v8, "a "

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_53

    .line 2108
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    goto :goto_6c

    .line 2109
    .end local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_53
    const-string v8, "a\u00a0"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_60

    .line 2110
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    goto :goto_6c

    .line 2111
    .end local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_60
    const-string v8, "a\u202f"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v7, :cond_6c

    .line 2112
    invoke-static {v1, v8, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2114
    .end local p2    # "bestMatchIntervalPattern":Ljava/lang/String;
    .restart local v1    # "bestMatchIntervalPattern":Ljava/lang/String;
    :cond_6c
    :goto_6c
    invoke-static {v1, v6, v10}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2116
    :cond_70
    const/4 v8, 0x2

    const/16 v9, 0x7a

    const/16 v10, 0x62

    move/from16 v11, p3

    if-ne v11, v8, :cond_b3

    .line 2117
    invoke-virtual {v0, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v7, :cond_87

    .line 2118
    const-string v8, "v"

    const-string v12, "z"

    invoke-static {v1, v8, v12}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2120
    :cond_87
    const/16 v8, 0x4b

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v7, :cond_97

    .line 2121
    const-string v8, "h"

    const-string v12, "K"

    invoke-static {v1, v8, v12}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2123
    :cond_97
    const/16 v8, 0x6b

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v7, :cond_a7

    .line 2124
    const-string v8, "H"

    const-string v12, "k"

    invoke-static {v1, v8, v12}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2126
    :cond_a7
    invoke-virtual {v0, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v7, :cond_b3

    .line 2127
    const-string v8, "b"

    invoke-static {v1, v6, v8}, Landroid/icu/text/DateIntervalFormat;->findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2130
    :cond_b3
    const/16 v6, 0x61

    invoke-virtual {v1, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    const/4 v12, 0x1

    if-eq v8, v7, :cond_c6

    rsub-int/lit8 v8, v4, 0x61

    aget v8, v2, v8

    if-nez v8, :cond_c6

    .line 2131
    rsub-int/lit8 v8, v4, 0x61

    aput v12, v2, v8

    .line 2133
    :cond_c6
    invoke-virtual {v1, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v7, :cond_d6

    rsub-int/lit8 v7, v4, 0x62

    aget v7, v2, v7

    if-nez v7, :cond_d6

    .line 2134
    rsub-int/lit8 v7, v4, 0x62

    aput v12, v2, v7

    .line 2137
    :cond_d6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2140
    .local v7, "adjustedPtn":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .line 2141
    .local v8, "inQuote":Z
    const/4 v10, 0x0

    .line 2142
    .local v10, "prevCh":C
    const/4 v13, 0x0

    .line 2145
    .local v13, "count":I
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    .line 2146
    .local v14, "adjustedPtnLength":I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_e3
    const/16 v12, 0x4c

    if-ge v15, v14, :cond_162

    .line 2147
    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v9

    .line 2148
    .local v9, "ch":C
    if-eq v9, v10, :cond_117

    if-lez v13, :cond_117

    .line 2150
    move/from16 v16, v10

    .line 2151
    .local v16, "skeletonChar":C
    move/from16 v6, v16

    .end local v16    # "skeletonChar":C
    .local v6, "skeletonChar":C
    if-ne v6, v12, :cond_f8

    .line 2153
    const/16 v16, 0x4d

    .end local v6    # "skeletonChar":C
    .restart local v16    # "skeletonChar":C
    goto :goto_fa

    .line 2151
    .end local v16    # "skeletonChar":C
    .restart local v6    # "skeletonChar":C
    :cond_f8
    move/from16 v16, v6

    .line 2155
    .end local v6    # "skeletonChar":C
    .restart local v16    # "skeletonChar":C
    :goto_fa
    sub-int v6, v16, v4

    aget v6, v2, v6

    .line 2156
    .local v6, "fieldCount":I
    sub-int v12, v16, v4

    aget v12, v3, v12

    .line 2157
    .local v12, "inputFieldCount":I
    if-ne v6, v13, :cond_116

    if-le v12, v6, :cond_116

    .line 2158
    sub-int v13, v12, v6

    .line 2159
    const/16 v17, 0x0

    move/from16 v0, v17

    .local v0, "j":I
    :goto_10c
    if-ge v0, v13, :cond_114

    .line 2160
    invoke-virtual {v7, v15, v10}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 2159
    add-int/lit8 v0, v0, 0x1

    goto :goto_10c

    .line 2162
    .end local v0    # "j":I
    :cond_114
    add-int/2addr v15, v13

    .line 2163
    add-int/2addr v14, v13

    .line 2165
    :cond_116
    const/4 v13, 0x0

    .line 2167
    .end local v6    # "fieldCount":I
    .end local v12    # "inputFieldCount":I
    .end local v16    # "skeletonChar":C
    :cond_117
    const/16 v0, 0x27

    if-ne v9, v0, :cond_13d

    .line 2170
    add-int/lit8 v6, v15, 0x1

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-ge v6, v12, :cond_132

    add-int/lit8 v6, v15, 0x1

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v0, :cond_132

    .line 2171
    add-int/lit8 v15, v15, 0x1

    const/16 v0, 0x61

    const/16 v6, 0x7a

    goto :goto_15a

    .line 2173
    :cond_132
    if-nez v8, :cond_136

    const/4 v0, 0x1

    goto :goto_137

    :cond_136
    const/4 v0, 0x0

    :goto_137
    move v8, v0

    const/16 v0, 0x61

    const/16 v6, 0x7a

    .end local v8    # "inQuote":Z
    .local v0, "inQuote":Z
    goto :goto_15a

    .line 2176
    .end local v0    # "inQuote":Z
    .restart local v8    # "inQuote":Z
    :cond_13d
    if-nez v8, :cond_156

    const/16 v0, 0x61

    if-lt v9, v0, :cond_148

    const/16 v6, 0x7a

    if-le v9, v6, :cond_152

    goto :goto_14a

    :cond_148
    const/16 v6, 0x7a

    :goto_14a
    const/16 v12, 0x41

    if-lt v9, v12, :cond_15a

    const/16 v12, 0x5a

    if-gt v9, v12, :cond_15a

    .line 2179
    :cond_152
    move v10, v9

    .line 2180
    add-int/lit8 v13, v13, 0x1

    goto :goto_15a

    .line 2176
    :cond_156
    const/16 v0, 0x61

    const/16 v6, 0x7a

    .line 2146
    .end local v9    # "ch":C
    :cond_15a
    :goto_15a
    const/4 v9, 0x1

    add-int/2addr v15, v9

    move v12, v9

    move v9, v6

    move v6, v0

    move-object/from16 v0, p0

    goto :goto_e3

    .line 2183
    .end local v15    # "i":I
    :cond_162
    if-lez v13, :cond_180

    .line 2186
    move v0, v10

    .line 2187
    .local v0, "skeletonChar":C
    if-ne v0, v12, :cond_169

    .line 2189
    const/16 v0, 0x4d

    .line 2191
    :cond_169
    sub-int v6, v0, v4

    aget v6, v2, v6

    .line 2192
    .restart local v6    # "fieldCount":I
    sub-int v9, v0, v4

    aget v9, v3, v9

    .line 2193
    .local v9, "inputFieldCount":I
    if-ne v6, v13, :cond_180

    if-le v9, v6, :cond_180

    .line 2194
    sub-int v13, v9, v6

    .line 2195
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_178
    if-ge v12, v13, :cond_180

    .line 2196
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2195
    add-int/lit8 v12, v12, 0x1

    goto :goto_178

    .line 2200
    .end local v0    # "skeletonChar":C
    .end local v6    # "fieldCount":I
    .end local v9    # "inputFieldCount":I
    .end local v12    # "j":I
    :cond_180
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private greylist-max-o concatSingleDate2TimeInterval(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V
    .registers 10
    .param p1, "dtfmt"    # Ljava/lang/String;
    .param p2, "datePattern"    # Ljava/lang/String;
    .param p3, "field"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;)V"
        }
    .end annotation

    .line 2258
    .local p4, "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    sget-object v0, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v0, v0, p3

    .line 2259
    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    .line 2260
    .local v0, "timeItvPtnInfo":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    if-eqz v0, :cond_42

    .line 2261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2262
    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2263
    .local v1, "timeIntervalPattern":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/CharSequence;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    invoke-static {p1, v2, v2, v3}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 2265
    .local v2, "pattern":Ljava/lang/String;
    nop

    .line 2266
    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->firstDateInPtnIsLaterDate()Z

    move-result v3

    .line 2265
    invoke-static {v2, v3}, Landroid/icu/text/DateIntervalInfo;->genPatternInfo(Ljava/lang/String;Z)Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-result-object v0

    .line 2267
    sget-object v3, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v3, v3, p3

    invoke-interface {p4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2272
    .end local v1    # "timeIntervalPattern":Ljava/lang/String;
    .end local v2    # "pattern":Ljava/lang/String;
    :cond_42
    return-void
.end method

.method private final blacklist fallbackFormat(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;ZLjava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 26
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "fromToOnSameDay"    # Z
    .param p4, "appendTo"    # Ljava/lang/StringBuffer;
    .param p5, "pos"    # Ljava/text/FieldPosition;
    .param p6, "output"    # Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Calendar;",
            "Z",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Landroid/icu/text/DateIntervalFormat$FormatOutput;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 1068
    .local p7, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    move-object/from16 v8, p0

    move-object/from16 v9, p4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v10, v0

    .line 1069
    .local v10, "patternSB":Ljava/lang/StringBuilder;
    const/4 v11, 0x0

    if-eqz p3, :cond_17

    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    if-eqz v0, :cond_17

    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    move v0, v11

    :goto_18
    move v12, v0

    .line 1070
    .local v12, "formatDatePlusTimeRange":Z
    if-eqz v12, :cond_87

    .line 1071
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v10, v1, v1}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v13

    .line 1075
    .local v13, "compiledPattern":Ljava/lang/String;
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v14

    .line 1079
    .local v14, "fullPattern":Ljava/lang/String;
    const-wide/16 v0, 0x0

    move-object/from16 v15, p5

    .line 1081
    .end local p5    # "pos":Ljava/text/FieldPosition;
    .local v0, "state":J
    .local v15, "pos":Ljava/text/FieldPosition;
    :goto_2c
    invoke-static {v0, v1, v13, v9}, Landroid/icu/impl/SimpleFormatterImpl$IterInternal;->step(JLjava/lang/CharSequence;Ljava/lang/Appendable;)J

    move-result-wide v16

    .line 1082
    .end local v0    # "state":J
    .local v16, "state":J
    const-wide/16 v0, -0x1

    cmp-long v0, v16, v0

    if-nez v0, :cond_3e

    .line 1083
    nop

    .line 1101
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0, v14}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1102
    .end local v13    # "compiledPattern":Ljava/lang/String;
    .end local v14    # "fullPattern":Ljava/lang/String;
    .end local v16    # "state":J
    goto/16 :goto_9f

    .line 1085
    .restart local v13    # "compiledPattern":Ljava/lang/String;
    .restart local v14    # "fullPattern":Ljava/lang/String;
    .restart local v16    # "state":J
    :cond_3e
    invoke-static/range {v16 .. v17}, Landroid/icu/impl/SimpleFormatterImpl$IterInternal;->getArgIndex(J)I

    move-result v0

    if-nez v0, :cond_61

    .line 1086
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    iget-object v1, v8, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1087
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object v4, v10

    move-object v5, v15

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/DateIntervalFormat;->fallbackFormatRange(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/lang/StringBuilder;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)V

    move-object/from16 v7, p1

    move-object/from16 v6, p7

    goto :goto_71

    .line 1089
    :cond_61
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    iget-object v1, v8, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1090
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    move-object/from16 v7, p1

    move-object/from16 v6, p7

    invoke-virtual {v0, v7, v9, v15, v6}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 1093
    :goto_71
    invoke-virtual {v15}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v0

    if-lez v0, :cond_7d

    .line 1094
    new-instance v0, Ljava/text/FieldPosition;

    invoke-direct {v0, v11}, Ljava/text/FieldPosition;-><init>(I)V

    move-object v15, v0

    .line 1097
    :cond_7d
    iget-object v0, v8, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    sget-object v1, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    invoke-virtual {v0, v1}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    move-wide/from16 v0, v16

    goto :goto_2c

    .line 1103
    .end local v13    # "compiledPattern":Ljava/lang/String;
    .end local v14    # "fullPattern":Ljava/lang/String;
    .end local v15    # "pos":Ljava/text/FieldPosition;
    .end local v16    # "state":J
    .restart local p5    # "pos":Ljava/text/FieldPosition;
    :cond_87
    move-object/from16 v7, p1

    move-object/from16 v6, p7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object v4, v10

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/DateIntervalFormat;->fallbackFormatRange(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/lang/StringBuilder;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)V

    move-object/from16 v15, p5

    .line 1105
    .end local p5    # "pos":Ljava/text/FieldPosition;
    .restart local v15    # "pos":Ljava/text/FieldPosition;
    :goto_9f
    return-object v9
.end method

.method private final blacklist fallbackFormat(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;ZLjava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;Ljava/lang/String;)Ljava/lang/StringBuffer;
    .registers 11
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "fromToOnSameDay"    # Z
    .param p4, "appendTo"    # Ljava/lang/StringBuffer;
    .param p5, "pos"    # Ljava/text/FieldPosition;
    .param p6, "output"    # Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .param p8, "fullPattern"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Calendar;",
            "Z",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Landroid/icu/text/DateIntervalFormat$FormatOutput;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 1134
    .local p7, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v0

    .line 1135
    .local v0, "originalPattern":Ljava/lang/String;
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1, p8}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1136
    invoke-direct/range {p0 .. p7}, Landroid/icu/text/DateIntervalFormat;->fallbackFormat(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;ZLjava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 1137
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1138
    return-object p4
.end method

.method private final blacklist fallbackFormatRange(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/lang/StringBuilder;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)V
    .registers 13
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "appendTo"    # Ljava/lang/StringBuffer;
    .param p4, "patternSB"    # Ljava/lang/StringBuilder;
    .param p5, "pos"    # Ljava/text/FieldPosition;
    .param p6, "output"    # Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Calendar;",
            "Ljava/lang/StringBuffer;",
            "Ljava/lang/StringBuilder;",
            "Ljava/text/FieldPosition;",
            "Landroid/icu/text/DateIntervalFormat$FormatOutput;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)V"
        }
    .end annotation

    .line 1017
    .local p7, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1018
    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo;->getFallbackIntervalPattern()Ljava/lang/String;

    move-result-object v0

    .line 1017
    const/4 v1, 0x2

    invoke-static {v0, p4, v1, v1}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v0

    .line 1019
    .local v0, "compiledPattern":Ljava/lang/String;
    const-wide/16 v1, 0x0

    .line 1021
    .local v1, "state":J
    :goto_d
    invoke-static {v1, v2, v0, p3}, Landroid/icu/impl/SimpleFormatterImpl$IterInternal;->step(JLjava/lang/CharSequence;Ljava/lang/Appendable;)J

    move-result-wide v1

    .line 1022
    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-nez v3, :cond_19

    .line 1023
    nop

    .line 1043
    return-void

    .line 1025
    :cond_19
    invoke-static {v1, v2}, Landroid/icu/impl/SimpleFormatterImpl$IterInternal;->getArgIndex(J)I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2b

    .line 1026
    if-eqz p6, :cond_25

    .line 1027
    invoke-virtual {p6, v4}, Landroid/icu/text/DateIntervalFormat$FormatOutput;->register(I)V

    .line 1029
    :cond_25
    iget-object v3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v3, p1, p3, p5, p7}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    goto :goto_36

    .line 1031
    :cond_2b
    if-eqz p6, :cond_31

    .line 1032
    const/4 v3, 0x1

    invoke-virtual {p6, v3}, Landroid/icu/text/DateIntervalFormat$FormatOutput;->register(I)V

    .line 1034
    :cond_31
    iget-object v3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v3, p2, p3, p5, p7}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 1037
    :goto_36
    invoke-virtual {p5}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v3

    if-lez v3, :cond_42

    .line 1038
    new-instance v3, Ljava/text/FieldPosition;

    invoke-direct {v3, v4}, Ljava/text/FieldPosition;-><init>(I)V

    move-object p5, v3

    .line 1041
    :cond_42
    iget-object v3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    sget-object v4, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    invoke-virtual {v3, v4}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    goto :goto_d
.end method

.method private static greylist-max-o fieldExistsInSkeleton(ILjava/lang/String;)Z
    .registers 5
    .param p0, "field"    # I
    .param p1, "skeleton"    # Ljava/lang/String;

    .line 2283
    sget-object v0, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v0, v0, p0

    .line 2284
    .local v0, "fieldChar":Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 2285
    .local v1, "result":Z
    if-nez v1, :cond_46

    .line 2286
    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2288
    const-string v2, "L"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    goto :goto_46

    .line 2289
    :cond_19
    const-string v2, "y"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 2291
    const-string v2, "U"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "Y"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "u"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "r"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_42

    goto :goto_44

    :cond_42
    const/4 v2, 0x0

    goto :goto_45

    :cond_44
    :goto_44
    const/4 v2, 0x1

    :goto_45
    move v1, v2

    .line 2294
    :cond_46
    :goto_46
    return v1
.end method

.method private static blacklist findReplaceInPattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p0, "targetString"    # Ljava/lang/String;
    .param p1, "strToReplace"    # Ljava/lang/String;
    .param p2, "strToReplaceWith"    # Ljava/lang/String;

    .line 2213
    const-string v0, "\'"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2214
    .local v1, "firstQuoteIndex":I
    if-gez v1, :cond_d

    .line 2215
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2217
    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2218
    .local v2, "result":Ljava/lang/StringBuilder;
    move-object v3, p0

    .line 2220
    .local v3, "source":Ljava/lang/String;
    :goto_13
    if-ltz v1, :cond_43

    .line 2221
    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 2222
    .local v4, "secondQuoteIndex":I
    if-gez v4, :cond_23

    .line 2223
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v4, v5, -0x1

    .line 2226
    :cond_23
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 2227
    .local v5, "unquotedText":Ljava/lang/String;
    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v3, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 2229
    .local v6, "quotedText":Ljava/lang/String;
    invoke-virtual {v5, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2230
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2232
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 2233
    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2234
    .end local v4    # "secondQuoteIndex":I
    .end local v5    # "unquotedText":Ljava/lang/String;
    .end local v6    # "quotedText":Ljava/lang/String;
    goto :goto_13

    .line 2235
    :cond_43
    invoke-virtual {v3, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2236
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private declared-synchronized blacklist formatImpl(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 25
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "appendTo"    # Ljava/lang/StringBuffer;
    .param p4, "pos"    # Ljava/text/FieldPosition;
    .param p5, "output"    # Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Calendar;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Landroid/icu/text/DateIntervalFormat$FormatOutput;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .local p6, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    move-object/from16 v14, p0

    move-object/from16 v0, p1

    move-object/from16 v15, p2

    move-object/from16 v13, p3

    move-object/from16 v12, p4

    move-object/from16 v11, p5

    move-object/from16 v10, p6

    monitor-enter p0

    .line 905
    :try_start_f
    invoke-virtual/range {p1 .. p2}, Landroid/icu/util/Calendar;->isEquivalentTo(Landroid/icu/util/Calendar;)Z

    move-result v1

    if-eqz v1, :cond_17e

    .line 911
    iget-object v1, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    iget-object v2, v14, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    invoke-virtual {v1, v2}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    .line 914
    const/4 v1, -0x1

    .line 916
    .local v1, "field":I
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v15, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    const/16 v5, 0xe

    const/16 v6, 0xd

    const/16 v7, 0xc

    const/16 v8, 0xa

    const/16 v9, 0x9

    const/4 v2, 0x1

    if-eq v3, v4, :cond_37

    .line 917
    const/4 v1, 0x0

    move v3, v1

    goto/16 :goto_a6

    .line 918
    :cond_37
    invoke-virtual {v0, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 919
    invoke-virtual {v15, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_45

    .line 920
    const/4 v1, 0x1

    move v3, v1

    goto/16 :goto_a6

    .line 921
    :cond_45
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    .line 922
    invoke-virtual {v15, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    if-eq v4, v3, :cond_53

    .line 923
    const/4 v1, 0x2

    move v3, v1

    goto :goto_a6

    .line 924
    :cond_53
    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    .line 925
    invoke-virtual {v15, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    if-eq v4, v3, :cond_61

    .line 926
    const/4 v1, 0x5

    move v3, v1

    goto :goto_a6

    .line 927
    :cond_61
    invoke-virtual {v0, v9}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 928
    invoke-virtual {v15, v9}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_6f

    .line 929
    const/16 v1, 0x9

    move v3, v1

    goto :goto_a6

    .line 930
    :cond_6f
    invoke-virtual {v0, v8}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 931
    invoke-virtual {v15, v8}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_7d

    .line 932
    const/16 v1, 0xa

    move v3, v1

    goto :goto_a6

    .line 933
    :cond_7d
    invoke-virtual {v0, v7}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 934
    invoke-virtual {v15, v7}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_8b

    .line 935
    const/16 v1, 0xc

    move v3, v1

    goto :goto_a6

    .line 936
    :cond_8b
    invoke-virtual {v0, v6}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 937
    invoke-virtual {v15, v6}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_99

    .line 938
    const/16 v1, 0xd

    move v3, v1

    goto :goto_a6

    .line 939
    :cond_99
    invoke-virtual {v0, v5}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    .line 940
    invoke-virtual {v15, v5}, Landroid/icu/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_172

    .line 941
    const/16 v1, 0xe

    move v3, v1

    .line 948
    .end local v1    # "field":I
    .local v3, "field":I
    :goto_a6
    if-eq v3, v9, :cond_b3

    if-eq v3, v8, :cond_b3

    if-eq v3, v7, :cond_b3

    if-eq v3, v6, :cond_b3

    if-ne v3, v5, :cond_b1

    goto :goto_b3

    :cond_b1
    const/4 v4, 0x0

    goto :goto_b4

    :cond_b3
    :goto_b3
    move v4, v2

    .line 951
    .local v4, "fromToOnSameDay":Z
    :goto_b4
    iget-object v1, v14, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    sget-object v5, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-object/from16 v16, v1

    .line 954
    .local v16, "intervalPattern":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    if-nez v16, :cond_ea

    .line 955
    iget-object v1, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1, v3}, Landroid/icu/text/SimpleDateFormat;->isFieldUnitIgnored(I)Z

    move-result v1

    if-eqz v1, :cond_d4

    .line 960
    iget-object v1, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1, v0, v13, v12, v10}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v1
    :try_end_d2
    .catchall {:try_start_f .. :try_end_d2} :catchall_18a

    monitor-exit p0

    return-object v1

    .line 963
    .end local p0    # "this":Landroid/icu/text/DateIntervalFormat;
    :cond_d4
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v17, v3

    .end local v3    # "field":I
    .local v17, "field":I
    move-object/from16 v3, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    :try_start_e4
    invoke-direct/range {v1 .. v8}, Landroid/icu/text/DateIntervalFormat;->fallbackFormat(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;ZLjava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v1
    :try_end_e8
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_18a

    monitor-exit p0

    return-object v1

    .line 970
    .end local v17    # "field":I
    .restart local v3    # "field":I
    :cond_ea
    move/from16 v17, v3

    .end local v3    # "field":I
    .restart local v17    # "field":I
    :try_start_ec
    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10f

    .line 972
    nop

    .line 973
    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v1

    .line 972
    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move v8, v4

    move-object/from16 v9, p3

    move-object v3, v10

    move-object/from16 v10, p4

    move-object v2, v11

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object v13, v1

    invoke-direct/range {v5 .. v13}, Landroid/icu/text/DateIntervalFormat;->fallbackFormat(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;ZLjava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1
    :try_end_10d
    .catchall {:try_start_ec .. :try_end_10d} :catchall_18a

    monitor-exit p0

    return-object v1

    .line 977
    :cond_10f
    move-object v3, v10

    move-object v5, v11

    :try_start_111
    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->firstDateInPtnIsLaterDate()Z

    move-result v1

    if-eqz v1, :cond_121

    .line 978
    if-eqz v5, :cond_11c

    .line 979
    invoke-virtual {v5, v2}, Landroid/icu/text/DateIntervalFormat$FormatOutput;->register(I)V

    .line 981
    :cond_11c
    move-object/from16 v1, p2

    .line 982
    .local v1, "firstCal":Landroid/icu/util/Calendar;
    move-object/from16 v2, p1

    .local v2, "secondCal":Landroid/icu/util/Calendar;
    goto :goto_12b

    .line 984
    .end local v1    # "firstCal":Landroid/icu/util/Calendar;
    .end local v2    # "secondCal":Landroid/icu/util/Calendar;
    :cond_121
    if-eqz v5, :cond_127

    .line 985
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/icu/text/DateIntervalFormat$FormatOutput;->register(I)V

    .line 987
    :cond_127
    move-object/from16 v1, p1

    .line 988
    .restart local v1    # "firstCal":Landroid/icu/util/Calendar;
    move-object/from16 v2, p2

    .line 992
    .restart local v2    # "secondCal":Landroid/icu/util/Calendar;
    :goto_12b
    iget-object v6, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v6}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v6

    .line 993
    .local v6, "originalPattern":Ljava/lang/String;
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 994
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    invoke-virtual {v7, v1, v8, v9, v3}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 996
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v7

    if-lez v7, :cond_150

    .line 997
    new-instance v7, Ljava/text/FieldPosition;

    const/4 v10, 0x0

    invoke-direct {v7, v10}, Ljava/text/FieldPosition;-><init>(I)V

    move-object v9, v7

    .line 999
    .end local p4    # "pos":Ljava/text/FieldPosition;
    .local v9, "pos":Ljava/text/FieldPosition;
    :cond_150
    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_16b

    .line 1000
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual/range {v16 .. v16}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    .line 1002
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    sget-object v10, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    invoke-virtual {v7, v10}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    .line 1003
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v7, v2, v8, v9, v3}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 1005
    :cond_16b
    iget-object v7, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v7, v6}, Landroid/icu/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V
    :try_end_170
    .catchall {:try_start_111 .. :try_end_170} :catchall_18a

    .line 1006
    monitor-exit p0

    return-object v8

    .line 946
    .end local v2    # "secondCal":Landroid/icu/util/Calendar;
    .end local v4    # "fromToOnSameDay":Z
    .end local v6    # "originalPattern":Ljava/lang/String;
    .end local v9    # "pos":Ljava/text/FieldPosition;
    .end local v16    # "intervalPattern":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    .end local v17    # "field":I
    .local v1, "field":I
    .restart local p4    # "pos":Ljava/text/FieldPosition;
    :cond_172
    move-object v3, v10

    move-object v5, v11

    move-object v9, v12

    move-object v8, v13

    :try_start_176
    iget-object v2, v14, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v2, v0, v8, v9, v3}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v2
    :try_end_17c
    .catchall {:try_start_176 .. :try_end_17c} :catchall_18a

    monitor-exit p0

    return-object v2

    .line 906
    .end local v1    # "field":I
    :cond_17e
    move-object v3, v10

    move-object v5, v11

    move-object v9, v12

    move-object v8, v13

    :try_start_182
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "can not format on two different calendars"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_18a
    .catchall {:try_start_182 .. :try_end_18a} :catchall_18a

    .line 904
    .end local p1    # "fromCalendar":Landroid/icu/util/Calendar;
    .end local p2    # "toCalendar":Landroid/icu/util/Calendar;
    .end local p3    # "appendTo":Ljava/lang/StringBuffer;
    .end local p4    # "pos":Ljava/text/FieldPosition;
    .end local p5    # "output":Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .end local p6    # "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    :catchall_18a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized blacklist formatIntervalImpl(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 16
    .param p1, "dtInterval"    # Landroid/icu/util/DateInterval;
    .param p2, "appendTo"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;
    .param p4, "output"    # Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/DateInterval;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Landroid/icu/text/DateIntervalFormat$FormatOutput;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .local p5, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    monitor-enter p0

    .line 797
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/DateInterval;->getFromDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 798
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/DateInterval;->getToDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 799
    iget-object v4, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    iget-object v5, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    move-object v3, p0

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v3 .. v9}, Landroid/icu/text/DateIntervalFormat;->formatImpl(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    monitor-exit p0

    return-object v0

    .line 796
    .end local p0    # "this":Landroid/icu/text/DateIntervalFormat;
    .end local p1    # "dtInterval":Landroid/icu/util/DateInterval;
    .end local p2    # "appendTo":Ljava/lang/StringBuffer;
    .end local p3    # "pos":Ljava/text/FieldPosition;
    .end local p4    # "output":Landroid/icu/text/DateIntervalFormat$FormatOutput;
    .end local p5    # "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    :catchall_22
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private greylist-max-o genFallbackPattern(ILjava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)V
    .registers 9
    .param p1, "field"    # I
    .param p2, "skeleton"    # Ljava/lang/String;
    .param p4, "dtpng"    # Landroid/icu/text/DateTimePatternGenerator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;",
            "Landroid/icu/text/DateTimePatternGenerator;",
            ")V"
        }
    .end annotation

    .line 1559
    .local p3, "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    invoke-virtual {p4, p2}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1564
    .local v0, "pattern":Ljava/lang/String;
    new-instance v1, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    iget-object v2, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1565
    invoke-virtual {v2}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v0, v2}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1566
    .local v1, "ptn":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    sget-object v2, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-interface {p3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1568
    return-void
.end method

.method private greylist-max-o genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;
    .registers 16
    .param p1, "field"    # I
    .param p2, "skeleton"    # Ljava/lang/String;
    .param p3, "bestSkeleton"    # Ljava/lang/String;
    .param p4, "differenceInfo"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;)",
            "Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;"
        }
    .end annotation

    .line 1956
    .local p5, "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    const/4 v0, 0x0

    .line 1957
    .local v0, "retValue":Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v1, p3, p1}, Landroid/icu/text/DateIntervalInfo;->getIntervalPattern(Ljava/lang/String;I)Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-result-object v1

    .line 1959
    .local v1, "pattern":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x4a

    const/4 v5, -0x1

    if-nez v1, :cond_bb

    .line 1961
    invoke-static {p3, p1}, Landroid/icu/text/SimpleDateFormat;->isFieldUnitIgnored(Ljava/lang/String;I)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2e

    .line 1962
    new-instance v2, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    iget-object v3, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 1963
    invoke-virtual {v3}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1965
    invoke-virtual {v4}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v4

    invoke-direct {v2, v3, v7, v4}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1966
    .local v2, "ptnInfo":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    sget-object v3, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-interface {p5, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1968
    return-object v7

    .line 1975
    .end local v2    # "ptnInfo":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    :cond_2e
    const/16 v6, 0x9

    if-ne p1, v6, :cond_6a

    .line 1976
    iget-object v6, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    const/16 v8, 0xa

    invoke-virtual {v6, p3, v8}, Landroid/icu/text/DateIntervalInfo;->getIntervalPattern(Ljava/lang/String;I)Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-result-object v1

    .line 1978
    if-eqz v1, :cond_69

    .line 1979
    iget-object v6, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v5, :cond_45

    goto :goto_46

    :cond_45
    move v2, v3

    .line 1980
    .local v2, "suppressDayPeriodField":Z
    :goto_46
    nop

    .line 1981
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v3

    .line 1980
    invoke-static {p2, p3, v3, p4, v2}, Landroid/icu/text/DateIntervalFormat;->adjustFieldWidth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v3

    .line 1982
    .local v3, "part1":Ljava/lang/String;
    nop

    .line 1983
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v4

    .line 1982
    invoke-static {p2, p3, v4, p4, v2}, Landroid/icu/text/DateIntervalFormat;->adjustFieldWidth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v4

    .line 1984
    .local v4, "part2":Ljava/lang/String;
    new-instance v5, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    .line 1985
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->firstDateInPtnIsLaterDate()Z

    move-result v6

    invoke-direct {v5, v3, v4, v6}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v1, v5

    .line 1988
    sget-object v5, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v5, v5, p1

    invoke-interface {p5, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1992
    .end local v2    # "suppressDayPeriodField":Z
    .end local v3    # "part1":Ljava/lang/String;
    .end local v4    # "part2":Ljava/lang/String;
    :cond_69
    return-object v7

    .line 2000
    :cond_6a
    sget-object v6, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v6, v6, p1

    .line 2002
    .local v6, "fieldLetter":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 2003
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2006
    iget-object v7, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v7, p3, p1}, Landroid/icu/text/DateIntervalInfo;->getIntervalPattern(Ljava/lang/String;I)Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-result-object v1

    .line 2007
    if-nez v1, :cond_b3

    if-nez p4, :cond_b3

    .line 2010
    iget-object v7, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v7, p2}, Landroid/icu/text/DateIntervalInfo;->getBestSkeleton(Ljava/lang/String;)Landroid/icu/text/DateIntervalFormat$BestMatchInfo;

    move-result-object v7

    .line 2011
    .local v7, "tmpRetValue":Landroid/icu/text/DateIntervalFormat$BestMatchInfo;
    iget-object v8, v7, Landroid/icu/text/DateIntervalFormat$BestMatchInfo;->bestMatchSkeleton:Ljava/lang/String;

    .line 2012
    .local v8, "tmpBestSkeleton":Ljava/lang/String;
    iget p4, v7, Landroid/icu/text/DateIntervalFormat$BestMatchInfo;->bestMatchDistanceInfo:I

    .line 2013
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_b3

    if-eq p4, v5, :cond_b3

    .line 2014
    iget-object v9, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v9, v8, p1}, Landroid/icu/text/DateIntervalInfo;->getIntervalPattern(Ljava/lang/String;I)Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-result-object v1

    .line 2015
    move-object p3, v8

    .line 2018
    .end local v7    # "tmpRetValue":Landroid/icu/text/DateIntervalFormat$BestMatchInfo;
    .end local v8    # "tmpBestSkeleton":Ljava/lang/String;
    :cond_b3
    if-eqz v1, :cond_bb

    .line 2019
    new-instance v7, Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    invoke-direct {v7, p2, p3}, Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v7

    .line 2022
    .end local v6    # "fieldLetter":Ljava/lang/String;
    :cond_bb
    if-eqz v1, :cond_ec

    .line 2023
    if-eqz p4, :cond_e5

    .line 2024
    iget-object v6, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v5, :cond_c8

    goto :goto_c9

    :cond_c8
    move v2, v3

    .line 2025
    .restart local v2    # "suppressDayPeriodField":Z
    :goto_c9
    nop

    .line 2026
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v3

    .line 2025
    invoke-static {p2, p3, v3, p4, v2}, Landroid/icu/text/DateIntervalFormat;->adjustFieldWidth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v3

    .line 2027
    .restart local v3    # "part1":Ljava/lang/String;
    nop

    .line 2028
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v4

    .line 2027
    invoke-static {p2, p3, v4, p4, v2}, Landroid/icu/text/DateIntervalFormat;->adjustFieldWidth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v4

    .line 2029
    .restart local v4    # "part2":Ljava/lang/String;
    new-instance v5, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    .line 2030
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->firstDateInPtnIsLaterDate()Z

    move-result v6

    invoke-direct {v5, v3, v4, v6}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v1, v5

    .line 2035
    .end local v2    # "suppressDayPeriodField":Z
    .end local v3    # "part1":Ljava/lang/String;
    .end local v4    # "part2":Ljava/lang/String;
    :cond_e5
    sget-object v2, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-interface {p5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2038
    :cond_ec
    return-object v0
.end method

.method private greylist-max-o genSeparateDateTimePtn(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)Z
    .registers 16
    .param p1, "dateSkeleton"    # Ljava/lang/String;
    .param p2, "timeSkeleton"    # Ljava/lang/String;
    .param p4, "dtpng"    # Landroid/icu/text/DateTimePatternGenerator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;",
            "Landroid/icu/text/DateTimePatternGenerator;",
            ")Z"
        }
    .end annotation

    .line 1868
    .local p3, "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_8

    .line 1869
    move-object v0, p2

    .local v0, "skeleton":Ljava/lang/String;
    goto :goto_9

    .line 1871
    .end local v0    # "skeleton":Ljava/lang/String;
    :cond_8
    move-object v0, p1

    .line 1883
    .restart local v0    # "skeleton":Ljava/lang/String;
    :goto_9
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v1, v0}, Landroid/icu/text/DateIntervalInfo;->getBestSkeleton(Ljava/lang/String;)Landroid/icu/text/DateIntervalFormat$BestMatchInfo;

    move-result-object v7

    .line 1884
    .local v7, "retValue":Landroid/icu/text/DateIntervalFormat$BestMatchInfo;
    iget-object v8, v7, Landroid/icu/text/DateIntervalFormat$BestMatchInfo;->bestMatchSkeleton:Ljava/lang/String;

    .line 1885
    .local v8, "bestSkeleton":Ljava/lang/String;
    iget v9, v7, Landroid/icu/text/DateIntervalFormat$BestMatchInfo;->bestMatchDistanceInfo:I

    .line 1889
    .local v9, "differenceInfo":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1f

    .line 1890
    invoke-virtual {p4, p1}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    .line 1892
    :cond_1f
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2b

    .line 1893
    invoke-virtual {p4, p2}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    .line 1903
    :cond_2b
    const/4 v1, -0x1

    if-ne v9, v1, :cond_30

    .line 1905
    const/4 v1, 0x0

    return v1

    .line 1908
    :cond_30
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_59

    .line 1910
    const/4 v2, 0x5

    move-object v1, p0

    move-object v3, v0

    move-object v4, v8

    move v5, v9

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1911
    const/4 v2, 0x2

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    move-result-object v10

    .line 1915
    .local v10, "skeletons":Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;
    if-eqz v10, :cond_4b

    .line 1916
    iget-object v1, v10, Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;->skeleton:Ljava/lang/String;

    .line 1917
    .end local v8    # "bestSkeleton":Ljava/lang/String;
    .local v1, "bestSkeleton":Ljava/lang/String;
    iget-object v0, v10, Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;->bestMatchSkeleton:Ljava/lang/String;

    move-object v8, v1

    .line 1919
    .end local v1    # "bestSkeleton":Ljava/lang/String;
    .restart local v8    # "bestSkeleton":Ljava/lang/String;
    :cond_4b
    const/4 v2, 0x1

    move-object v1, p0

    move-object v3, v0

    move-object v4, v8

    move v5, v9

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1920
    const/4 v2, 0x0

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1921
    .end local v10    # "skeletons":Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;
    goto :goto_6d

    .line 1922
    :cond_59
    const/16 v2, 0xc

    move-object v1, p0

    move-object v3, v0

    move-object v4, v8

    move v5, v9

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1923
    const/16 v2, 0xa

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1924
    const/16 v2, 0x9

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->genIntervalPattern(ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;)Landroid/icu/text/DateIntervalFormat$SkeletonAndItsBestMatch;

    .line 1926
    :goto_6d
    const/4 v1, 0x1

    return v1
.end method

.method private greylist-max-o getConcatenationPattern(Landroid/icu/util/ULocale;)Ljava/lang/String;
    .registers 6
    .param p1, "locale"    # Landroid/icu/util/ULocale;

    .line 1538
    const-string v0, "android/icu/impl/data/icudt75b"

    invoke-static {v0, p1}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 1539
    .local v0, "rb":Landroid/icu/impl/ICUResourceBundle;
    const-string v1, "calendar/gregorian/DateTimePatterns"

    invoke-virtual {v0, v1}, Landroid/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v1

    .line 1540
    .local v1, "dtPatternsRb":Landroid/icu/impl/ICUResourceBundle;
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/icu/impl/ICUResourceBundle;->get(I)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/ICUResourceBundle;

    .line 1541
    .local v2, "concatenationPatternRb":Landroid/icu/impl/ICUResourceBundle;
    invoke-virtual {v2}, Landroid/icu/impl/ICUResourceBundle;->getType()I

    move-result v3

    if-nez v3, :cond_21

    .line 1542
    invoke-virtual {v2}, Landroid/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1544
    :cond_21
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/icu/impl/ICUResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static greylist-max-o getDateTimeSkeleton(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;)V
    .registers 21
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "dateSkeleton"    # Ljava/lang/StringBuilder;
    .param p2, "normalizedDateSkeleton"    # Ljava/lang/StringBuilder;
    .param p3, "timeSkeleton"    # Ljava/lang/StringBuilder;
    .param p4, "normalizedTimeSkeleton"    # Ljava/lang/StringBuilder;

    .line 1707
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/4 v4, 0x0

    .line 1708
    .local v4, "ECount":I
    const/4 v5, 0x0

    .line 1709
    .local v5, "dCount":I
    const/4 v6, 0x0

    .line 1710
    .local v6, "MCount":I
    const/4 v7, 0x0

    .line 1711
    .local v7, "yCount":I
    const/4 v8, 0x0

    .line 1712
    .local v8, "mCount":I
    const/4 v9, 0x0

    .line 1713
    .local v9, "vCount":I
    const/4 v10, 0x0

    .line 1714
    .local v10, "zCount":I
    const/4 v11, 0x0

    .line 1716
    .local v11, "hourChar":C
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_11
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_62

    .line 1717
    move-object/from16 v13, p0

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 1718
    .local v14, "ch":C
    packed-switch v14, :pswitch_data_c2

    :pswitch_20
    goto :goto_5f

    .line 1768
    :pswitch_21
    add-int/lit8 v10, v10, 0x1

    .line 1769
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1770
    goto :goto_5f

    .line 1732
    :pswitch_27
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1733
    add-int/lit8 v7, v7, 0x1

    .line 1734
    goto :goto_5f

    .line 1772
    :pswitch_2d
    add-int/lit8 v9, v9, 0x1

    .line 1773
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1774
    goto :goto_5f

    .line 1764
    :pswitch_33
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1765
    add-int/lit8 v8, v8, 0x1

    .line 1766
    goto :goto_5f

    .line 1724
    :pswitch_39
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1725
    add-int/lit8 v5, v5, 0x1

    .line 1726
    goto :goto_5f

    .line 1728
    :pswitch_3f
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1729
    add-int/lit8 v6, v6, 0x1

    .line 1730
    goto :goto_5f

    .line 1758
    :pswitch_45
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1759
    if-nez v11, :cond_5f

    .line 1760
    move v11, v14

    goto :goto_5f

    .line 1720
    :pswitch_4c
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1721
    add-int/lit8 v4, v4, 0x1

    .line 1722
    goto :goto_5f

    .line 1751
    :pswitch_52
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1752
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1753
    goto :goto_5f

    .line 1784
    :pswitch_59
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1785
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1716
    .end local v14    # "ch":C
    :cond_5f
    :goto_5f
    add-int/lit8 v12, v12, 0x1

    goto :goto_11

    .line 1791
    :cond_62
    move-object/from16 v13, p0

    if-eqz v7, :cond_71

    .line 1792
    const/4 v12, 0x0

    :goto_67
    if-ge v12, v7, :cond_71

    .line 1793
    const/16 v14, 0x79

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1792
    add-int/lit8 v12, v12, 0x1

    goto :goto_67

    .line 1796
    :cond_71
    const/4 v15, 0x3

    if-eqz v6, :cond_89

    .line 1797
    const/16 v14, 0x4d

    if-ge v6, v15, :cond_7c

    .line 1798
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_89

    .line 1800
    :cond_7c
    const/4 v12, 0x0

    :goto_7d
    if-ge v12, v6, :cond_89

    const/4 v15, 0x5

    if-ge v12, v15, :cond_89

    .line 1801
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1800
    add-int/lit8 v12, v12, 0x1

    const/4 v15, 0x3

    goto :goto_7d

    .line 1805
    :cond_89
    :goto_89
    if-eqz v4, :cond_a0

    .line 1806
    const/16 v14, 0x45

    const/4 v15, 0x3

    if-gt v4, v15, :cond_94

    .line 1807
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_a0

    .line 1809
    :cond_94
    const/4 v12, 0x0

    :goto_95
    if-ge v12, v4, :cond_a0

    const/4 v15, 0x5

    if-ge v12, v15, :cond_a0

    .line 1810
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1809
    add-int/lit8 v12, v12, 0x1

    goto :goto_95

    .line 1814
    :cond_a0
    :goto_a0
    if-eqz v5, :cond_a7

    .line 1815
    const/16 v14, 0x64

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1819
    :cond_a7
    if-eqz v11, :cond_ac

    .line 1820
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1822
    :cond_ac
    if-eqz v8, :cond_b3

    .line 1823
    const/16 v14, 0x6d

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1825
    :cond_b3
    if-eqz v10, :cond_ba

    .line 1826
    const/16 v14, 0x7a

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1828
    :cond_ba
    if-eqz v9, :cond_c1

    .line 1829
    const/16 v14, 0x76

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1831
    :cond_c1
    return-void

    :pswitch_data_c2
    .packed-switch 0x41
        :pswitch_59
        :pswitch_59
        :pswitch_20
        :pswitch_52
        :pswitch_4c
        :pswitch_52
        :pswitch_52
        :pswitch_45
        :pswitch_20
        :pswitch_20
        :pswitch_45
        :pswitch_52
        :pswitch_3f
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_52
        :pswitch_20
        :pswitch_59
        :pswitch_20
        :pswitch_52
        :pswitch_59
        :pswitch_52
        :pswitch_20
        :pswitch_52
        :pswitch_59
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_59
        :pswitch_59
        :pswitch_52
        :pswitch_39
        :pswitch_52
        :pswitch_20
        :pswitch_52
        :pswitch_45
        :pswitch_20
        :pswitch_59
        :pswitch_45
        :pswitch_52
        :pswitch_33
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_52
        :pswitch_52
        :pswitch_59
        :pswitch_20
        :pswitch_52
        :pswitch_2d
        :pswitch_52
        :pswitch_20
        :pswitch_27
        :pswitch_21
    .end packed-switch
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;)Landroid/icu/text/DateIntervalFormat;
    .registers 2
    .param p0, "skeleton"    # Ljava/lang/String;

    .line 550
    sget-object v0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/icu/text/DateIntervalFormat;->getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateIntervalFormat;

    move-result-object v0

    return-object v0
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;
    .registers 3
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "dtitvinf"    # Landroid/icu/text/DateIntervalInfo;

    .line 625
    sget-object v0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/icu/text/DateIntervalFormat;->getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;

    move-result-object v0

    return-object v0
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateIntervalFormat;
    .registers 6
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "locale"    # Landroid/icu/util/ULocale;

    .line 603
    invoke-static {p1}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    .line 604
    .local v0, "generator":Landroid/icu/text/DateTimePatternGenerator;
    new-instance v1, Landroid/icu/text/DateIntervalFormat;

    new-instance v2, Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    invoke-direct {v1, p0, p1, v2}, Landroid/icu/text/DateIntervalFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/SimpleDateFormat;)V

    return-object v1
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;
    .registers 7
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "dtitvinf"    # Landroid/icu/text/DateIntervalInfo;

    .line 693
    invoke-virtual {p2}, Landroid/icu/text/DateIntervalInfo;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object p2, v0

    check-cast p2, Landroid/icu/text/DateIntervalInfo;

    .line 694
    invoke-static {p1}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    .line 695
    .local v0, "generator":Landroid/icu/text/DateTimePatternGenerator;
    new-instance v1, Landroid/icu/text/DateIntervalFormat;

    new-instance v2, Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    invoke-direct {v1, p0, p2, v2}, Landroid/icu/text/DateIntervalFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateIntervalInfo;Landroid/icu/text/SimpleDateFormat;)V

    return-object v1
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateIntervalFormat;
    .registers 3
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "locale"    # Ljava/util/Locale;

    .line 568
    invoke-static {p1}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/icu/text/DateIntervalFormat;->getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateIntervalFormat;

    move-result-object v0

    return-object v0
.end method

.method public static final whitelist test-api getInstance(Ljava/lang/String;Ljava/util/Locale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;
    .registers 4
    .param p0, "skeleton"    # Ljava/lang/String;
    .param p1, "locale"    # Ljava/util/Locale;
    .param p2, "dtitvinf"    # Landroid/icu/text/DateIntervalInfo;

    .line 647
    invoke-static {p1}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroid/icu/text/DateIntervalFormat;->getInstance(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;

    move-result-object v0

    return-object v0
.end method

.method private greylist-max-o initializeIntervalPattern(Ljava/lang/String;Landroid/icu/util/ULocale;)Ljava/util/Map;
    .registers 22
    .param p1, "fullPattern"    # Ljava/lang/String;
    .param p2, "locale"    # Landroid/icu/util/ULocale;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/icu/util/ULocale;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;"
        }
    .end annotation

    .line 1349
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v2

    .line 1350
    .local v2, "dtpng":Landroid/icu/text/DateTimePatternGenerator;
    iget-object v3, v0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    if-nez v3, :cond_15

    .line 1353
    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Landroid/icu/text/DateTimePatternGenerator;->getSkeleton(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    goto :goto_17

    .line 1350
    :cond_15
    move-object/from16 v3, p1

    .line 1355
    :goto_17
    iget-object v4, v0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    invoke-direct {v0, v4, v1}, Landroid/icu/text/DateIntervalFormat;->normalizeHourMetacharacters(Ljava/lang/String;Landroid/icu/util/ULocale;)Ljava/lang/String;

    move-result-object v4

    .line 1357
    .local v4, "skeleton":Ljava/lang/String;
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 1362
    .local v5, "intervalPatterns":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1363
    .local v6, "date":Ljava/lang/StringBuilder;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1364
    .local v7, "normalizedDate":Ljava/lang/StringBuilder;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1365
    .local v8, "time":Ljava/lang/StringBuilder;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1378
    .local v9, "normalizedTime":Ljava/lang/StringBuilder;
    invoke-static {v4, v6, v7, v8, v9}, Landroid/icu/text/DateIntervalFormat;->getDateTimeSkeleton(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;)V

    .line 1381
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1382
    .local v10, "dateSkeleton":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1383
    .local v11, "timeSkeleton":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1384
    .local v12, "normalizedDateSkeleton":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1387
    .local v13, "normalizedTimeSkeleton":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-eqz v14, :cond_6b

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-eqz v14, :cond_6b

    .line 1392
    invoke-direct {v0, v1}, Landroid/icu/text/DateIntervalFormat;->getConcatenationPattern(Landroid/icu/util/ULocale;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 1395
    :cond_6b
    invoke-direct {v0, v12, v13, v5, v2}, Landroid/icu/text/DateIntervalFormat;->genSeparateDateTimePtn(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)Z

    move-result v14

    .line 1400
    .local v14, "found":Z
    const-string v15, "G"

    const-string v1, "yMd"

    if-nez v14, :cond_f3

    .line 1404
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v16

    if-eqz v16, :cond_ee

    .line 1408
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v16

    if-nez v16, :cond_e9

    .line 1410
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1411
    invoke-virtual {v2, v11}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1416
    .local v1, "pattern":Ljava/lang/String;
    new-instance v3, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    move-object/from16 v17, v7

    .end local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .local v17, "normalizedDate":Ljava/lang/StringBuilder;
    iget-object v7, v0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1417
    invoke-virtual {v7}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v7

    move-object/from16 v18, v9

    const/4 v9, 0x0

    .end local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    .local v18, "normalizedTime":Ljava/lang/StringBuilder;
    invoke-direct {v3, v9, v1, v7}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1418
    .local v3, "ptn":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x5

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1421
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x2

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1424
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x1

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1427
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1428
    new-instance v7, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    iget-object v9, v0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v9}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v9

    const/4 v15, 0x0

    invoke-direct {v7, v15, v1, v9}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v3, v7

    .line 1430
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x0

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f2

    .line 1408
    .end local v1    # "pattern":Ljava/lang/String;
    .end local v3    # "ptn":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    .end local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    :cond_e9
    move-object/from16 v17, v7

    move-object/from16 v18, v9

    .end local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    goto :goto_f2

    .line 1404
    .end local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    :cond_ee
    move-object/from16 v17, v7

    move-object/from16 v18, v9

    .line 1442
    .end local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    :goto_f2
    return-object v5

    .line 1445
    .end local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    :cond_f3
    move-object/from16 v17, v7

    move-object/from16 v18, v9

    .end local v7    # "normalizedDate":Ljava/lang/StringBuilder;
    .end local v9    # "normalizedTime":Ljava/lang/StringBuilder;
    .restart local v17    # "normalizedDate":Ljava/lang/StringBuilder;
    .restart local v18    # "normalizedTime":Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_ff

    goto/16 :goto_208

    .line 1447
    :cond_ff
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_16a

    .line 1460
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1461
    invoke-virtual {v2, v11}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1466
    .restart local v1    # "pattern":Ljava/lang/String;
    new-instance v3, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    iget-object v7, v0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1467
    invoke-virtual {v7}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v7

    const/4 v9, 0x0

    invoke-direct {v3, v9, v1, v7}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1468
    .restart local v3    # "ptn":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x5

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1470
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x2

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1472
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x1

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1475
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1476
    new-instance v7, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    iget-object v9, v0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v9}, Landroid/icu/text/DateIntervalInfo;->getDefaultOrder()Z

    move-result v9

    const/4 v15, 0x0

    invoke-direct {v7, v15, v1, v9}, Landroid/icu/text/DateIntervalInfo$PatternInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v3, v7

    .line 1477
    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    const/4 v9, 0x0

    aget-object v7, v7, v9

    invoke-virtual {v5, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1479
    .end local v1    # "pattern":Ljava/lang/String;
    .end local v3    # "ptn":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    goto/16 :goto_208

    .line 1491
    :cond_16a
    const/4 v1, 0x5

    invoke-static {v1, v10}, Landroid/icu/text/DateIntervalFormat;->fieldExistsInSkeleton(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_189

    .line 1493
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v7, v7, v1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1495
    invoke-direct {v0, v1, v4, v5, v2}, Landroid/icu/text/DateIntervalFormat;->genFallbackPattern(ILjava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)V

    .line 1497
    :cond_189
    const/4 v1, 0x2

    invoke-static {v1, v10}, Landroid/icu/text/DateIntervalFormat;->fieldExistsInSkeleton(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1a8

    .line 1499
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v7, v7, v1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1501
    invoke-direct {v0, v1, v4, v5, v2}, Landroid/icu/text/DateIntervalFormat;->genFallbackPattern(ILjava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)V

    .line 1503
    :cond_1a8
    const/4 v1, 0x1

    invoke-static {v1, v10}, Landroid/icu/text/DateIntervalFormat;->fieldExistsInSkeleton(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1c7

    .line 1505
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v7, v7, v1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1507
    invoke-direct {v0, v1, v4, v5, v2}, Landroid/icu/text/DateIntervalFormat;->genFallbackPattern(ILjava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)V

    .line 1509
    :cond_1c7
    const/4 v1, 0x0

    invoke-static {v1, v10}, Landroid/icu/text/DateIntervalFormat;->fieldExistsInSkeleton(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1e7

    .line 1511
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v7, v7, v1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1513
    .end local v4    # "skeleton":Ljava/lang/String;
    .local v3, "skeleton":Ljava/lang/String;
    invoke-direct {v0, v1, v3, v5, v2}, Landroid/icu/text/DateIntervalFormat;->genFallbackPattern(ILjava/lang/String;Ljava/util/Map;Landroid/icu/text/DateTimePatternGenerator;)V

    move-object v4, v3

    .line 1520
    .end local v3    # "skeleton":Ljava/lang/String;
    .restart local v4    # "skeleton":Ljava/lang/String;
    :cond_1e7
    iget-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    if-nez v1, :cond_1ef

    .line 1521
    const-string v1, "{1} {0}"

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 1523
    :cond_1ef
    invoke-virtual {v2, v10}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1524
    .local v1, "datePattern":Ljava/lang/String;
    iget-object v3, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    const/16 v7, 0x9

    invoke-direct {v0, v3, v1, v7, v5}, Landroid/icu/text/DateIntervalFormat;->concatSingleDate2TimeInterval(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    .line 1525
    iget-object v3, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    const/16 v7, 0xa

    invoke-direct {v0, v3, v1, v7, v5}, Landroid/icu/text/DateIntervalFormat;->concatSingleDate2TimeInterval(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    .line 1526
    iget-object v3, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    const/16 v7, 0xc

    invoke-direct {v0, v3, v1, v7, v5}, Landroid/icu/text/DateIntervalFormat;->concatSingleDate2TimeInterval(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    .line 1529
    .end local v1    # "datePattern":Ljava/lang/String;
    :goto_208
    return-object v5
.end method

.method private greylist-max-o initializePattern(Landroid/icu/impl/ICUCache;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 1288
    .local p1, "cache":Landroid/icu/impl/ICUCache;, "Landroid/icu/impl/ICUCache<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;>;"
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v0

    .line 1289
    .local v0, "fullPattern":Ljava/lang/String;
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1}, Landroid/icu/text/SimpleDateFormat;->getLocale()Landroid/icu/util/ULocale;

    move-result-object v1

    .line 1290
    .local v1, "locale":Landroid/icu/util/ULocale;
    const/4 v2, 0x0

    .line 1291
    .local v2, "key":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1292
    .local v3, "patterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    if-eqz p1, :cond_5a

    .line 1293
    iget-object v4, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    const-string v5, "+"

    if-eqz v4, :cond_3a

    .line 1294
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/icu/text/DateIntervalFormat;->fSkeleton:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_53

    .line 1296
    :cond_3a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1298
    :goto_53
    invoke-interface {p1, v2}, Landroid/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v3, v4

    check-cast v3, Ljava/util/Map;

    .line 1300
    :cond_5a
    if-nez v3, :cond_69

    .line 1301
    invoke-direct {p0, v0, v1}, Landroid/icu/text/DateIntervalFormat;->initializeIntervalPattern(Ljava/lang/String;Landroid/icu/util/ULocale;)Ljava/util/Map;

    move-result-object v4

    .line 1302
    .local v4, "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 1303
    if-eqz p1, :cond_69

    .line 1304
    invoke-interface {p1, v2, v3}, Landroid/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1307
    .end local v4    # "intervalPatterns":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/text/DateIntervalInfo$PatternInfo;>;"
    :cond_69
    iput-object v3, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    .line 1308
    return-void
.end method

.method private blacklist normalizeHourMetacharacters(Ljava/lang/String;Landroid/icu/util/ULocale;)Ljava/lang/String;
    .registers 20
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "locale"    # Landroid/icu/util/ULocale;

    .line 1589
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1591
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 1592
    .local v2, "hourMetachar":C
    const/4 v3, 0x0

    .line 1593
    .local v3, "dayPeriodChar":C
    const/4 v4, 0x0

    .line 1594
    .local v4, "hourFieldStart":I
    const/4 v5, 0x0

    .line 1595
    .local v5, "hourFieldLength":I
    const/4 v6, 0x0

    .line 1596
    .local v6, "dayPeriodStart":I
    const/4 v7, 0x0

    .line 1597
    .local v7, "dayPeriodLength":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    const/16 v11, 0x62

    const/16 v12, 0x48

    const/16 v13, 0x4b

    const/16 v14, 0x68

    const/16 v15, 0x6b

    if-ge v8, v9, :cond_57

    .line 1598
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v9

    .line 1599
    .local v9, "c":C
    const/16 v10, 0x6a

    if-eq v9, v10, :cond_4e

    const/16 v10, 0x4a

    if-eq v9, v10, :cond_4e

    const/16 v10, 0x43

    if-eq v9, v10, :cond_4e

    if-eq v9, v14, :cond_4e

    if-eq v9, v12, :cond_4e

    if-eq v9, v15, :cond_4e

    if-ne v9, v13, :cond_37

    goto :goto_4e

    .line 1605
    :cond_37
    const/16 v10, 0x61

    if-eq v9, v10, :cond_47

    if-eq v9, v11, :cond_47

    const/16 v10, 0x42

    if-ne v9, v10, :cond_42

    goto :goto_47

    .line 1612
    :cond_42
    if-eqz v2, :cond_54

    if-eqz v3, :cond_54

    .line 1613
    goto :goto_57

    .line 1606
    :cond_47
    :goto_47
    if-nez v3, :cond_4b

    .line 1607
    move v3, v9

    .line 1608
    move v6, v8

    .line 1610
    :cond_4b
    add-int/lit8 v7, v7, 0x1

    goto :goto_54

    .line 1600
    :cond_4e
    :goto_4e
    if-nez v2, :cond_52

    .line 1601
    move v2, v9

    .line 1602
    move v4, v8

    .line 1604
    :cond_52
    add-int/lit8 v5, v5, 0x1

    .line 1597
    .end local v9    # "c":C
    :cond_54
    :goto_54
    add-int/lit8 v8, v8, 0x1

    goto :goto_e

    .line 1618
    .end local v8    # "i":I
    :cond_57
    :goto_57
    if-eqz v2, :cond_11d

    .line 1619
    const/16 v8, 0x48

    .line 1621
    .local v8, "hourChar":C
    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v9

    .line 1622
    .local v9, "dtptng":Landroid/icu/text/DateTimePatternGenerator;
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1627
    .local v10, "convertedPattern":Ljava/lang/String;
    :goto_67
    const/16 v12, 0x27

    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    move/from16 v16, v11

    .local v16, "firstQuotePos":I
    const/4 v15, -0x1

    if-eq v11, v15, :cond_a2

    .line 1628
    move/from16 v11, v16

    .end local v16    # "firstQuotePos":I
    .local v11, "firstQuotePos":I
    add-int/lit8 v13, v11, 0x1

    invoke-virtual {v10, v12, v13}, Ljava/lang/String;->indexOf(II)I

    move-result v12

    .line 1629
    .local v12, "secondQuotePos":I
    if-ne v12, v15, :cond_7d

    .line 1630
    move v12, v11

    .line 1632
    :cond_7d
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v15, 0x0

    invoke-virtual {v10, v15, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    add-int/lit8 v15, v12, 0x1

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1633
    .end local v12    # "secondQuotePos":I
    const/16 v11, 0x62

    const/16 v12, 0x48

    const/16 v13, 0x4b

    const/16 v15, 0x6b

    goto :goto_67

    .line 1635
    .end local v11    # "firstQuotePos":I
    .restart local v16    # "firstQuotePos":I
    :cond_a2
    move/from16 v11, v16

    .end local v16    # "firstQuotePos":I
    .restart local v11    # "firstQuotePos":I
    invoke-virtual {v10, v14}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-eq v12, v15, :cond_ad

    .line 1636
    const/16 v8, 0x68

    goto :goto_c2

    .line 1637
    :cond_ad
    const/16 v12, 0x4b

    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-eq v12, v15, :cond_b8

    .line 1638
    const/16 v8, 0x4b

    goto :goto_c2

    .line 1639
    :cond_b8
    const/16 v12, 0x6b

    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-eq v13, v15, :cond_c2

    .line 1640
    const/16 v8, 0x6b

    .line 1643
    :cond_c2
    :goto_c2
    const/16 v12, 0x62

    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-eq v12, v15, :cond_cd

    .line 1644
    const/16 v3, 0x62

    goto :goto_dc

    .line 1645
    :cond_cd
    const/16 v12, 0x42

    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-eq v12, v15, :cond_d8

    .line 1646
    const/16 v3, 0x42

    goto :goto_dc

    .line 1647
    :cond_d8
    if-nez v3, :cond_dc

    .line 1648
    const/16 v3, 0x61

    .line 1651
    :cond_dc
    :goto_dc
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 1652
    .local v12, "hourAndDayPeriod":Ljava/lang/StringBuilder;
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1653
    const/16 v13, 0x48

    if-eq v8, v13, :cond_107

    const/16 v13, 0x6b

    if-eq v8, v13, :cond_107

    .line 1654
    const/4 v13, 0x0

    .line 1655
    .local v13, "newDayPeriodLength":I
    const/4 v14, 0x5

    if-ge v7, v14, :cond_fd

    if-lt v5, v14, :cond_f3

    goto :goto_fd

    .line 1657
    :cond_f3
    const/4 v14, 0x3

    if-ge v7, v14, :cond_fb

    if-lt v5, v14, :cond_f9

    goto :goto_fb

    .line 1660
    :cond_f9
    const/4 v13, 0x1

    goto :goto_fe

    .line 1658
    :cond_fb
    :goto_fb
    const/4 v13, 0x3

    goto :goto_fe

    .line 1656
    :cond_fd
    :goto_fd
    const/4 v13, 0x5

    .line 1662
    :goto_fe
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_ff
    if-ge v14, v13, :cond_107

    .line 1663
    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1662
    add-int/lit8 v14, v14, 0x1

    goto :goto_ff

    .line 1666
    .end local v13    # "newDayPeriodLength":I
    .end local v14    # "i":I
    :cond_107
    add-int v13, v4, v5

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v4, v13, v14}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 1667
    if-le v6, v4, :cond_118

    .line 1668
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    sub-int/2addr v13, v5

    add-int/2addr v6, v13

    .line 1670
    :cond_118
    add-int v13, v6, v7

    invoke-virtual {v0, v6, v13}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1672
    .end local v8    # "hourChar":C
    .end local v9    # "dtptng":Landroid/icu/text/DateTimePatternGenerator;
    .end local v10    # "convertedPattern":Ljava/lang/String;
    .end local v11    # "firstQuotePos":I
    .end local v12    # "hourAndDayPeriod":Ljava/lang/StringBuilder;
    :cond_11d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 3
    .param p1, "stream"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2303
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2304
    iget-boolean v0, p0, Landroid/icu/text/DateIntervalFormat;->isDateIntervalInfoDefault:Z

    if-eqz v0, :cond_a

    sget-object v0, Landroid/icu/text/DateIntervalFormat;->LOCAL_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-direct {p0, v0}, Landroid/icu/text/DateIntervalFormat;->initializePattern(Landroid/icu/impl/ICUCache;)V

    .line 2306
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    if-nez v0, :cond_16

    .line 2307
    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    .line 2309
    :cond_16
    return-void
.end method


# virtual methods
.method public declared-synchronized whitelist test-api clone()Ljava/lang/Object;
    .registers 3

    monitor-enter p0

    .line 706
    :try_start_1
    invoke-super {p0}, Landroid/icu/text/UFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateIntervalFormat;

    .line 707
    .local v0, "other":Landroid/icu/text/DateIntervalFormat;
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1}, Landroid/icu/text/SimpleDateFormat;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/SimpleDateFormat;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 708
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateIntervalInfo;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 709
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/util/Calendar;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    .line 710
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/util/Calendar;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    .line 711
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fDatePattern:Ljava/lang/String;

    .line 712
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fTimePattern:Ljava/lang/String;

    .line 713
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fDateTimeFormat:Ljava/lang/String;

    .line 714
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    iput-object v1, v0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_41

    .line 715
    monitor-exit p0

    return-object v0

    .line 705
    .end local v0    # "other":Landroid/icu/text/DateIntervalFormat;
    .end local p0    # "this":Landroid/icu/text/DateIntervalFormat;
    :catchall_41
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final whitelist test-api format(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 12
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "appendTo"    # Ljava/lang/StringBuffer;
    .param p4, "pos"    # Ljava/text/FieldPosition;

    .line 869
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/DateIntervalFormat;->formatImpl(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api format(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 10
    .param p1, "dtInterval"    # Landroid/icu/util/DateInterval;
    .param p2, "appendTo"    # Ljava/lang/StringBuffer;
    .param p3, "fieldPosition"    # Ljava/text/FieldPosition;

    .line 766
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/DateIntervalFormat;->formatIntervalImpl(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;
    .param p2, "appendTo"    # Ljava/lang/StringBuffer;
    .param p3, "fieldPosition"    # Ljava/text/FieldPosition;

    .line 742
    instance-of v0, p1, Landroid/icu/util/DateInterval;

    if-eqz v0, :cond_c

    .line 743
    move-object v0, p1

    check-cast v0, Landroid/icu/util/DateInterval;

    invoke-virtual {p0, v0, p2, p3}, Landroid/icu/text/DateIntervalFormat;->format(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0

    .line 746
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot format given Object ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") as a DateInterval"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api formatToValue(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;)Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;
    .registers 13
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;

    .line 884
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 885
    .local v0, "sb":Ljava/lang/StringBuffer;
    new-instance v5, Ljava/text/FieldPosition;

    const/4 v1, 0x0

    invoke-direct {v5, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 886
    .local v5, "ignore":Ljava/text/FieldPosition;
    new-instance v1, Landroid/icu/text/DateIntervalFormat$FormatOutput;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/icu/text/DateIntervalFormat$FormatOutput;-><init>(Landroid/icu/text/DateIntervalFormat$FormatOutput-IA;)V

    move-object v8, v1

    .line 887
    .local v8, "output":Landroid/icu/text/DateIntervalFormat$FormatOutput;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v1

    .line 888
    .local v9, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, v0

    move-object v6, v8

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Landroid/icu/text/DateIntervalFormat;->formatImpl(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 889
    iget v1, v8, Landroid/icu/text/DateIntervalFormat$FormatOutput;->firstIndex:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_30

    .line 890
    sget-object v1, Landroid/icu/text/DateIntervalFormat$SpanField;->DATE_INTERVAL_SPAN:Landroid/icu/text/DateIntervalFormat$SpanField;

    iget v2, v8, Landroid/icu/text/DateIntervalFormat$FormatOutput;->firstIndex:I

    invoke-static {v9, v1, v2}, Landroid/icu/impl/FormattedValueFieldPositionIteratorImpl;->addOverlapSpans(Ljava/util/List;Ljava/text/Format$Field;I)V

    .line 892
    invoke-static {v9}, Landroid/icu/impl/FormattedValueFieldPositionIteratorImpl;->sort(Ljava/util/List;)V

    .line 894
    :cond_30
    new-instance v1, Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;

    invoke-direct {v1, v0, v9}, Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;-><init>(Ljava/lang/CharSequence;Ljava/util/List;)V

    return-object v1
.end method

.method public whitelist test-api formatToValue(Landroid/icu/util/DateInterval;)Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;
    .registers 11
    .param p1, "dtInterval"    # Landroid/icu/util/DateInterval;

    .line 778
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 779
    .local v0, "sb":Ljava/lang/StringBuffer;
    new-instance v4, Ljava/text/FieldPosition;

    const/4 v1, 0x0

    invoke-direct {v4, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 780
    .local v4, "ignore":Ljava/text/FieldPosition;
    new-instance v1, Landroid/icu/text/DateIntervalFormat$FormatOutput;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/icu/text/DateIntervalFormat$FormatOutput;-><init>(Landroid/icu/text/DateIntervalFormat$FormatOutput-IA;)V

    move-object v7, v1

    .line 781
    .local v7, "output":Landroid/icu/text/DateIntervalFormat$FormatOutput;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v1

    .line 782
    .local v8, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move-object v5, v7

    move-object v6, v8

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/DateIntervalFormat;->formatIntervalImpl(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Landroid/icu/text/DateIntervalFormat$FormatOutput;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 783
    iget v1, v7, Landroid/icu/text/DateIntervalFormat$FormatOutput;->firstIndex:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2f

    .line 784
    sget-object v1, Landroid/icu/text/DateIntervalFormat$SpanField;->DATE_INTERVAL_SPAN:Landroid/icu/text/DateIntervalFormat$SpanField;

    iget v2, v7, Landroid/icu/text/DateIntervalFormat$FormatOutput;->firstIndex:I

    invoke-static {v8, v1, v2}, Landroid/icu/impl/FormattedValueFieldPositionIteratorImpl;->addOverlapSpans(Ljava/util/List;Ljava/text/Format$Field;I)V

    .line 786
    invoke-static {v8}, Landroid/icu/impl/FormattedValueFieldPositionIteratorImpl;->sort(Ljava/util/List;)V

    .line 788
    :cond_2f
    new-instance v1, Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;

    invoke-direct {v1, v0, v8}, Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;-><init>(Ljava/lang/CharSequence;Ljava/util/List;)V

    return-object v1
.end method

.method public whitelist test-api getContext(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;
    .registers 3
    .param p1, "type"    # Landroid/icu/text/DisplayContext$Type;

    .line 1265
    sget-object v0, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    if-ne p1, v0, :cond_b

    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    if-eqz v0, :cond_b

    .line 1266
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    goto :goto_d

    :cond_b
    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    .line 1265
    :goto_d
    return-object v0
.end method

.method public declared-synchronized whitelist test-api getDateFormat()Landroid/icu/text/DateFormat;
    .registers 2

    monitor-enter p0

    .line 1276
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateFormat;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object v0

    .line 1276
    .end local p0    # "this":Landroid/icu/text/DateIntervalFormat;
    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public whitelist test-api getDateIntervalInfo()Landroid/icu/text/DateIntervalInfo;
    .registers 2

    .line 1182
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateIntervalInfo;

    return-object v0
.end method

.method public greylist-max-o getPatterns(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Landroid/icu/util/Output;)Ljava/lang/String;
    .registers 7
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/util/Output<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 813
    .local p3, "part2":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_e

    .line 814
    const/4 v0, 0x0

    .local v0, "field":I
    goto/16 :goto_7f

    .line 815
    .end local v0    # "field":I
    :cond_e
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 816
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_1b

    .line 817
    const/4 v0, 0x1

    .restart local v0    # "field":I
    goto :goto_7f

    .line 818
    .end local v0    # "field":I
    :cond_1b
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 819
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_28

    .line 820
    const/4 v0, 0x2

    .restart local v0    # "field":I
    goto :goto_7f

    .line 821
    .end local v0    # "field":I
    :cond_28
    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 822
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_35

    .line 823
    const/4 v0, 0x5

    .restart local v0    # "field":I
    goto :goto_7f

    .line 824
    .end local v0    # "field":I
    :cond_35
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 825
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_44

    .line 826
    const/16 v0, 0x9

    .restart local v0    # "field":I
    goto :goto_7f

    .line 827
    .end local v0    # "field":I
    :cond_44
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 828
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_53

    .line 829
    const/16 v0, 0xa

    .restart local v0    # "field":I
    goto :goto_7f

    .line 830
    .end local v0    # "field":I
    :cond_53
    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 831
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_62

    .line 832
    const/16 v0, 0xc

    .restart local v0    # "field":I
    goto :goto_7f

    .line 833
    .end local v0    # "field":I
    :cond_62
    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 834
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_71

    .line 835
    const/16 v0, 0xd

    .restart local v0    # "field":I
    goto :goto_7f

    .line 836
    .end local v0    # "field":I
    :cond_71
    const/16 v0, 0xe

    invoke-virtual {p1, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 837
    invoke-virtual {p2, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v1, v0, :cond_96

    .line 838
    const/16 v0, 0xe

    .line 842
    .restart local v0    # "field":I
    :goto_7f
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    sget-object v2, Landroid/icu/text/DateIntervalInfo;->CALENDAR_FIELD_TO_PATTERN_LETTER:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateIntervalInfo$PatternInfo;

    .line 844
    .local v1, "intervalPattern":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getSecondPart()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p3, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    .line 845
    invoke-virtual {v1}, Landroid/icu/text/DateIntervalInfo$PatternInfo;->getFirstPart()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 840
    .end local v0    # "field":I
    .end local v1    # "intervalPattern":Landroid/icu/text/DateIntervalInfo$PatternInfo;
    :cond_96
    const/4 v0, 0x0

    return-object v0
.end method

.method public greylist-max-o getRawPatterns()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateIntervalInfo$PatternInfo;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2320
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fIntervalPatterns:Ljava/util/Map;

    return-object v0
.end method

.method public whitelist test-api getTimeZone()Landroid/icu/util/TimeZone;
    .registers 2

    .line 1208
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    if-eqz v0, :cond_11

    .line 1212
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v0}, Landroid/icu/text/SimpleDateFormat;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/util/TimeZone;

    return-object v0

    .line 1215
    :cond_11
    invoke-static {}, Landroid/icu/util/TimeZone;->getDefault()Landroid/icu/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;
    .registers 5
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "parse_pos"    # Ljava/text/ParsePosition;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1171
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "parsing is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setContext(Landroid/icu/text/DisplayContext;)V
    .registers 4
    .param p1, "context"    # Landroid/icu/text/DisplayContext;

    .line 1251
    invoke-virtual {p1}, Landroid/icu/text/DisplayContext;->type()Landroid/icu/text/DisplayContext$Type;

    move-result-object v0

    sget-object v1, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    if-ne v0, v1, :cond_a

    .line 1252
    iput-object p1, p0, Landroid/icu/text/DateIntervalFormat;->fCapitalizationSetting:Landroid/icu/text/DisplayContext;

    .line 1254
    :cond_a
    return-void
.end method

.method public whitelist test-api setDateIntervalInfo(Landroid/icu/text/DateIntervalInfo;)V
    .registers 3
    .param p1, "newItvPattern"    # Landroid/icu/text/DateIntervalInfo;

    .line 1194
    invoke-virtual {p1}, Landroid/icu/text/DateIntervalInfo;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateIntervalInfo;

    iput-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    .line 1195
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/text/DateIntervalFormat;->isDateIntervalInfoDefault:Z

    .line 1196
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fInfo:Landroid/icu/text/DateIntervalInfo;

    invoke-virtual {v0}, Landroid/icu/text/DateIntervalInfo;->freeze()Landroid/icu/text/DateIntervalInfo;

    .line 1197
    iget-object v0, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    if-eqz v0, :cond_18

    .line 1198
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/icu/text/DateIntervalFormat;->initializePattern(Landroid/icu/impl/ICUCache;)V

    .line 1200
    :cond_18
    return-void
.end method

.method public whitelist test-api setTimeZone(Landroid/icu/util/TimeZone;)V
    .registers 4
    .param p1, "zone"    # Landroid/icu/util/TimeZone;

    .line 1226
    invoke-virtual {p1}, Landroid/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/util/TimeZone;

    .line 1227
    .local v0, "zoneToSet":Landroid/icu/util/TimeZone;
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    if-eqz v1, :cond_f

    .line 1228
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fDateFormat:Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Landroid/icu/text/SimpleDateFormat;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 1232
    :cond_f
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    if-eqz v1, :cond_18

    .line 1233
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fFromCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v0}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 1235
    :cond_18
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    if-eqz v1, :cond_21

    .line 1236
    iget-object v1, p0, Landroid/icu/text/DateIntervalFormat;->fToCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v0}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 1238
    :cond_21
    return-void
.end method
