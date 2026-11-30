.class public Landroid/icu/text/DateTimePatternGenerator;
.super Ljava/lang/Object;
.source "DateTimePatternGenerator.java"

# interfaces
.implements Landroid/icu/util/Freezable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;,
        Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;,
        Landroid/icu/text/DateTimePatternGenerator$FormatParser;,
        Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;,
        Landroid/icu/text/DateTimePatternGenerator$PatternInfo;,
        Landroid/icu/text/DateTimePatternGenerator$AppendItemFormatsSink;,
        Landroid/icu/text/DateTimePatternGenerator$AppendItemNamesSink;,
        Landroid/icu/text/DateTimePatternGenerator$AvailableFormatsSink;,
        Landroid/icu/text/DateTimePatternGenerator$VariableField;,
        Landroid/icu/text/DateTimePatternGenerator$DTPGflags;,
        Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;,
        Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;,
        Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;,
        Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/icu/util/Freezable<",
        "Landroid/icu/text/DateTimePatternGenerator;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field private static final blacklist APPENDITEM_WIDTH:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

.field private static final blacklist APPENDITEM_WIDTH_INT:I

.field private static final greylist-max-o CANONICAL_ITEMS:[Ljava/lang/String;

.field private static final greylist-max-o CANONICAL_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o CLDR_FIELD_APPEND:[Ljava/lang/String;

.field private static final greylist-max-o CLDR_FIELD_NAME:[Ljava/lang/String;

.field private static final blacklist CLDR_FIELD_WIDTH:[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

.field private static final greylist-max-o DATE_MASK:I = 0x3ff

.field public static final whitelist test-api DAY:I = 0x7

.field public static final whitelist test-api DAYPERIOD:I = 0xa

.field public static final whitelist test-api DAY_OF_WEEK_IN_MONTH:I = 0x9

.field public static final whitelist test-api DAY_OF_YEAR:I = 0x8

.field private static final greylist-max-o DEBUG:Z = false

.field private static final greylist-max-o DELTA:I = 0x10

.field private static greylist-max-o DTPNG_CACHE:Landroid/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateTimePatternGenerator;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist test-api ERA:I = 0x0

.field private static final greylist-max-o EXTRA_FIELD:I = 0x10000

.field private static final greylist-max-o FIELD_NAME:[Ljava/lang/String;

.field private static final greylist-max-o FRACTIONAL_MASK:I = 0x4000

.field public static final whitelist test-api FRACTIONAL_SECOND:I = 0xe

.field public static final whitelist test-api HOUR:I = 0xb

.field private static final greylist-max-o LAST_RESORT_ALLOWED_HOUR_FORMAT:[Ljava/lang/String;

.field static final greylist-max-o LOCALE_TO_ALLOWED_HOUR:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o LONG:I = -0x104

.field public static final whitelist test-api MATCH_ALL_FIELDS_LENGTH:I = 0xffff

.field public static final whitelist test-api MATCH_HOUR_FIELD_LENGTH:I = 0x800

.field public static final greylist-max-o MATCH_MINUTE_FIELD_LENGTH:I = 0x1000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist test-api MATCH_NO_OPTIONS:I = 0x0

.field public static final greylist-max-o MATCH_SECOND_FIELD_LENGTH:I = 0x2000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist test-api MINUTE:I = 0xc

.field private static final greylist-max-o MISSING_FIELD:I = 0x1000

.field public static final whitelist test-api MONTH:I = 0x3

.field private static final greylist-max-o NARROW:I = -0x101

.field private static final greylist-max-o NONE:I = 0x0

.field private static final greylist-max-o NUMERIC:I = 0x100

.field public static final whitelist test-api QUARTER:I = 0x2

.field public static final whitelist test-api SECOND:I = 0xd

.field private static final greylist-max-o SECOND_AND_FRACTIONAL_MASK:I = 0x6000

.field private static final greylist-max-o SHORT:I = -0x103

.field private static final greylist-max-o SHORTER:I = -0x102

.field private static final greylist-max-o TIME_MASK:I = 0xfc00

.field public static final greylist-max-o TYPE_LIMIT:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist test-api WEEKDAY:I = 0x6

.field public static final whitelist test-api WEEK_OF_MONTH:I = 0x5

.field public static final whitelist test-api WEEK_OF_YEAR:I = 0x4

.field public static final whitelist test-api YEAR:I = 0x1

.field public static final whitelist test-api ZONE:I = 0xf

.field private static final greylist-max-o types:[[I


# instance fields
.field private transient greylist-max-o _distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

.field private greylist-max-o allowedHourFormats:[Ljava/lang/String;

.field private greylist-max-o appendItemFormats:[Ljava/lang/String;

.field private greylist-max-o basePattern_pattern:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o cldrAvailableFormatKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private transient greylist-max-o current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

.field private blacklist dateTimeFormats:[Ljava/lang/String;

.field private greylist-max-o decimal:Ljava/lang/String;

.field private greylist-max-o defaultHourFormatChar:C

.field private blacklist fieldDisplayNames:[[Ljava/lang/String;

.field private transient greylist-max-o fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

.field private volatile greylist-max-o frozen:Z

.field private greylist-max-o skeleton2pattern:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;",
            "Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$misAvailableFormatSet(Landroid/icu/text/DateTimePatternGenerator;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->isAvailableFormatSet(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetAvailableFormat(Landroid/icu/text/DateTimePatternGenerator;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->setAvailableFormat(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetFieldDisplayName(Landroid/icu/text/DateTimePatternGenerator;ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/icu/text/DateTimePatternGenerator;->setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetCANONICAL_ITEMS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetCLDR_FIELD_WIDTH()[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;
    .registers 1

    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_WIDTH:[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetLAST_RESORT_ALLOWED_HOUR_FORMAT()[Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->LAST_RESORT_ALLOWED_HOUR_FORMAT:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgettypes()[[I
    .registers 1

    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetCLDRFieldAndWidthNumber(Landroid/icu/impl/UResource$Key;)I
    .registers 1

    invoke-static {p0}, Landroid/icu/text/DateTimePatternGenerator;->getCLDRFieldAndWidthNumber(Landroid/icu/impl/UResource$Key;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetCanonicalChar(IC)C
    .registers 2

    invoke-static {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->getCanonicalChar(IC)C

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetCanonicalIndex(Ljava/lang/String;Z)I
    .registers 2

    invoke-static {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smshowMask(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Landroid/icu/text/DateTimePatternGenerator;->showMask(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 88

    .line 325
    const-string v0, "H"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->LAST_RESORT_ALLOWED_HOUR_FORMAT:[Ljava/lang/String;

    .line 459
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 460
    .local v0, "temp":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[Ljava/lang/String;>;"
    const-string v1, "supplementalData"

    sget-object v2, Landroid/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v3, "android/icu/impl/data/icudt75b"

    invoke-static {v3, v1, v2}, Landroid/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 465
    .local v1, "suppData":Landroid/icu/impl/ICUResourceBundle;
    new-instance v2, Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink;-><init>(Ljava/util/HashMap;Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink-IA;)V

    .line 466
    .local v2, "allowedHoursSink":Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink;
    const-string v3, "timeData"

    invoke-virtual {v1, v3, v2}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V

    .line 468
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    sput-object v3, Landroid/icu/text/DateTimePatternGenerator;->LOCALE_TO_ALLOWED_HOUR:Ljava/util/Map;

    .line 1299
    .end local v0    # "temp":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;[Ljava/lang/String;>;"
    .end local v1    # "suppData":Landroid/icu/impl/ICUResourceBundle;
    .end local v2    # "allowedHoursSink":Landroid/icu/text/DateTimePatternGenerator$DayPeriodAllowedHoursSink;
    sget-object v0, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->WIDE:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    .line 1300
    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ordinal()I

    move-result v0

    sput v0, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH_INT:I

    .line 1301
    invoke-static {}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->values()[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_WIDTH:[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    .line 2077
    new-instance v0, Landroid/icu/impl/SimpleCache;

    invoke-direct {v0}, Landroid/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Landroid/icu/impl/ICUCache;

    .line 2370
    const-string v15, "*"

    const-string v16, "Timezone"

    const-string v1, "Era"

    const-string v2, "Year"

    const-string v3, "Quarter"

    const-string v4, "Month"

    const-string v5, "Week"

    const-string v6, "*"

    const-string v7, "Day-Of-Week"

    const-string v8, "Day"

    const-string v9, "*"

    const-string v10, "*"

    const-string v11, "*"

    const-string v12, "Hour"

    const-string v13, "Minute"

    const-string v14, "Second"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    .line 2376
    const-string v15, "*"

    const-string v16, "zone"

    const-string v1, "era"

    const-string v2, "year"

    const-string v3, "quarter"

    const-string v4, "month"

    const-string v5, "week"

    const-string v6, "weekOfMonth"

    const-string v7, "weekday"

    const-string v8, "day"

    const-string v9, "dayOfYear"

    const-string v10, "weekdayOfMonth"

    const-string v11, "dayperiod"

    const-string v12, "hour"

    const-string v13, "minute"

    const-string v14, "second"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    .line 2382
    const-string v15, "Fractional_Second"

    const-string v16, "Zone"

    const-string v1, "Era"

    const-string v2, "Year"

    const-string v3, "Quarter"

    const-string v4, "Month"

    const-string v5, "Week_in_Year"

    const-string v6, "Week_in_Month"

    const-string v7, "Weekday"

    const-string v8, "Day"

    const-string v9, "Day_Of_Year"

    const-string v10, "Day_of_Week_in_Month"

    const-string v11, "Dayperiod"

    const-string v12, "Hour"

    const-string v13, "Minute"

    const-string v14, "Second"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    .line 2389
    const-string v15, "S"

    const-string v16, "v"

    const-string v1, "G"

    const-string v2, "y"

    const-string v3, "Q"

    const-string v4, "M"

    const-string v5, "w"

    const-string v6, "W"

    const-string v7, "E"

    const-string v8, "d"

    const-string v9, "D"

    const-string v10, "F"

    const-string v11, "a"

    const-string v12, "H"

    const-string v13, "m"

    const-string v14, "s"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    .line 2415
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    .line 2494
    const/16 v0, 0x47

    const/4 v1, 0x0

    const/16 v2, -0x103

    const/4 v3, 0x1

    const/4 v4, 0x3

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v5

    const/16 v15, -0x104

    const/4 v14, 0x4

    filled-new-array {v0, v1, v15, v14}, [I

    move-result-object v6

    const/16 v13, -0x101

    const/4 v12, 0x5

    filled-new-array {v0, v1, v13, v12}, [I

    move-result-object v7

    const/16 v0, 0x79

    const/16 v1, 0x100

    const/16 v11, 0x14

    filled-new-array {v0, v3, v1, v3, v11}, [I

    move-result-object v8

    const/16 v0, 0x59

    const/16 v10, 0x110

    filled-new-array {v0, v3, v10, v3, v11}, [I

    move-result-object v9

    const/16 v0, 0x75

    const/16 v10, 0x120

    filled-new-array {v0, v3, v10, v3, v11}, [I

    move-result-object v10

    const/16 v0, 0x110

    const/16 v12, 0x72

    const/16 v13, 0x130

    filled-new-array {v12, v3, v13, v3, v11}, [I

    move-result-object v12

    move v13, v11

    move-object v11, v12

    const/16 v12, 0x55

    filled-new-array {v12, v3, v2, v3, v4}, [I

    move-result-object v12

    const/4 v0, 0x5

    const/16 v13, 0x55

    filled-new-array {v13, v3, v15, v14}, [I

    move-result-object v13

    const/16 v2, -0x101

    const/16 v14, 0x55

    filled-new-array {v14, v3, v2, v0}, [I

    move-result-object v14

    const/4 v0, 0x4

    const/16 v2, 0x51

    const/4 v0, 0x2

    filled-new-array {v2, v0, v1, v3, v0}, [I

    move-result-object v16

    move v1, v15

    move-object/from16 v15, v16

    const/16 v3, -0x103

    filled-new-array {v2, v0, v3, v4}, [I

    move-result-object v16

    const/4 v3, 0x4

    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v17

    const/16 v1, -0x101

    const/4 v3, 0x5

    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v18

    const/16 v1, 0x71

    const/4 v2, 0x1

    const/16 v3, 0x110

    filled-new-array {v1, v0, v3, v2, v0}, [I

    move-result-object v19

    const/16 v2, -0x113

    filled-new-array {v1, v0, v2, v4}, [I

    move-result-object v20

    const/16 v3, -0x114

    const/4 v2, 0x4

    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v21

    const/16 v3, -0x111

    const/4 v2, 0x5

    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v22

    const/16 v1, 0x4d

    const/16 v2, 0x100

    const/4 v3, 0x1

    filled-new-array {v1, v4, v2, v3, v0}, [I

    move-result-object v23

    const/16 v2, -0x103

    filled-new-array {v1, v4, v2, v4}, [I

    move-result-object v24

    const/4 v0, 0x4

    const/16 v2, -0x104

    filled-new-array {v1, v4, v2, v0}, [I

    move-result-object v25

    const/4 v0, 0x5

    const/16 v2, -0x101

    filled-new-array {v1, v4, v2, v0}, [I

    move-result-object v26

    const/16 v0, 0x4c

    const/16 v1, 0x110

    const/4 v2, 0x2

    filled-new-array {v0, v4, v1, v3, v2}, [I

    move-result-object v27

    const/16 v1, -0x113

    filled-new-array {v0, v4, v1, v4}, [I

    move-result-object v28

    const/4 v1, 0x4

    const/16 v2, -0x114

    filled-new-array {v0, v4, v2, v1}, [I

    move-result-object v29

    const/4 v2, 0x5

    const/16 v3, -0x111

    filled-new-array {v0, v4, v3, v2}, [I

    move-result-object v30

    const/16 v0, 0x6c

    const/16 v2, 0x110

    const/4 v3, 0x1

    filled-new-array {v0, v4, v2, v3, v3}, [I

    move-result-object v31

    const/16 v0, 0x77

    const/16 v2, 0x100

    const/4 v4, 0x2

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v32

    const/16 v0, 0x57

    const/4 v4, 0x5

    filled-new-array {v0, v4, v2, v3}, [I

    move-result-object v33

    const/16 v0, 0x45

    const/4 v2, 0x6

    const/4 v1, 0x3

    const/16 v4, -0x103

    filled-new-array {v0, v2, v4, v3, v1}, [I

    move-result-object v34

    const/16 v1, -0x104

    const/4 v3, 0x4

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v35

    const/16 v1, -0x101

    const/4 v3, 0x5

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v36

    const/16 v1, -0x102

    filled-new-array {v0, v2, v1, v2}, [I

    move-result-object v37

    const/16 v0, 0x120

    const/16 v1, 0x63

    const/4 v3, 0x1

    const/4 v4, 0x2

    filled-new-array {v1, v2, v0, v3, v4}, [I

    move-result-object v38

    const/16 v0, -0x123

    const/4 v3, 0x3

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v39

    const/16 v0, -0x124

    const/4 v3, 0x4

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v40

    const/16 v0, -0x121

    const/4 v3, 0x5

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v41

    const/16 v0, -0x122

    filled-new-array {v1, v2, v0, v2}, [I

    move-result-object v42

    const/16 v0, 0x65

    const/4 v1, 0x1

    const/16 v3, 0x110

    const/4 v4, 0x2

    filled-new-array {v0, v2, v3, v1, v4}, [I

    move-result-object v43

    const/4 v1, 0x3

    const/16 v3, -0x113

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v44

    const/4 v1, 0x4

    const/16 v3, -0x114

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v45

    const/4 v1, 0x5

    const/16 v3, -0x111

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v46

    const/16 v1, -0x112

    filled-new-array {v0, v2, v1, v2}, [I

    move-result-object v47

    const/16 v0, 0x64

    const/4 v1, 0x7

    const/4 v2, 0x1

    const/16 v3, 0x100

    const/4 v4, 0x2

    filled-new-array {v0, v1, v3, v2, v4}, [I

    move-result-object v48

    const/16 v0, 0x67

    const/16 v3, 0x110

    const/16 v4, 0x14

    filled-new-array {v0, v1, v3, v2, v4}, [I

    move-result-object v49

    const/16 v0, 0x44

    const/16 v1, 0x8

    const/4 v3, 0x3

    const/16 v4, 0x100

    filled-new-array {v0, v1, v4, v2, v3}, [I

    move-result-object v50

    const/16 v0, 0x46

    const/16 v1, 0x9

    filled-new-array {v0, v1, v4, v2}, [I

    move-result-object v51

    const/16 v0, 0x61

    const/16 v1, 0xa

    const/16 v4, -0x103

    filled-new-array {v0, v1, v4, v2, v3}, [I

    move-result-object v52

    const/4 v2, 0x4

    const/16 v4, -0x104

    filled-new-array {v0, v1, v4, v2}, [I

    move-result-object v53

    const/4 v2, 0x5

    const/16 v4, -0x101

    filled-new-array {v0, v1, v4, v2}, [I

    move-result-object v54

    const/16 v0, 0x62

    const/16 v2, -0x113

    const/4 v4, 0x1

    filled-new-array {v0, v1, v2, v4, v3}, [I

    move-result-object v55

    const/4 v2, 0x4

    const/16 v3, -0x114

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v56

    const/16 v2, -0x111

    const/4 v3, 0x5

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v57

    const/16 v0, 0x42

    const/16 v2, -0x133

    const/4 v3, 0x3

    filled-new-array {v0, v1, v2, v4, v3}, [I

    move-result-object v58

    const/16 v2, -0x134

    const/4 v3, 0x4

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v59

    const/16 v2, -0x131

    const/4 v3, 0x5

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v60

    const/16 v0, 0xb

    const/16 v1, 0x1a0

    const/16 v2, 0x48

    const/4 v3, 0x1

    const/4 v4, 0x2

    filled-new-array {v2, v0, v1, v3, v4}, [I

    move-result-object v61

    const/16 v1, 0x1b0

    const/16 v2, 0x6b

    filled-new-array {v2, v0, v1, v3, v4}, [I

    move-result-object v62

    const/16 v0, 0x68

    const/16 v1, 0xb

    const/16 v2, 0x100

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v63

    const/16 v0, 0x4b

    const/16 v2, 0x110

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v64

    const/16 v0, 0x6d

    const/16 v1, 0xc

    const/16 v2, 0x100

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v65

    const/16 v0, 0x73

    const/16 v1, 0xd

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v66

    const/16 v0, 0xd

    const/16 v1, 0x3e8

    const/16 v4, 0x41

    const/16 v2, 0x110

    filled-new-array {v4, v0, v2, v3, v1}, [I

    move-result-object v67

    const/16 v0, 0xe

    const/16 v2, 0x53

    const/16 v4, 0x100

    filled-new-array {v2, v0, v4, v3, v1}, [I

    move-result-object v68

    const/16 v0, -0x123

    const/16 v1, 0x76

    const/16 v2, 0xf

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v69

    const/16 v0, 0x76

    const/16 v1, -0x124

    const/4 v4, 0x4

    filled-new-array {v0, v2, v1, v4}, [I

    move-result-object v70

    const/16 v0, 0x7a

    const/16 v1, -0x103

    const/4 v4, 0x3

    filled-new-array {v0, v2, v1, v3, v4}, [I

    move-result-object v71

    const/16 v1, -0x104

    const/4 v3, 0x4

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v72

    const/16 v0, 0x5a

    const/4 v1, 0x1

    const/16 v3, -0x111

    filled-new-array {v0, v2, v3, v1, v4}, [I

    move-result-object v73

    const/4 v3, 0x4

    const/16 v4, -0x114

    filled-new-array {v0, v2, v4, v3}, [I

    move-result-object v74

    const/4 v3, 0x5

    const/16 v4, -0x113

    filled-new-array {v0, v2, v4, v3}, [I

    move-result-object v75

    const/16 v0, 0x4f

    filled-new-array {v0, v2, v4, v1}, [I

    move-result-object v76

    const/16 v1, -0x114

    const/4 v3, 0x4

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v77

    const/16 v0, 0x56

    const/4 v3, 0x1

    filled-new-array {v0, v2, v4, v3}, [I

    move-result-object v78

    const/4 v3, 0x2

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v79

    const/16 v1, -0x115

    const/4 v3, 0x3

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v80

    const/16 v1, -0x116

    const/4 v3, 0x4

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v81

    const/16 v0, 0x58

    const/4 v1, 0x1

    const/16 v4, -0x111

    filled-new-array {v0, v2, v4, v1}, [I

    move-result-object v82

    const/4 v1, 0x2

    const/16 v4, -0x113

    filled-new-array {v0, v2, v4, v1}, [I

    move-result-object v83

    const/16 v1, -0x114

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v84

    const/16 v0, 0x78

    const/4 v1, 0x1

    const/16 v3, -0x111

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v85

    const/4 v1, 0x2

    filled-new-array {v0, v2, v4, v1}, [I

    move-result-object v86

    const/4 v1, 0x4

    const/16 v3, -0x114

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v87

    filled-new-array/range {v5 .. v87}, [[I

    move-result-object v0

    sput-object v0, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    return-void
.end method

.method protected constructor whitelist test-api <init>()V
    .registers 5

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2049
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    .line 2050
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    .line 2051
    const-string v0, "?"

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    .line 2054
    const-string v0, "{1} {0}"

    filled-new-array {v0, v0, v0, v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->dateTimeFormats:[Ljava/lang/String;

    .line 2060
    const/16 v0, 0x10

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    .line 2061
    invoke-static {}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->-$$Nest$sfgetCOUNT()I

    move-result v1

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x1

    aput v1, v2, v3

    const/4 v1, 0x0

    aput v0, v2, v1

    const-class v0, Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    .line 2062
    const/16 v0, 0x48

    iput-char v0, p0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 2065
    iput-boolean v1, p0, Landroid/icu/text/DateTimePatternGenerator;->frozen:Z

    .line 2067
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher-IA;)V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 2068
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;-><init>()V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    .line 2069
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v0, v1}, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Landroid/icu/text/DateTimePatternGenerator$DistanceInfo-IA;)V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    .line 2416
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    .line 78
    return-void
.end method

.method private greylist-max-o addCLDRData(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Landroid/icu/util/ULocale;)V
    .registers 10
    .param p1, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    .param p2, "uLocale"    # Landroid/icu/util/ULocale;

    .line 273
    const-string v0, "calendar/"

    const-string v1, "android/icu/impl/data/icudt75b"

    invoke-static {v1, p2}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 274
    .local v1, "rb":Landroid/icu/impl/ICUResourceBundle;
    invoke-direct {p0, p2}, Landroid/icu/text/DateTimePatternGenerator;->getCalendarTypeToUse(Landroid/icu/util/ULocale;)Ljava/lang/String;

    move-result-object v2

    .line 284
    .local v2, "calendarTypeToUse":Ljava/lang/String;
    new-instance v3, Landroid/icu/text/DateTimePatternGenerator$AppendItemFormatsSink;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Landroid/icu/text/DateTimePatternGenerator$AppendItemFormatsSink;-><init>(Landroid/icu/text/DateTimePatternGenerator;Landroid/icu/text/DateTimePatternGenerator$AppendItemFormatsSink-IA;)V

    .line 286
    .local v3, "appendItemFormatsSink":Landroid/icu/text/DateTimePatternGenerator$AppendItemFormatsSink;
    :try_start_14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/appendItems"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v3}, Landroid/icu/impl/ICUResourceBundle;->getAllChildrenWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V
    :try_end_2e
    .catch Ljava/util/MissingResourceException; {:try_start_14 .. :try_end_2e} :catch_2f

    .line 290
    goto :goto_30

    .line 289
    :catch_2f
    move-exception v5

    .line 293
    :goto_30
    new-instance v5, Landroid/icu/text/DateTimePatternGenerator$AppendItemNamesSink;

    invoke-direct {v5, p0, v4}, Landroid/icu/text/DateTimePatternGenerator$AppendItemNamesSink;-><init>(Landroid/icu/text/DateTimePatternGenerator;Landroid/icu/text/DateTimePatternGenerator$AppendItemNamesSink-IA;)V

    move-object v4, v5

    .line 295
    .local v4, "appendItemNamesSink":Landroid/icu/text/DateTimePatternGenerator$AppendItemNamesSink;
    :try_start_36
    const-string v5, "fields"

    invoke-virtual {v1, v5, v4}, Landroid/icu/impl/ICUResourceBundle;->getAllChildrenWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V
    :try_end_3b
    .catch Ljava/util/MissingResourceException; {:try_start_36 .. :try_end_3b} :catch_3c

    .line 299
    goto :goto_3d

    .line 298
    :catch_3c
    move-exception v5

    .line 302
    :goto_3d
    new-instance v5, Landroid/icu/text/DateTimePatternGenerator$AvailableFormatsSink;

    invoke-direct {v5, p0, p1}, Landroid/icu/text/DateTimePatternGenerator$AvailableFormatsSink;-><init>(Landroid/icu/text/DateTimePatternGenerator;Landroid/icu/text/DateTimePatternGenerator$PatternInfo;)V

    .line 304
    .local v5, "availableFormatsSink":Landroid/icu/text/DateTimePatternGenerator$AvailableFormatsSink;
    :try_start_42
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/availableFormats"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v5}, Landroid/icu/impl/ICUResourceBundle;->getAllChildrenWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V
    :try_end_5c
    .catch Ljava/util/MissingResourceException; {:try_start_42 .. :try_end_5c} :catch_5d

    .line 308
    goto :goto_5e

    .line 307
    :catch_5d
    move-exception v0

    .line 309
    :goto_5e
    return-void
.end method

.method private greylist-max-o addCanonicalItems()V
    .registers 5

    .line 2150
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;

    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;-><init>()V

    .line 2152
    .local v0, "patternInfo":Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1a

    .line 2153
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v0}, Landroid/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    .line 2152
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 2155
    .end local v1    # "i":I
    :cond_1a
    return-void
.end method

.method private greylist-max-o addICUPatterns(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Landroid/icu/util/ULocale;)V
    .registers 8
    .param p1, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    .param p2, "uLocale"    # Landroid/icu/util/ULocale;

    .line 172
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/4 v1, 0x3

    if-gt v0, v1, :cond_2c

    .line 173
    invoke-static {v0, p2}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v2

    check-cast v2, Landroid/icu/text/SimpleDateFormat;

    .line 174
    .local v2, "df":Landroid/icu/text/SimpleDateFormat;
    invoke-virtual {v2}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4, p1}, Landroid/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    .line 175
    invoke-static {v0, p2}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/icu/text/SimpleDateFormat;

    .line 176
    invoke-virtual {v2}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v4, p1}, Landroid/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    .line 178
    if-ne v0, v1, :cond_29

    .line 179
    invoke-virtual {v2}, Landroid/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Landroid/icu/text/DateTimePatternGenerator;->consumeShortTimePattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$PatternInfo;)V

    .line 172
    .end local v2    # "df":Landroid/icu/text/SimpleDateFormat;
    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 182
    .end local v0    # "i":I
    :cond_2c
    return-void
.end method

.method private greylist-max-o adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;
    .registers 22
    .param p1, "patternWithMatcher"    # Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    .param p2, "inputRequest"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p4, "options"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;",
            "Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;",
            "Ljava/util/EnumSet<",
            "Landroid/icu/text/DateTimePatternGenerator$DTPGflags;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2211
    .local p3, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    iget-object v4, v0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    iget-object v5, v1, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    .line 2212
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 2213
    .local v4, "newPattern":Ljava/lang/StringBuilder;
    iget-object v5, v0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v5}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_149

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 2214
    .local v6, "item":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_3a

    .line 2215
    iget-object v7, v0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    move-object v8, v6

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_145

    .line 2217
    :cond_3a
    move-object v7, v6

    check-cast v7, Landroid/icu/text/DateTimePatternGenerator$VariableField;

    .line 2219
    .local v7, "variableField":Landroid/icu/text/DateTimePatternGenerator$VariableField;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/icu/text/DateTimePatternGenerator$VariableField;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2225
    .local v8, "fieldBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Landroid/icu/text/DateTimePatternGenerator$VariableField;->getType()I

    move-result v9

    .line 2229
    .local v9, "type":I
    sget-object v10, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;->FIX_FRACTIONAL_SECONDS:Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    invoke-virtual {v2, v10}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    const/16 v11, 0xd

    if-eqz v10, :cond_66

    if-ne v9, v11, :cond_66

    .line 2230
    iget-object v10, v0, Landroid/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2231
    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->-$$Nest$fgetoriginal(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;

    move-result-object v10

    const/16 v11, 0xe

    invoke-virtual {v10, v11, v8}, Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;->appendFieldTo(ILjava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    goto/16 :goto_142

    .line 2232
    :cond_66
    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->-$$Nest$fgettype(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)[I

    move-result-object v10

    aget v10, v10, v9

    if-eqz v10, :cond_142

    .line 2259
    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->-$$Nest$fgetoriginal(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;->getFieldChar(I)C

    move-result v10

    .line 2260
    .local v10, "reqFieldChar":C
    invoke-static/range {p2 .. p2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->-$$Nest$fgetoriginal(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;->getFieldLength(I)I

    move-result v12

    .line 2261
    .local v12, "reqFieldLen":I
    const/16 v13, 0x45

    const/4 v14, 0x3

    if-ne v10, v13, :cond_86

    if-ge v12, v14, :cond_86

    .line 2262
    const/4 v12, 0x3

    .line 2264
    :cond_86
    move v15, v12

    .line 2265
    .local v15, "adjFieldLen":I
    iget-object v13, v1, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 2266
    .local v13, "matcherWithSkeleton":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    const/16 v14, 0xb

    if-ne v9, v14, :cond_91

    and-int/lit16 v14, v3, 0x800

    if-eqz v14, :cond_9f

    :cond_91
    const/16 v14, 0xc

    if-ne v9, v14, :cond_99

    and-int/lit16 v14, v3, 0x1000

    if-eqz v14, :cond_9f

    :cond_99
    if-ne v9, v11, :cond_a4

    and-int/lit16 v11, v3, 0x2000

    if-nez v11, :cond_a4

    .line 2269
    :cond_9f
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    goto :goto_cc

    .line 2270
    :cond_a4
    if-eqz v13, :cond_cc

    const/16 v11, 0x63

    if-eq v10, v11, :cond_cc

    const/16 v11, 0x65

    if-eq v10, v11, :cond_cc

    .line 2275
    invoke-static {v13}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->-$$Nest$fgetoriginal(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/icu/text/DateTimePatternGenerator$SkeletonFields;->getFieldLength(I)I

    move-result v11

    .line 2276
    .local v11, "skelFieldLen":I
    invoke-virtual {v7}, Landroid/icu/text/DateTimePatternGenerator$VariableField;->isNumeric()Z

    move-result v14

    .line 2277
    .local v14, "patFieldIsNumeric":Z
    invoke-virtual {v13, v9}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->fieldIsNumeric(I)Z

    move-result v16

    .line 2278
    .local v16, "skelFieldIsNumeric":Z
    if-eq v11, v12, :cond_c8

    if-eqz v14, :cond_c4

    if-eqz v16, :cond_c8

    :cond_c4
    if-eqz v16, :cond_cc

    if-nez v14, :cond_cc

    .line 2282
    :cond_c8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    .line 2285
    .end local v11    # "skelFieldLen":I
    .end local v14    # "patFieldIsNumeric":Z
    .end local v16    # "skelFieldIsNumeric":Z
    :cond_cc
    :goto_cc
    const/16 v11, 0xb

    if-eq v9, v11, :cond_df

    const/4 v11, 0x3

    if-eq v9, v11, :cond_df

    const/4 v11, 0x6

    if-eq v9, v11, :cond_df

    const/4 v11, 0x1

    if-ne v9, v11, :cond_dd

    const/16 v11, 0x59

    if-ne v10, v11, :cond_df

    .line 2289
    :cond_dd
    move v11, v10

    goto :goto_e4

    .line 2290
    :cond_df
    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v11

    :goto_e4
    nop

    .line 2291
    .local v11, "c":C
    const/16 v14, 0x45

    if-ne v11, v14, :cond_ee

    const/4 v14, 0x3

    if-ge v15, v14, :cond_ee

    .line 2295
    const/16 v11, 0x65

    .line 2297
    :cond_ee
    const/16 v14, 0xb

    if-ne v9, v14, :cond_133

    .line 2305
    sget-object v14, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;->SKELETON_USES_CAP_J:Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    invoke-virtual {v2, v14}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_131

    iget-char v14, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    if-ne v10, v14, :cond_ff

    goto :goto_131

    .line 2307
    :cond_ff
    const/16 v14, 0x68

    if-ne v10, v14, :cond_10c

    iget-char v14, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    const/16 v1, 0x4b

    if-ne v14, v1, :cond_10c

    .line 2308
    const/16 v11, 0x4b

    goto :goto_133

    .line 2309
    :cond_10c
    const/16 v1, 0x6b

    const/16 v14, 0x48

    if-ne v10, v14, :cond_119

    iget-char v14, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    if-ne v14, v1, :cond_119

    .line 2310
    const/16 v11, 0x6b

    goto :goto_133

    .line 2311
    :cond_119
    if-ne v10, v1, :cond_124

    iget-char v1, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    const/16 v14, 0x48

    if-ne v1, v14, :cond_124

    .line 2312
    const/16 v11, 0x48

    goto :goto_133

    .line 2313
    :cond_124
    const/16 v1, 0x4b

    if-ne v10, v1, :cond_133

    iget-char v1, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    const/16 v14, 0x68

    if-ne v1, v14, :cond_133

    .line 2314
    const/16 v11, 0x68

    goto :goto_133

    .line 2306
    :cond_131
    :goto_131
    iget-char v11, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 2317
    :cond_133
    :goto_133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v8, v1

    .line 2318
    move v1, v15

    .local v1, "i":I
    :goto_13a
    if-lez v1, :cond_142

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x1

    goto :goto_13a

    .line 2320
    .end local v1    # "i":I
    .end local v10    # "reqFieldChar":C
    .end local v11    # "c":C
    .end local v12    # "reqFieldLen":I
    .end local v13    # "matcherWithSkeleton":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .end local v15    # "adjFieldLen":I
    :cond_142
    :goto_142
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 2322
    .end local v6    # "item":Ljava/lang/Object;
    .end local v7    # "variableField":Landroid/icu/text/DateTimePatternGenerator$VariableField;
    .end local v8    # "fieldBuilder":Ljava/lang/StringBuilder;
    .end local v9    # "type":I
    :goto_145
    move-object/from16 v1, p1

    goto/16 :goto_1e

    .line 2324
    :cond_149
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private greylist-max-o checkFrozen()V
    .registers 3

    .line 2080
    invoke-virtual {p0}, Landroid/icu/text/DateTimePatternGenerator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_7

    .line 2083
    return-void

    .line 2081
    :cond_7
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o consumeShortTimePattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$PatternInfo;)V
    .registers 3
    .param p1, "shortTimePattern"    # Ljava/lang/String;
    .param p2, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;

    .line 206
    invoke-direct {p0, p2, p1}, Landroid/icu/text/DateTimePatternGenerator;->hackTimes(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Ljava/lang/String;)V

    .line 207
    return-void
.end method

.method private greylist-max-o fillInMissing()V
    .registers 5

    .line 237
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0x10

    if-ge v0, v1, :cond_59

    .line 238
    invoke-virtual {p0, v0}, Landroid/icu/text/DateTimePatternGenerator;->getAppendItemFormat(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    .line 239
    const-string v1, "{0} \u251c{2}: {1}\u2524"

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/DateTimePatternGenerator;->setAppendItemFormat(ILjava/lang/String;)V

    .line 241
    :cond_10
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->WIDE:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_30

    .line 242
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->WIDE:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/DateTimePatternGenerator;->setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V

    .line 244
    :cond_30
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ABBREVIATED:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_43

    .line 245
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ABBREVIATED:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    sget-object v2, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->WIDE:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, v0, v2}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/DateTimePatternGenerator;->setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V

    .line 247
    :cond_43
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->NARROW:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_56

    .line 248
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->NARROW:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    sget-object v2, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ABBREVIATED:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, v0, v2}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/DateTimePatternGenerator;->setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V

    .line 237
    :cond_56
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 251
    .end local v0    # "i":I
    :cond_59
    return-void
.end method

.method private greylist-max-o getAllowedHourFormats(Landroid/icu/util/ULocale;)V
    .registers 11
    .param p1, "uLocale"    # Landroid/icu/util/ULocale;

    .line 355
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 356
    .local v0, "language":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/icu/util/ULocale;->getRegionForSupplementalData(Landroid/icu/util/ULocale;Z)Ljava/lang/String;

    move-result-object v2

    .line 358
    .local v2, "country":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 361
    :cond_15
    invoke-static {p1}, Landroid/icu/util/ULocale;->addLikelySubtags(Landroid/icu/util/ULocale;)Landroid/icu/util/ULocale;

    move-result-object v3

    .line 362
    .local v3, "max":Landroid/icu/util/ULocale;
    invoke-virtual {v3}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-virtual {v3}, Landroid/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v2

    .line 366
    .end local v3    # "max":Landroid/icu/util/ULocale;
    :cond_21
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_29

    .line 368
    const-string v0, "und"

    .line 370
    :cond_29
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 371
    const-string v2, "001"

    .line 374
    :cond_31
    invoke-direct {p0, v0, v2}, Landroid/icu/text/DateTimePatternGenerator;->getAllowedHourFormatsLangCountry(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 377
    .local v3, "list":[Ljava/lang/String;
    const/4 v4, 0x0

    .line 378
    .local v4, "defaultCharFromLocale":Ljava/lang/Character;
    const-string v5, "hours"

    invoke-virtual {p1, v5}, Landroid/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 379
    .local v5, "hourCycle":Ljava/lang/String;
    const/4 v6, 0x1

    if-eqz v5, :cond_90

    .line 380
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_d4

    :cond_46
    goto :goto_6f

    :sswitch_47
    const-string v7, "h24"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    move v7, v1

    goto :goto_70

    :sswitch_51
    const-string v7, "h23"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    move v7, v6

    goto :goto_70

    :sswitch_5b
    const-string v7, "h12"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    const/4 v7, 0x2

    goto :goto_70

    :sswitch_65
    const-string v7, "h11"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    const/4 v7, 0x3

    goto :goto_70

    :goto_6f
    const/4 v7, -0x1

    :goto_70
    packed-switch v7, :pswitch_data_e6

    goto :goto_90

    .line 391
    :pswitch_74
    const/16 v7, 0x4b

    invoke-static {v7}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    goto :goto_90

    .line 388
    :pswitch_7b
    const/16 v7, 0x68

    invoke-static {v7}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    .line 389
    goto :goto_90

    .line 385
    :pswitch_82
    const/16 v7, 0x48

    invoke-static {v7}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    .line 386
    goto :goto_90

    .line 382
    :pswitch_89
    const/16 v7, 0x6b

    invoke-static {v7}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    .line 383
    nop

    .line 397
    :cond_90
    :goto_90
    if-nez v3, :cond_a2

    .line 399
    :try_start_92
    invoke-static {v2}, Landroid/icu/util/Region;->getInstance(Ljava/lang/String;)Landroid/icu/util/Region;

    move-result-object v7

    .line 400
    .local v7, "region":Landroid/icu/util/Region;
    invoke-virtual {v7}, Landroid/icu/util/Region;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v2, v8

    .line 401
    invoke-direct {p0, v0, v2}, Landroid/icu/text/DateTimePatternGenerator;->getAllowedHourFormatsLangCountry(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8
    :try_end_9f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_92 .. :try_end_9f} :catch_a1

    move-object v3, v8

    .line 404
    .end local v7    # "region":Landroid/icu/util/Region;
    goto :goto_a2

    .line 402
    :catch_a1
    move-exception v7

    .line 407
    :cond_a2
    :goto_a2
    if-eqz v3, :cond_be

    .line 408
    if-eqz v4, :cond_ab

    invoke-virtual {v4}, Ljava/lang/Character;->charValue()C

    move-result v1

    goto :goto_b1

    :cond_ab
    aget-object v7, v3, v1

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    :goto_b1
    iput-char v1, p0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 409
    array-length v1, v3

    sub-int/2addr v1, v6

    invoke-static {v3, v6, v1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->allowedHourFormats:[Ljava/lang/String;

    goto :goto_d3

    .line 411
    :cond_be
    sget-object v6, Landroid/icu/text/DateTimePatternGenerator;->LAST_RESORT_ALLOWED_HOUR_FORMAT:[Ljava/lang/String;

    iput-object v6, p0, Landroid/icu/text/DateTimePatternGenerator;->allowedHourFormats:[Ljava/lang/String;

    .line 412
    if-eqz v4, :cond_c9

    invoke-virtual {v4}, Ljava/lang/Character;->charValue()C

    move-result v1

    goto :goto_d1

    :cond_c9
    iget-object v6, p0, Landroid/icu/text/DateTimePatternGenerator;->allowedHourFormats:[Ljava/lang/String;

    aget-object v6, v6, v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    :goto_d1
    iput-char v1, p0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 414
    :goto_d3
    return-void

    :sswitch_data_d4
    .sparse-switch
        0x18c88 -> :sswitch_65
        0x18c89 -> :sswitch_5b
        0x18ca9 -> :sswitch_51
        0x18caa -> :sswitch_47
    .end sparse-switch

    :pswitch_data_e6
    .packed-switch 0x0
        :pswitch_89
        :pswitch_82
        :pswitch_7b
        :pswitch_74
    .end packed-switch
.end method

.method private blacklist getAllowedHourFormatsLangCountry(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 6
    .param p1, "language"    # Ljava/lang/String;
    .param p2, "country"    # Ljava/lang/String;

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 329
    .local v0, "langCountry":Ljava/lang/String;
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->LOCALE_TO_ALLOWED_HOUR:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 330
    .local v1, "list":[Ljava/lang/String;
    if-nez v1, :cond_2a

    .line 331
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->LOCALE_TO_ALLOWED_HOUR:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v1, v2

    check-cast v1, [Ljava/lang/String;

    .line 333
    :cond_2a
    return-object v1
.end method

.method private greylist-max-o getAppendFormat(I)Ljava/lang/String;
    .registers 3
    .param p1, "foundMask"    # I

    .line 2125
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public static greylist-max-o getAppendFormatNumber(Landroid/icu/impl/UResource$Key;)I
    .registers 3
    .param p0, "key"    # Landroid/icu/impl/UResource$Key;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 568
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 569
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p0, v1}, Landroid/icu/impl/UResource$Key;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 570
    return v0

    .line 568
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 573
    .end local v0    # "i":I
    :cond_14
    const/4 v0, -0x1

    return v0
.end method

.method public static greylist-max-o getAppendFormatNumber(Ljava/lang/String;)I
    .registers 3
    .param p0, "string"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 583
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 584
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 585
    return v0

    .line 583
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 588
    .end local v0    # "i":I
    :cond_14
    const/4 v0, -0x1

    return v0
.end method

.method private greylist-max-o getAppendName(I)Ljava/lang/String;
    .registers 6
    .param p1, "foundMask"    # I

    .line 2122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    aget-object v2, v2, p1

    sget v3, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH_INT:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private greylist-max-o getBestAppending(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;
    .registers 24
    .param p1, "source"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p2, "missingFields"    # I
    .param p3, "distInfo"    # Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;
    .param p4, "skipMatcher"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p6, "options"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;",
            "I",
            "Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;",
            "Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;",
            "Ljava/util/EnumSet<",
            "Landroid/icu/text/DateTimePatternGenerator$DTPGflags;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2090
    .local p5, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p6

    const/4 v5, 0x0

    .line 2091
    .local v5, "resultPattern":Ljava/lang/String;
    if-eqz v2, :cond_78

    .line 2092
    invoke-direct/range {p0 .. p4}, Landroid/icu/text/DateTimePatternGenerator;->getBestRaw(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object v6

    .line 2093
    .local v6, "resultPatternWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    move-object/from16 v7, p5

    invoke-direct {v0, v6, v1, v7, v4}, Landroid/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v5

    .line 2095
    .end local p5    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    .local v7, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    :goto_17
    iget v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    if-eqz v8, :cond_75

    .line 2099
    iget v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    const/16 v9, 0x6000

    and-int/2addr v8, v9

    const/16 v10, 0x4000

    if-ne v8, v10, :cond_3e

    and-int/lit16 v8, v2, 0x6000

    if-ne v8, v9, :cond_3e

    .line 2101
    iput-object v5, v6, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    .line 2102
    invoke-static {v7}, Ljava/util/EnumSet;->copyOf(Ljava/util/EnumSet;)Ljava/util/EnumSet;

    move-result-object v7

    .line 2103
    sget-object v8, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;->FIX_FRACTIONAL_SECONDS:Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    invoke-virtual {v7, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 2104
    invoke-direct {v0, v6, v1, v7, v4}, Landroid/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v5

    .line 2105
    iget v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    and-int/lit16 v8, v8, -0x4001

    iput v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    .line 2106
    goto :goto_17

    .line 2109
    :cond_3e
    iget v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    .line 2110
    .local v8, "startingMask":I
    iget v9, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    move-object/from16 v10, p4

    invoke-direct {v0, v1, v9, v3, v10}, Landroid/icu/text/DateTimePatternGenerator;->getBestRaw(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object v9

    .line 2111
    .local v9, "tempWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    invoke-direct {v0, v9, v1, v7, v4}, Landroid/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v11

    .line 2112
    .local v11, "temp":Ljava/lang/String;
    iget v12, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    not-int v12, v12

    and-int/2addr v12, v8

    .line 2113
    .local v12, "foundMask":I
    invoke-direct {v0, v12}, Landroid/icu/text/DateTimePatternGenerator;->getTopBitNumber(I)I

    move-result v13

    .line 2114
    .local v13, "topField":I
    nop

    .line 2115
    invoke-direct {v0, v13}, Landroid/icu/text/DateTimePatternGenerator;->getAppendFormat(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x3

    new-array v1, v15, [Ljava/lang/CharSequence;

    const/16 v16, 0x0

    aput-object v5, v1, v16

    const/16 v16, 0x1

    aput-object v11, v1, v16

    invoke-direct {v0, v13}, Landroid/icu/text/DateTimePatternGenerator;->getAppendName(I)Ljava/lang/String;

    move-result-object v16

    const/4 v15, 0x2

    aput-object v16, v1, v15

    .line 2114
    const/4 v0, 0x3

    invoke-static {v14, v15, v0, v1}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 2116
    .end local v8    # "startingMask":I
    .end local v9    # "tempWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    .end local v11    # "temp":Ljava/lang/String;
    .end local v12    # "foundMask":I
    .end local v13    # "topField":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_17

    .line 2095
    :cond_75
    move-object/from16 v10, p4

    goto :goto_7c

    .line 2091
    .end local v6    # "resultPatternWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    .end local v7    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    .restart local p5    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    :cond_78
    move-object/from16 v10, p4

    move-object/from16 v7, p5

    .line 2118
    .end local p5    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    .restart local v7    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    :goto_7c
    return-object v5
.end method

.method private greylist-max-o getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;
    .registers 5
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "skipMatcher"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p3, "options"    # I

    .line 650
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;IZ)Ljava/lang/String;
    .registers 23
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "skipMatcher"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p3, "options"    # I
    .param p4, "allowDuplicateFields"    # Z

    .line 661
    move-object/from16 v8, p0

    const-class v0, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 663
    .local v9, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    move-object/from16 v10, p1

    invoke-direct {v8, v10, v9}, Landroid/icu/text/DateTimePatternGenerator;->mapSkeletonMetacharacters(Ljava/lang/String;Ljava/util/EnumSet;)Ljava/lang/String;

    move-result-object v11

    .line 665
    .local v11, "skeletonMapped":Ljava/lang/String;
    monitor-enter p0

    .line 668
    :try_start_f
    iget-object v0, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_bd

    move/from16 v12, p4

    :try_start_15
    invoke-virtual {v0, v11, v1, v12}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 669
    iget-object v0, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_b7

    const/4 v2, -0x1

    move-object/from16 v13, p2

    :try_start_1f
    invoke-direct {v8, v0, v2, v1, v13}, Landroid/icu/text/DateTimePatternGenerator;->getBestRaw(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object v0

    .line 670
    .local v0, "bestWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    iget v1, v1, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    if-nez v1, :cond_39

    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    iget v1, v1, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->extraFieldMask:I

    if-nez v1, :cond_39

    .line 672
    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    :try_end_31
    .catchall {:try_start_1f .. :try_end_31} :catchall_b5

    move/from16 v14, p3

    :try_start_33
    invoke-direct {v8, v0, v1, v9, v14}, Landroid/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v1

    monitor-exit p0

    return-object v1

    .line 670
    :cond_39
    move/from16 v14, p3

    .line 674
    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getFieldMask()I

    move-result v1

    move v15, v1

    .line 677
    .local v15, "neededFields":I
    iget-object v2, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    and-int/lit16 v3, v15, 0x3ff

    iget-object v4, v8, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move-object v6, v9

    move/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Landroid/icu/text/DateTimePatternGenerator;->getBestAppending(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v16, v1

    .line 678
    .local v16, "datePattern":Ljava/lang/String;
    iget-object v2, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const v1, 0xfc00

    and-int v3, v15, v1

    iget-object v4, v8, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move-object v6, v9

    move/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Landroid/icu/text/DateTimePatternGenerator;->getBestAppending(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 679
    .end local v15    # "neededFields":I
    .local v0, "timePattern":Ljava/lang/String;
    monitor-exit p0
    :try_end_6b
    .catchall {:try_start_33 .. :try_end_6b} :catchall_c6

    .line 681
    if-nez v16, :cond_74

    if-nez v0, :cond_72

    const-string v1, ""

    goto :goto_73

    :cond_72
    move-object v1, v0

    :goto_73
    return-object v1

    .line 682
    :cond_74
    if-nez v0, :cond_77

    return-object v16

    .line 684
    :cond_77
    iget-object v1, v8, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toCanonicalString()Ljava/lang/String;

    move-result-object v1

    .line 685
    .local v1, "canonicalSkeleton":Ljava/lang/String;
    const/4 v2, 0x3

    .line 686
    .local v2, "style":I
    const/4 v3, 0x0

    .line 687
    .local v3, "monthFieldLen":I
    const/16 v4, 0x4d

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 688
    .local v5, "monthFieldOffset":I
    const/4 v6, 0x1

    if-ltz v5, :cond_8f

    .line 689
    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/2addr v4, v6

    sub-int v3, v4, v5

    .line 691
    :cond_8f
    const/4 v4, 0x4

    if-ne v3, v4, :cond_9e

    .line 692
    const/16 v4, 0x45

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_9c

    .line 693
    const/4 v2, 0x0

    goto :goto_a2

    .line 695
    :cond_9c
    const/4 v2, 0x1

    goto :goto_a2

    .line 697
    :cond_9e
    const/4 v4, 0x3

    if-ne v3, v4, :cond_a2

    .line 698
    const/4 v2, 0x2

    .line 701
    :cond_a2
    :goto_a2
    nop

    .line 702
    invoke-virtual {v8, v2}, Landroid/icu/text/DateTimePatternGenerator;->getDateTimeFormat(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    new-array v15, v7, [Ljava/lang/CharSequence;

    const/16 v17, 0x0

    aput-object v0, v15, v17

    aput-object v16, v15, v6

    .line 701
    invoke-static {v4, v7, v7, v15}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 679
    .end local v0    # "timePattern":Ljava/lang/String;
    .end local v1    # "canonicalSkeleton":Ljava/lang/String;
    .end local v2    # "style":I
    .end local v3    # "monthFieldLen":I
    .end local v5    # "monthFieldOffset":I
    .end local v16    # "datePattern":Ljava/lang/String;
    :catchall_b5
    move-exception v0

    goto :goto_ba

    :catchall_b7
    move-exception v0

    move-object/from16 v13, p2

    :goto_ba
    move/from16 v14, p3

    goto :goto_c4

    :catchall_bd
    move-exception v0

    move-object/from16 v13, p2

    move/from16 v14, p3

    move/from16 v12, p4

    :goto_c4
    :try_start_c4
    monitor-exit p0
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c6

    throw v0

    :catchall_c6
    move-exception v0

    goto :goto_c4
.end method

.method private greylist-max-o getBestRaw(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    .registers 15
    .param p1, "source"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .param p2, "includeMask"    # I
    .param p3, "missingFields"    # Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;
    .param p4, "skipMatcher"    # Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 2160
    const v0, 0x7fffffff

    .line 2161
    .local v0, "bestDistance":I
    const/high16 v1, -0x80000000

    .line 2162
    .local v1, "bestMissingFieldMask":I
    new-instance v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    const-string v3, ""

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;-><init>(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)V

    .line 2163
    .local v2, "bestPatternWithMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    new-instance v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v3, v4}, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Landroid/icu/text/DateTimePatternGenerator$DistanceInfo-IA;)V

    .line 2164
    .local v3, "tempInfo":Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;
    iget-object v5, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 2165
    .local v6, "trial":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    invoke-virtual {v6, p4}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2f

    .line 2166
    goto :goto_1c

    .line 2168
    :cond_2f
    invoke-virtual {p1, v6, p2, v3}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getDistance(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILandroid/icu/text/DateTimePatternGenerator$DistanceInfo;)I

    move-result v7

    .line 2178
    .local v7, "distance":I
    if-lt v7, v0, :cond_3b

    if-ne v7, v0, :cond_59

    iget v8, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    if-ge v1, v8, :cond_59

    .line 2179
    :cond_3b
    move v0, v7

    .line 2180
    iget v1, v3, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    .line 2181
    iget-object v8, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v8, v6}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 2182
    .local v8, "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    iget-object v9, v8, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v9, v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    .line 2185
    iget-boolean v9, v8, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz v9, :cond_51

    .line 2186
    iput-object v6, v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    goto :goto_53

    .line 2188
    :cond_51
    iput-object v4, v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 2190
    :goto_53
    invoke-virtual {p3, v3}, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;->setTo(Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;)V

    .line 2191
    if-nez v7, :cond_59

    .line 2192
    goto :goto_5a

    .line 2195
    .end local v6    # "trial":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .end local v7    # "distance":I
    .end local v8    # "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    :cond_59
    goto :goto_1c

    .line 2196
    :cond_5a
    :goto_5a
    return-object v2
.end method

.method private static blacklist getCLDRFieldAndWidthNumber(Landroid/icu/impl/UResource$Key;)I
    .registers 5
    .param p0, "key"    # Landroid/icu/impl/UResource$Key;

    .line 592
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_30

    .line 593
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_7
    invoke-static {}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->-$$Nest$sfgetCOUNT()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 594
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    aget-object v2, v2, v0

    sget-object v3, Landroid/icu/text/DateTimePatternGenerator;->CLDR_FIELD_WIDTH:[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    aget-object v3, v3, v1

    invoke-static {v3}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->-$$Nest$mcldrKey(Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 595
    .local v2, "fullKey":Ljava/lang/String;
    invoke-virtual {p0, v2}, Landroid/icu/impl/UResource$Key;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 596
    invoke-static {}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->-$$Nest$sfgetCOUNT()I

    move-result v3

    mul-int/2addr v3, v0

    add-int/2addr v3, v1

    return v3

    .line 593
    .end local v2    # "fullKey":Ljava/lang/String;
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 592
    .end local v1    # "j":I
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 600
    .end local v0    # "i":I
    :cond_30
    const/4 v0, -0x1

    return v0
.end method

.method private greylist-max-o getCalendarTypeToUse(Landroid/icu/util/ULocale;)Ljava/lang/String;
    .registers 5
    .param p1, "uLocale"    # Landroid/icu/util/ULocale;

    .line 187
    const-string v0, "calendar"

    invoke-virtual {p1, v0}, Landroid/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 188
    .local v1, "calendarTypeToUse":Ljava/lang/String;
    if-nez v1, :cond_10

    .line 189
    const/4 v2, 0x1

    invoke-static {v0, p1, v2}, Landroid/icu/util/Calendar;->getKeywordValuesForLocale(Ljava/lang/String;Landroid/icu/util/ULocale;Z)[Ljava/lang/String;

    move-result-object v0

    .line 190
    .local v0, "preferredCalendarTypes":[Ljava/lang/String;
    const/4 v2, 0x0

    aget-object v1, v0, v2

    .line 192
    .end local v0    # "preferredCalendarTypes":[Ljava/lang/String;
    :cond_10
    if-nez v1, :cond_14

    .line 193
    const-string v1, "gregorian"

    .line 195
    :cond_14
    return-object v1
.end method

.method private static greylist-max-o getCanonicalChar(IC)C
    .registers 5
    .param p0, "field"    # I
    .param p1, "reference"    # C

    .line 2480
    const/16 v0, 0x68

    if-eq p1, v0, :cond_39

    const/16 v1, 0x4b

    if-ne p1, v1, :cond_9

    goto :goto_39

    .line 2485
    :cond_9
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_a
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_20

    .line 2486
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v1, v1, v0

    .line 2487
    .local v1, "row":[I
    const/4 v2, 0x1

    aget v2, v1, v2

    if-ne v2, p0, :cond_1d

    .line 2488
    const/4 v2, 0x0

    aget v2, v1, v2

    int-to-char v2, v2

    return v2

    .line 2485
    .end local v1    # "row":[I
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 2491
    .end local v0    # "i":I
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not find field "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2481
    :cond_39
    :goto_39
    return v0
.end method

.method private static greylist-max-o getCanonicalIndex(Ljava/lang/String;Z)I
    .registers 10
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "strict"    # Z

    .line 2452
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 2453
    .local v0, "len":I
    const/4 v1, -0x1

    if-nez v0, :cond_8

    .line 2454
    return v1

    .line 2456
    :cond_8
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 2458
    .local v3, "ch":I
    const/4 v4, 0x1

    .local v4, "i":I
    :goto_e
    if-ge v4, v0, :cond_1a

    .line 2459
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v5, v3, :cond_17

    .line 2460
    return v1

    .line 2458
    :cond_17
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 2463
    .end local v4    # "i":I
    :cond_1a
    const/4 v4, -0x1

    .line 2464
    .local v4, "bestRow":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1c
    sget-object v6, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    array-length v6, v6

    if-ge v5, v6, :cond_3c

    .line 2465
    sget-object v6, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v6, v6, v5

    .line 2466
    .local v6, "row":[I
    aget v7, v6, v2

    if-eq v7, v3, :cond_2a

    goto :goto_38

    .line 2467
    :cond_2a
    move v4, v5

    .line 2468
    const/4 v7, 0x3

    aget v7, v6, v7

    if-le v7, v0, :cond_31

    goto :goto_38

    .line 2469
    :cond_31
    array-length v7, v6

    add-int/lit8 v7, v7, -0x1

    aget v7, v6, v7

    if-ge v7, v0, :cond_3b

    .line 2464
    .end local v6    # "row":[I
    :goto_38
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    .line 2470
    .restart local v6    # "row":[I
    :cond_3b
    return v5

    .line 2472
    .end local v5    # "i":I
    .end local v6    # "row":[I
    :cond_3c
    if-eqz p1, :cond_3f

    goto :goto_40

    :cond_3f
    move v1, v4

    :goto_40
    return v1
.end method

.method public static whitelist test-api getEmptyInstance()Landroid/icu/text/DateTimePatternGenerator;
    .registers 1

    .line 68
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator;

    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator;-><init>()V

    .line 69
    .local v0, "instance":Landroid/icu/text/DateTimePatternGenerator;
    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator;->addCanonicalItems()V

    .line 70
    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator;->fillInMissing()V

    .line 71
    return-object v0
.end method

.method private static greylist-max-o getFilteredPattern(Landroid/icu/text/DateTimePatternGenerator$FormatParser;Ljava/util/BitSet;)Ljava/lang/String;
    .registers 6
    .param p0, "fp"    # Landroid/icu/text/DateTimePatternGenerator$FormatParser;
    .param p1, "nuke"    # Ljava/util/BitSet;

    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-static {p0}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 544
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_36

    .line 545
    :cond_17
    invoke-static {p0}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 546
    .local v2, "item":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_2f

    .line 547
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_36

    .line 549
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    .end local v2    # "item":Ljava/lang/Object;
    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 552
    .end local v1    # "i":I
    :cond_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static greylist-max-o getFrozenInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 4
    .param p0, "uLocale"    # Landroid/icu/util/ULocale;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 117
    invoke-virtual {p0}, Landroid/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    .local v0, "localeKey":Ljava/lang/String;
    sget-object v1, Landroid/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Landroid/icu/impl/ICUCache;

    invoke-interface {v1, v0}, Landroid/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateTimePatternGenerator;

    .line 119
    .local v1, "result":Landroid/icu/text/DateTimePatternGenerator;
    if-eqz v1, :cond_f

    .line 120
    return-object v1

    .line 123
    :cond_f
    new-instance v2, Landroid/icu/text/DateTimePatternGenerator;

    invoke-direct {v2}, Landroid/icu/text/DateTimePatternGenerator;-><init>()V

    move-object v1, v2

    .line 124
    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/icu/text/DateTimePatternGenerator;->initData(Landroid/icu/util/ULocale;Z)V

    .line 127
    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator;->freeze()Landroid/icu/text/DateTimePatternGenerator;

    .line 128
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Landroid/icu/impl/ICUCache;

    invoke-interface {v2, v0, v1}, Landroid/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 129
    return-object v1
.end method

.method public static whitelist test-api getInstance()Landroid/icu/text/DateTimePatternGenerator;
    .registers 1

    .line 85
    sget-object v0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 2
    .param p0, "uLocale"    # Landroid/icu/util/ULocale;

    .line 93
    invoke-static {p0}, Landroid/icu/text/DateTimePatternGenerator;->getFrozenInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator;->cloneAsThawed()Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getInstance(Ljava/util/Locale;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 2
    .param p0, "locale"    # Ljava/util/Locale;

    .line 101
    invoke-static {p0}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Landroid/icu/text/DateTimePatternGenerator;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getInstanceNoStdPat(Landroid/icu/util/ULocale;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 3
    .param p0, "uLocale"    # Landroid/icu/util/ULocale;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 143
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator;

    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator;-><init>()V

    .line 144
    .local v0, "result":Landroid/icu/text/DateTimePatternGenerator;
    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroid/icu/text/DateTimePatternGenerator;->initData(Landroid/icu/util/ULocale;Z)V

    .line 145
    return-object v0
.end method

.method private static greylist-max-o getName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "s"    # Ljava/lang/String;

    .line 2435
    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result v1

    .line 2436
    .local v1, "i":I
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    sget-object v3, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v3, v3, v1

    aget v0, v3, v0

    aget-object v0, v2, v0

    .line 2437
    .local v0, "name":Ljava/lang/String;
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v2, v2, v1

    const/4 v3, 0x2

    aget v2, v2, v3

    if-gez v2, :cond_2c

    .line 2438
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":S"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3f

    .line 2441
    :cond_2c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":N"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2443
    :goto_3f
    return-object v0
.end method

.method private greylist-max-o getSet(Ljava/lang/String;)Ljava/util/TreeSet;
    .registers 8
    .param p1, "id"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2013
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p1}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v0

    .line 2014
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 2015
    .local v1, "result":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_13
    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2016
    .local v3, "obj":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2017
    .local v4, "item":Ljava/lang/String;
    const-string v5, "G"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_13

    const-string v5, "a"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_32

    .line 2018
    goto :goto_13

    .line 2020
    :cond_32
    invoke-virtual {v1, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 2021
    .end local v3    # "obj":Ljava/lang/Object;
    .end local v4    # "item":Ljava/lang/String;
    goto :goto_13

    .line 2022
    :cond_36
    return-object v1
.end method

.method private greylist-max-o getTopBitNumber(I)I
    .registers 4
    .param p1, "foundMask"    # I

    .line 2141
    const/4 v0, 0x0

    .line 2142
    .local v0, "i":I
    :goto_1
    if-eqz p1, :cond_8

    .line 2143
    ushr-int/lit8 p1, p1, 0x1

    .line 2144
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2146
    :cond_8
    add-int/lit8 v1, v0, -0x1

    return v1
.end method

.method private greylist-max-o hackTimes(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Ljava/lang/String;)V
    .registers 14
    .param p1, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    .param p2, "shortTimePattern"    # Ljava/lang/String;

    .line 492
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p2}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 495
    .local v0, "mmss":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 496
    .local v1, "gotMm":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    iget-object v3, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x73

    const/4 v5, 0x0

    if-ge v2, v3, :cond_70

    .line 497
    iget-object v3, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 498
    .local v3, "item":Ljava/lang/Object;
    instance-of v6, v3, Ljava/lang/String;

    if-eqz v6, :cond_39

    .line 499
    if-eqz v1, :cond_6d

    .line 500
    iget-object v4, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_6d

    .line 503
    :cond_39
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 504
    .local v6, "ch":C
    const/16 v7, 0x6d

    if-ne v6, v7, :cond_4a

    .line 505
    const/4 v1, 0x1

    .line 506
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_6d

    .line 507
    :cond_4a
    if-ne v6, v4, :cond_5a

    .line 508
    if-nez v1, :cond_4f

    .line 509
    goto :goto_70

    .line 511
    :cond_4f
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 512
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7, v5, p1}, Landroid/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    .line 513
    goto :goto_70

    .line 514
    :cond_5a
    if-nez v1, :cond_70

    const/16 v7, 0x7a

    if-eq v6, v7, :cond_70

    const/16 v7, 0x5a

    if-eq v6, v7, :cond_70

    const/16 v7, 0x76

    if-eq v6, v7, :cond_70

    const/16 v7, 0x56

    if-ne v6, v7, :cond_6d

    .line 515
    goto :goto_70

    .line 496
    .end local v3    # "item":Ljava/lang/Object;
    .end local v6    # "ch":C
    :cond_6d
    :goto_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 521
    .end local v2    # "i":I
    :cond_70
    :goto_70
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2}, Ljava/util/BitSet;-><init>()V

    .line 522
    .local v2, "variables":Ljava/util/BitSet;
    new-instance v3, Ljava/util/BitSet;

    invoke-direct {v3}, Ljava/util/BitSet;-><init>()V

    .line 523
    .local v3, "nuke":Ljava/util/BitSet;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_7b
    iget-object v7, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v7}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_bd

    .line 524
    iget-object v7, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v7}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->-$$Nest$fgetitems(Landroid/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 525
    .local v7, "item":Ljava/lang/Object;
    instance-of v8, v7, Landroid/icu/text/DateTimePatternGenerator$VariableField;

    if-eqz v8, :cond_ba

    .line 526
    invoke-virtual {v2, v6}, Ljava/util/BitSet;->set(I)V

    .line 527
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 528
    .local v8, "ch":C
    if-eq v8, v4, :cond_a6

    const/16 v9, 0x53

    if-ne v8, v9, :cond_ba

    .line 529
    :cond_a6
    invoke-virtual {v3, v6}, Ljava/util/BitSet;->set(I)V

    .line 530
    add-int/lit8 v9, v6, -0x1

    .local v9, "j":I
    :goto_ab
    if-ltz v9, :cond_ba

    .line 531
    invoke-virtual {v2, v9}, Ljava/util/BitSet;->get(I)Z

    move-result v10

    if-eqz v10, :cond_b4

    goto :goto_ba

    .line 532
    :cond_b4
    invoke-virtual {v3, v6}, Ljava/util/BitSet;->set(I)V

    .line 530
    add-int/lit8 v9, v9, 0x1

    goto :goto_ab

    .line 523
    .end local v7    # "item":Ljava/lang/Object;
    .end local v8    # "ch":C
    .end local v9    # "j":I
    :cond_ba
    :goto_ba
    add-int/lit8 v6, v6, 0x1

    goto :goto_7b

    .line 537
    .end local v6    # "i":I
    :cond_bd
    iget-object v4, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v4, v3}, Landroid/icu/text/DateTimePatternGenerator;->getFilteredPattern(Landroid/icu/text/DateTimePatternGenerator$FormatParser;Ljava/util/BitSet;)Ljava/lang/String;

    move-result-object v4

    .line 538
    .local v4, "hhmm":Ljava/lang/String;
    invoke-virtual {p0, v4, v5, p1}, Landroid/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    .line 539
    return-void
.end method

.method private blacklist initData(Landroid/icu/util/ULocale;Z)V
    .registers 5
    .param p1, "uLocale"    # Landroid/icu/util/ULocale;
    .param p2, "skipStdPatterns"    # Z

    .line 152
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;

    invoke-direct {v0}, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;-><init>()V

    .line 154
    .local v0, "returnInfo":Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->addCanonicalItems()V

    .line 155
    if-nez p2, :cond_d

    .line 156
    invoke-direct {p0, v0, p1}, Landroid/icu/text/DateTimePatternGenerator;->addICUPatterns(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Landroid/icu/util/ULocale;)V

    .line 158
    :cond_d
    invoke-direct {p0, v0, p1}, Landroid/icu/text/DateTimePatternGenerator;->addCLDRData(Landroid/icu/text/DateTimePatternGenerator$PatternInfo;Landroid/icu/util/ULocale;)V

    .line 159
    if-nez p2, :cond_16

    .line 160
    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->setDateTimeFromCalendar(Landroid/icu/util/ULocale;)V

    goto :goto_1b

    .line 163
    :cond_16
    const-string v1, "{1} {0}"

    invoke-virtual {p0, v1}, Landroid/icu/text/DateTimePatternGenerator;->setDateTimeFormat(Ljava/lang/String;)V

    .line 165
    :goto_1b
    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->setDecimalSymbols(Landroid/icu/util/ULocale;)V

    .line 166
    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->getAllowedHourFormats(Landroid/icu/util/ULocale;)V

    .line 167
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->fillInMissing()V

    .line 168
    return-void
.end method

.method private greylist-max-o isAvailableFormatSet(Ljava/lang/String;)Z
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 1490
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static greylist-max-o isSingleField(Ljava/lang/String;)Z
    .registers 5
    .param p0, "skeleton"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1462
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1463
    .local v1, "first":C
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_16

    .line 1464
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v1, :cond_13

    return v0

    .line 1463
    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 1466
    .end local v2    # "i":I
    :cond_16
    const/4 v0, 0x1

    return v0
.end method

.method private greylist-max-o mapSkeletonMetacharacters(Ljava/lang/String;Ljava/util/EnumSet;)Ljava/lang/String;
    .registers 19
    .param p1, "skeleton"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/EnumSet<",
            "Landroid/icu/text/DateTimePatternGenerator$DTPGflags;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 713
    .local p2, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Landroid/icu/text/DateTimePatternGenerator$DTPGflags;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 714
    .local v2, "skeletonCopy":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .line 715
    .local v3, "inQuoted":Z
    const/4 v4, 0x0

    .local v4, "patPos":I
    :goto_b
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_b0

    .line 716
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 717
    .local v5, "patChr":C
    const/16 v6, 0x27

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v5, v6, :cond_23

    .line 718
    if-nez v3, :cond_1e

    move v7, v8

    :cond_1e
    move v3, v7

    move-object/from16 v10, p2

    goto/16 :goto_ac

    .line 719
    :cond_23
    if-nez v3, :cond_aa

    .line 726
    const/16 v6, 0x48

    const/16 v9, 0x6a

    if-eq v5, v9, :cond_49

    const/16 v10, 0x43

    if-ne v5, v10, :cond_32

    move-object/from16 v10, p2

    goto :goto_4b

    .line 756
    :cond_32
    const/16 v7, 0x4a

    if-ne v5, v7, :cond_42

    .line 759
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 760
    sget-object v6, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;->SKELETON_USES_CAP_J:Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    move-object/from16 v10, p2

    invoke-virtual {v10, v6}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_ac

    .line 762
    :cond_42
    move-object/from16 v10, p2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_ac

    .line 726
    :cond_49
    move-object/from16 v10, p2

    .line 727
    :goto_4b
    const/4 v11, 0x0

    .line 728
    .local v11, "extraLen":I
    :goto_4c
    add-int/lit8 v12, v4, 0x1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_61

    add-int/lit8 v12, v4, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-ne v12, v5, :cond_61

    .line 729
    add-int/lit8 v11, v11, 0x1

    .line 730
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    .line 732
    :cond_61
    and-int/lit8 v12, v11, 0x1

    add-int/2addr v12, v8

    .line 733
    .local v12, "hourLen":I
    const/4 v13, 0x2

    if-ge v11, v13, :cond_69

    move v13, v8

    goto :goto_6d

    :cond_69
    shr-int/lit8 v13, v11, 0x1

    add-int/lit8 v13, v13, 0x3

    .line 734
    .local v13, "dayPeriodLen":I
    :goto_6d
    const/16 v14, 0x68

    .line 735
    .local v14, "hourChar":C
    const/16 v15, 0x61

    .line 736
    .local v15, "dayPeriodChar":C
    if-ne v5, v9, :cond_76

    .line 737
    iget-char v7, v0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .end local v14    # "hourChar":C
    .local v7, "hourChar":C
    goto :goto_90

    .line 739
    .end local v7    # "hourChar":C
    .restart local v14    # "hourChar":C
    :cond_76
    iget-object v9, v0, Landroid/icu/text/DateTimePatternGenerator;->allowedHourFormats:[Ljava/lang/String;

    aget-object v9, v9, v7

    .line 740
    .local v9, "bestAllowed":Ljava/lang/String;
    invoke-virtual {v9, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 742
    .end local v14    # "hourChar":C
    .restart local v7    # "hourChar":C
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14

    sub-int/2addr v14, v8

    invoke-virtual {v9, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 743
    .local v14, "last":C
    const/16 v8, 0x62

    if-eq v14, v8, :cond_8f

    const/16 v8, 0x42

    if-ne v14, v8, :cond_90

    .line 744
    :cond_8f
    move v15, v14

    .line 747
    .end local v9    # "bestAllowed":Ljava/lang/String;
    .end local v14    # "last":C
    :cond_90
    :goto_90
    if-eq v7, v6, :cond_96

    const/16 v6, 0x6b

    if-ne v7, v6, :cond_97

    .line 748
    :cond_96
    const/4 v13, 0x0

    .line 750
    :cond_97
    :goto_97
    add-int/lit8 v6, v13, -0x1

    .end local v13    # "dayPeriodLen":I
    .local v6, "dayPeriodLen":I
    if-lez v13, :cond_a0

    .line 751
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v13, v6

    goto :goto_97

    .line 753
    :cond_a0
    :goto_a0
    add-int/lit8 v8, v12, -0x1

    .end local v12    # "hourLen":I
    .local v8, "hourLen":I
    if-lez v12, :cond_a9

    .line 754
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v12, v8

    goto :goto_a0

    .line 756
    .end local v6    # "dayPeriodLen":I
    .end local v7    # "hourChar":C
    .end local v8    # "hourLen":I
    .end local v11    # "extraLen":I
    .end local v15    # "dayPeriodChar":C
    :cond_a9
    goto :goto_ac

    .line 719
    :cond_aa
    move-object/from16 v10, p2

    .line 715
    .end local v5    # "patChr":C
    :goto_ac
    const/4 v5, 0x1

    add-int/2addr v4, v5

    goto/16 :goto_b

    :cond_b0
    move-object/from16 v10, p2

    .line 766
    .end local v4    # "patPos":I
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private greylist-max-o setAvailableFormat(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 1475
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1476
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1477
    return-void
.end method

.method private greylist-max-o setDateTimeFromCalendar(Landroid/icu/util/ULocale;)V
    .registers 5
    .param p1, "uLocale"    # Landroid/icu/util/ULocale;

    .line 312
    invoke-static {p1}, Landroid/icu/util/Calendar;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/util/Calendar;

    move-result-object v0

    .line 313
    .local v0, "cal":Landroid/icu/util/Calendar;
    const/4 v1, 0x0

    .local v1, "style":I
    :goto_5
    const/4 v2, 0x3

    if-gt v1, v2, :cond_12

    .line 314
    invoke-static {v0, p1, v1}, Landroid/icu/util/Calendar;->getDateAtTimePattern(Landroid/icu/util/Calendar;Landroid/icu/util/ULocale;I)Ljava/lang/String;

    move-result-object v2

    .line 315
    .local v2, "dateTimeFormat":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/icu/text/DateTimePatternGenerator;->setDateTimeFormat(ILjava/lang/String;)V

    .line 313
    .end local v2    # "dateTimeFormat":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 317
    .end local v1    # "style":I
    :cond_12
    return-void
.end method

.method private greylist-max-o setDecimalSymbols(Landroid/icu/util/ULocale;)V
    .registers 4
    .param p1, "uLocale"    # Landroid/icu/util/ULocale;

    .line 321
    new-instance v0, Landroid/icu/text/DecimalFormatSymbols;

    invoke-direct {v0, p1}, Landroid/icu/text/DecimalFormatSymbols;-><init>(Landroid/icu/util/ULocale;)V

    .line 322
    .local v0, "dfs":Landroid/icu/text/DecimalFormatSymbols;
    invoke-virtual {v0}, Landroid/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/icu/text/DateTimePatternGenerator;->setDecimal(Ljava/lang/String;)V

    .line 323
    return-void
.end method

.method private blacklist setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V
    .registers 6
    .param p1, "field"    # I
    .param p2, "width"    # Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;
    .param p3, "value"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1430
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1431
    const/16 v0, 0x10

    if-ge p1, v0, :cond_13

    if-ltz p1, :cond_13

    .line 1432
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {p2}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ordinal()I

    move-result v1

    aput-object p3, v0, v1

    .line 1434
    :cond_13
    return-void
.end method

.method private static greylist-max-o showMask(I)Ljava/lang/String;
    .registers 4
    .param p0, "mask"    # I

    .line 2358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2359
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    const/16 v2, 0x10

    if-ge v1, v2, :cond_2a

    .line 2360
    const/4 v2, 0x1

    shl-int/2addr v2, v1

    and-int/2addr v2, p0

    if-nez v2, :cond_10

    .line 2361
    goto :goto_27

    .line 2362
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_1b

    .line 2363
    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2364
    :cond_1b
    sget-object v2, Landroid/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2365
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2359
    :goto_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 2367
    .end local v1    # "i":I
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public whitelist test-api addPattern(Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "override"    # Z
    .param p3, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;

    .line 817
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/icu/text/DateTimePatternGenerator;->addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLandroid/icu/text/DateTimePatternGenerator$PatternInfo;)Landroid/icu/text/DateTimePatternGenerator;
    .registers 12
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "skeletonToUse"    # Ljava/lang/String;
    .param p3, "override"    # Z
    .param p4, "returnInfo"    # Landroid/icu/text/DateTimePatternGenerator$PatternInfo;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 837
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 839
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p2, :cond_13

    .line 840
    new-instance v2, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-direct {v2, v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher-IA;)V

    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v2, p1, v0, v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object v0

    .local v0, "matcher":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    goto :goto_1e

    .line 842
    .end local v0    # "matcher":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    :cond_13
    new-instance v2, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-direct {v2, v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher-IA;)V

    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v2, p2, v0, v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object v0

    .line 844
    .restart local v0    # "matcher":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    :goto_1e
    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getBasePattern()Ljava/lang/String;

    move-result-object v2

    .line 852
    .local v2, "basePattern":Ljava/lang/String;
    iget-object v3, p0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v3, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 853
    .local v3, "previousPatternWithSameBase":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    const/4 v4, 0x1

    if-eqz v3, :cond_3e

    iget-boolean v5, v3, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz v5, :cond_35

    if-eqz p2, :cond_3e

    if-nez p3, :cond_3e

    .line 854
    :cond_35
    iput v4, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    .line 855
    iget-object v5, v3, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v5, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    .line 856
    if-nez p3, :cond_3e

    .line 857
    return-object p0

    .line 864
    :cond_3e
    iget-object v5, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v5, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 865
    .local v5, "previousValue":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    if-eqz v5, :cond_58

    .line 866
    const/4 v6, 0x2

    iput v6, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    .line 867
    iget-object v6, v5, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v6, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    .line 868
    if-eqz p3, :cond_57

    if-eqz p2, :cond_58

    iget-boolean v6, v5, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz v6, :cond_58

    :cond_57
    return-object p0

    .line 870
    :cond_58
    iput v1, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    .line 871
    const-string v6, ""

    iput-object v6, p4, Landroid/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    .line 872
    new-instance v6, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    if-eqz p2, :cond_63

    move v1, v4

    :cond_63
    invoke-direct {v6, p1, v1}, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;-><init>(Ljava/lang/String;Z)V

    move-object v1, v6

    .line 876
    .local v1, "patWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    iget-object v4, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v4, v0, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 877
    iget-object v4, p0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v4, v2, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 878
    return-object p0
.end method

.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 4

    .line 1528
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateTimePatternGenerator;

    .line 1529
    .local v0, "result":Landroid/icu/text/DateTimePatternGenerator;
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TreeMap;

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    .line 1530
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TreeMap;

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    .line 1531
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->dateTimeFormats:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->dateTimeFormats:[Ljava/lang/String;

    .line 1532
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    .line 1533
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    invoke-virtual {v1}, [[Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Ljava/lang/String;

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    .line 1534
    new-instance v1, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher-IA;)V

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1535
    new-instance v1, Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-direct {v1}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;-><init>()V

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    .line 1536
    new-instance v1, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Landroid/icu/text/DateTimePatternGenerator$DistanceInfo-IA;)V

    iput-object v1, v0, Landroid/icu/text/DateTimePatternGenerator;->_distanceInfo:Landroid/icu/text/DateTimePatternGenerator$DistanceInfo;

    .line 1538
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/icu/text/DateTimePatternGenerator;->frozen:Z
    :try_end_51
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_51} :catch_52

    .line 1539
    return-object v0

    .line 1540
    .end local v0    # "result":Landroid/icu/text/DateTimePatternGenerator;
    :catch_52
    move-exception v0

    .line 1542
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v1, Landroid/icu/util/ICUCloneNotSupportedException;

    const-string v2, "Internal Error"

    invoke-direct {v1, v2, v0}, Landroid/icu/util/ICUCloneNotSupportedException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public whitelist test-api cloneAsThawed()Landroid/icu/text/DateTimePatternGenerator;
    .registers 3

    .line 1515
    invoke-virtual {p0}, Landroid/icu/text/DateTimePatternGenerator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateTimePatternGenerator;

    .line 1516
    .local v0, "result":Landroid/icu/text/DateTimePatternGenerator;
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/icu/text/DateTimePatternGenerator;->frozen:Z

    .line 1517
    return-object v0
.end method

.method public bridge synthetic whitelist test-api cloneAsThawed()Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0}, Landroid/icu/text/DateTimePatternGenerator;->cloneAsThawed()Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api freeze()Landroid/icu/text/DateTimePatternGenerator;
    .registers 2

    .line 1506
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/text/DateTimePatternGenerator;->frozen:Z

    .line 1507
    return-object p0
.end method

.method public bridge synthetic whitelist test-api freeze()Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0}, Landroid/icu/text/DateTimePatternGenerator;->freeze()Landroid/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getAppendItemFormat(I)Ljava/lang/String;
    .registers 3
    .param p1, "field"    # I

    .line 1375
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public whitelist test-api getAppendItemName(I)Ljava/lang/String;
    .registers 3
    .param p1, "field"    # I

    .line 1402
    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-virtual {p0, p1, v0}, Landroid/icu/text/DateTimePatternGenerator;->getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getBaseSkeleton(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;

    .line 941
    monitor-enter p0

    .line 942
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 943
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getBasePattern()Ljava/lang/String;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 944
    :catchall_11
    move-exception v0

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_11

    throw v0
.end method

.method public whitelist test-api getBaseSkeletons(Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 980
    .local p1, "result":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_8

    .line 981
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object p1, v0

    .line 983
    :cond_8
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 984
    return-object p1
.end method

.method public whitelist test-api getBestPattern(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "skeleton"    # Ljava/lang/String;

    .line 612
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getBestPattern(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "options"    # I

    .line 627
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist test-api getBestPattern(Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 5
    .param p1, "skeleton"    # Ljava/lang/String;
    .param p2, "options"    # I
    .param p3, "allowDuplicateFields"    # Z

    .line 646
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o getCanonicalSkeletonAllowingDuplicates(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 924
    monitor-enter p0

    .line 925
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 926
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toCanonicalString()Ljava/lang/String;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 927
    :catchall_11
    move-exception v0

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_11

    throw v0
.end method

.method public whitelist test-api getDateTimeFormat()Ljava/lang/String;
    .registers 2

    .line 1063
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/icu/text/DateTimePatternGenerator;->getDateTimeFormat(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getDateTimeFormat(I)Ljava/lang/String;
    .registers 5
    .param p1, "style"    # I

    .line 1104
    if-ltz p1, :cond_a

    const/4 v0, 0x3

    if-gt p1, v0, :cond_a

    .line 1107
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->dateTimeFormats:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0

    .line 1105
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal style here: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getDecimal()Ljava/lang/String;
    .registers 2

    .line 1130
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api getDefaultHourCycle()Landroid/icu/text/DateFormat$HourCycle;
    .registers 3

    .line 1409
    invoke-virtual {p0}, Landroid/icu/text/DateTimePatternGenerator;->getDefaultHourFormatChar()C

    move-result v0

    sparse-switch v0, :sswitch_data_1c

    .line 1414
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "should be unreachable"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 1412
    :sswitch_f
    sget-object v0, Landroid/icu/text/DateFormat$HourCycle;->HOUR_CYCLE_24:Landroid/icu/text/DateFormat$HourCycle;

    return-object v0

    .line 1410
    :sswitch_12
    sget-object v0, Landroid/icu/text/DateFormat$HourCycle;->HOUR_CYCLE_12:Landroid/icu/text/DateFormat$HourCycle;

    return-object v0

    .line 1413
    :sswitch_15
    sget-object v0, Landroid/icu/text/DateFormat$HourCycle;->HOUR_CYCLE_11:Landroid/icu/text/DateFormat$HourCycle;

    return-object v0

    .line 1411
    :sswitch_18
    sget-object v0, Landroid/icu/text/DateFormat$HourCycle;->HOUR_CYCLE_23:Landroid/icu/text/DateFormat$HourCycle;

    return-object v0

    nop

    :sswitch_data_1c
    .sparse-switch
        0x48 -> :sswitch_18
        0x4b -> :sswitch_15
        0x68 -> :sswitch_12
        0x6b -> :sswitch_f
    .end sparse-switch
.end method

.method public greylist-max-o getDefaultHourFormatChar()C
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 478
    iget-char v0, p0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    return v0
.end method

.method public whitelist test-api getFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;)Ljava/lang/String;
    .registers 5
    .param p1, "field"    # I
    .param p2, "width"    # Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    .line 1445
    const/16 v0, 0x10

    if-ge p1, v0, :cond_12

    if-gez p1, :cond_7

    goto :goto_12

    .line 1448
    :cond_7
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fieldDisplayNames:[[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {p2}, Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;->ordinal()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0

    .line 1446
    :cond_12
    :goto_12
    const-string v0, ""

    return-object v0
.end method

.method public greylist-max-o getFields(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "pattern"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2345
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p1}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    .line 2346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2347
    .local v0, "newPattern":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2348
    .local v2, "item":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_2f

    .line 2349
    iget-object v3, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_53

    .line 2351
    :cond_2f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/icu/text/DateTimePatternGenerator;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2353
    .end local v2    # "item":Ljava/lang/Object;
    :goto_53
    goto :goto_14

    .line 2354
    :cond_54
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public greylist-max-o getRedundants(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1148
    .local p1, "output":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    monitor-enter p0

    .line 1149
    if-nez p1, :cond_9

    .line 1150
    :try_start_3
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object p1, v0

    .line 1152
    :cond_9
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1153
    .local v1, "cur":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    iget-object v2, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 1154
    .local v2, "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    iget-object v3, v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    .line 1155
    .local v3, "pattern":Ljava/lang/String;
    sget-object v4, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 1156
    goto :goto_13

    .line 1158
    :cond_32
    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {p0, v4, v1, v5}, Landroid/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object v4

    .line 1159
    .local v4, "trial":Ljava/lang/String;
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_44

    .line 1160
    invoke-interface {p1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1162
    .end local v1    # "cur":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .end local v2    # "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    .end local v3    # "pattern":Ljava/lang/String;
    .end local v4    # "trial":Ljava/lang/String;
    :cond_44
    goto :goto_13

    .line 1184
    :cond_45
    monitor-exit p0

    return-object p1

    .line 1185
    :catchall_47
    move-exception v0

    monitor-exit p0
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_47

    throw v0
.end method

.method public whitelist test-api getSkeleton(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;

    .line 889
    monitor-enter p0

    .line 890
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 891
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 892
    :catchall_11
    move-exception v0

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_11

    throw v0
.end method

.method public greylist-max-o getSkeletonAllowingDuplicates(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 906
    monitor-enter p0

    .line 907
    :try_start_1
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 908
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {v0}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 909
    :catchall_11
    move-exception v0

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_11

    throw v0
.end method

.method public whitelist test-api getSkeletons(Ljava/util/Map;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 962
    .local p1, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez p1, :cond_8

    .line 963
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object p1, v0

    .line 965
    :cond_8
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 966
    .local v1, "item":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    iget-object v2, p0, Landroid/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 967
    .local v2, "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    iget-object v3, v2, Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    .line 968
    .local v3, "pattern":Ljava/lang/String;
    sget-object v4, Landroid/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 969
    goto :goto_12

    .line 971
    :cond_31
    invoke-virtual {v1}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 972
    .end local v1    # "item":Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;
    .end local v2    # "patternWithSkelFlag":Landroid/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;
    .end local v3    # "pattern":Ljava/lang/String;
    goto :goto_12

    .line 973
    :cond_39
    return-object p1
.end method

.method public whitelist test-api isFrozen()Z
    .registers 2

    .line 1498
    iget-boolean v0, p0, Landroid/icu/text/DateTimePatternGenerator;->frozen:Z

    return v0
.end method

.method public whitelist test-api replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "skeleton"    # Ljava/lang/String;

    .line 999
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/icu/text/DateTimePatternGenerator;->replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 8
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "skeleton"    # Ljava/lang/String;
    .param p3, "options"    # I

    .line 1017
    monitor-enter p0

    .line 1018
    :try_start_1
    new-instance v0, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;-><init>(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;)V

    .line 1019
    .local v0, "patternNoMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    iget-object v1, p0, Landroid/icu/text/DateTimePatternGenerator;->current:Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v2, p0, Landroid/icu/text/DateTimePatternGenerator;->fp:Landroid/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v3, 0x0

    invoke-virtual {v1, p2, v2, v3}, Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Landroid/icu/text/DateTimePatternGenerator$FormatParser;Z)Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object v1

    const-class v2, Landroid/icu/text/DateTimePatternGenerator$DTPGflags;

    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2, p3}, Landroid/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;Landroid/icu/text/DateTimePatternGenerator$DateTimeMatcher;Ljava/util/EnumSet;I)Ljava/lang/String;

    move-result-object v1

    monitor-exit p0

    return-object v1

    .line 1020
    .end local v0    # "patternNoMatcher":Landroid/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    :catchall_1c
    move-exception v0

    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_1c

    throw v0
.end method

.method public whitelist test-api setAppendItemFormat(ILjava/lang/String;)V
    .registers 4
    .param p1, "field"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 1363
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1364
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 1365
    return-void
.end method

.method public whitelist test-api setAppendItemName(ILjava/lang/String;)V
    .registers 4
    .param p1, "field"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 1389
    sget-object v0, Landroid/icu/text/DateTimePatternGenerator;->APPENDITEM_WIDTH:Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;

    invoke-direct {p0, p1, v0, p2}, Landroid/icu/text/DateTimePatternGenerator;->setFieldDisplayName(ILandroid/icu/text/DateTimePatternGenerator$DisplayWidth;Ljava/lang/String;)V

    .line 1390
    return-void
.end method

.method public whitelist setDateTimeFormat(ILjava/lang/String;)V
    .registers 6
    .param p1, "style"    # I
    .param p2, "dateTimeFormat"    # Ljava/lang/String;

    .line 1086
    if-ltz p1, :cond_d

    const/4 v0, 0x3

    if-gt p1, v0, :cond_d

    .line 1089
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1090
    iget-object v0, p0, Landroid/icu/text/DateTimePatternGenerator;->dateTimeFormats:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 1091
    return-void

    .line 1087
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal style here: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setDateTimeFormat(Ljava/lang/String;)V
    .registers 4
    .param p1, "dateTimeFormat"    # Ljava/lang/String;

    .line 1046
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1047
    const/4 v0, 0x0

    .local v0, "style":I
    :goto_4
    const/4 v1, 0x3

    if-gt v0, v1, :cond_d

    .line 1048
    invoke-virtual {p0, v0, p1}, Landroid/icu/text/DateTimePatternGenerator;->setDateTimeFormat(ILjava/lang/String;)V

    .line 1047
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1050
    .end local v0    # "style":I
    :cond_d
    return-void
.end method

.method public whitelist test-api setDecimal(Ljava/lang/String;)V
    .registers 2
    .param p1, "decimal"    # Ljava/lang/String;

    .line 1121
    invoke-direct {p0}, Landroid/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 1122
    iput-object p1, p0, Landroid/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    .line 1123
    return-void
.end method

.method public greylist-max-o setDefaultHourFormatChar(C)V
    .registers 2
    .param p1, "defaultHourFormatChar"    # C
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 488
    iput-char p1, p0, Landroid/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 489
    return-void
.end method

.method public greylist-max-o skeletonsAreSimilar(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 15
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "skeleton"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1991
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 1992
    return v1

    .line 1995
    :cond_8
    invoke-direct {p0, p1}, Landroid/icu/text/DateTimePatternGenerator;->getSet(Ljava/lang/String;)Ljava/util/TreeSet;

    move-result-object v0

    .line 1996
    .local v0, "parser1":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Ljava/lang/String;>;"
    invoke-direct {p0, p2}, Landroid/icu/text/DateTimePatternGenerator;->getSet(Ljava/lang/String;)Ljava/util/TreeSet;

    move-result-object v2

    .line 1997
    .local v2, "parser2":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Ljava/lang/String;>;"
    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v3

    invoke-virtual {v2}, Ljava/util/TreeSet;->size()I

    move-result v4

    const/4 v5, 0x0

    if-eq v3, v4, :cond_1c

    .line 1998
    return v5

    .line 2000
    :cond_1c
    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 2001
    .local v3, "it2":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2002
    .local v6, "item":Ljava/lang/String;
    invoke-static {v6, v5}, Landroid/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result v7

    .line 2003
    .local v7, "index1":I
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 2004
    .local v8, "item2":Ljava/lang/String;
    invoke-static {v8, v5}, Landroid/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result v9

    .line 2005
    .local v9, "index2":I
    sget-object v10, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v10, v10, v7

    aget v10, v10, v1

    sget-object v11, Landroid/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v11, v11, v9

    aget v11, v11, v1

    if-eq v10, v11, :cond_4d

    .line 2006
    return v5

    .line 2008
    .end local v6    # "item":Ljava/lang/String;
    .end local v7    # "index1":I
    .end local v8    # "item2":Ljava/lang/String;
    .end local v9    # "index2":I
    :cond_4d
    goto :goto_24

    .line 2009
    :cond_4e
    return v1
.end method
