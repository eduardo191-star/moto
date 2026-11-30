.class public Landroid/icu/text/SimpleDateFormat;
.super Landroid/icu/text/DateFormat;
.source "SimpleDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/text/SimpleDateFormat$PatternItem;,
        Landroid/icu/text/SimpleDateFormat$ContextValue;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o CALENDAR_FIELD_TO_LEVEL:[I

.field static final greylist-max-o DATE_PATTERN_TYPE:Landroid/icu/text/UnicodeSet;

.field private static final greylist-max-o DECIMAL_BUF_SIZE:I = 0xa

.field static greylist-max-o DelayedHebrewMonthCheck:Z = false

.field private static final greylist-max-o FALLBACKPATTERN:Ljava/lang/String; = "yy/MM/dd HH:mm"

.field private static final greylist-max-o HEBREW_CAL_CUR_MILLENIUM_END_YEAR:I = 0x1770

.field private static final greylist-max-o HEBREW_CAL_CUR_MILLENIUM_START_YEAR:I = 0x1388

.field private static final greylist-max-o ISOSpecialEra:I = -0x7d00

.field private static final blacklist MAX_DAYLIGHT_DETECTION_RANGE:J = 0xdc46c32800L

.field private static final greylist-max-o NUMERIC_FORMAT_CHARS:Ljava/lang/String; = "ADdFgHhKkmrSsuWwYy"

.field private static final greylist-max-o NUMERIC_FORMAT_CHARS2:Ljava/lang/String; = "ceLMQq"

.field private static greylist-max-o PARSED_PATTERN_CACHE:Landroid/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o PATTERN_CHAR_IS_SYNTAX:[Z

.field private static final greylist-max-o PATTERN_CHAR_TO_INDEX:[I

.field private static final greylist-max-o PATTERN_CHAR_TO_LEVEL:[I

.field private static final greylist-max-o PATTERN_INDEX_TO_CALENDAR_FIELD:[I

.field private static final greylist-max-o PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Landroid/icu/text/DateFormat$Field;

.field private static final greylist-max-o PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

.field private static final greylist-max-o SUPPRESS_NEGATIVE_PREFIX:Ljava/lang/String; = "\uab00"

.field private static greylist-max-o cachedDefaultLocale:Landroid/icu/util/ULocale; = null

.field private static greylist-max-o cachedDefaultPattern:Ljava/lang/String; = null

.field static final greylist-max-o currentSerialVersion:I = 0x2

.field private static final greylist-max-o millisPerHour:I = 0x36ee80

.field private static final whitelist serialVersionUID:J = 0x4243c9da93943590L


# instance fields
.field private transient greylist-max-o capitalizationBrkIter:Landroid/icu/text/BreakIterator;

.field private transient greylist-max-o decDigits:[C

.field private transient greylist-max-o decimalBuf:[C

.field private transient greylist-max-o defaultCenturyBase:J

.field private greylist-max-o defaultCenturyStart:Ljava/util/Date;

.field private transient greylist-max-o defaultCenturyStartYear:I

.field private greylist-max-o formatData:Landroid/icu/text/DateFormatSymbols;

.field private transient blacklist hasHanYearChar:Z

.field private transient greylist-max-o hasMinute:Z

.field private transient greylist-max-o hasSecond:Z

.field private transient greylist-max-o locale:Landroid/icu/util/ULocale;

.field private greylist-max-o numberFormatters:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/icu/text/NumberFormat;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o override:Ljava/lang/String;

.field private greylist-max-o overrideMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o pattern:Ljava/lang/String;

.field private transient greylist-max-o patternItems:[Ljava/lang/Object;

.field private greylist-max-o serialVersionOnStream:I

.field private volatile greylist-max-o tzFormat:Landroid/icu/text/TimeZoneFormat;

.field private transient greylist-max-o useFastFormat:Z

.field private transient greylist-max-o useLocalZeroPaddingNumberFormat:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$smisNumeric(CI)Z
    .registers 2

    invoke-static {p0, p1}, Landroid/icu/text/SimpleDateFormat;->isNumeric(CI)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 386
    nop

    .line 398
    const/4 v0, 0x0

    sput-boolean v0, Landroid/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    .line 408
    const/16 v1, 0x18

    new-array v2, v1, [I

    fill-array-data v2, :array_134

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->CALENDAR_FIELD_TO_LEVEL:[I

    .line 427
    const/16 v2, 0x80

    new-array v2, v2, [I

    fill-array-data v2, :array_168

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    .line 453
    const/16 v2, 0x80

    new-array v2, v2, [Z

    fill-array-data v2, :array_26c

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_IS_SYNTAX:[Z

    .line 867
    const/4 v2, 0x0

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    .line 868
    sput-object v2, Landroid/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;

    .line 1073
    const/16 v2, 0x80

    new-array v2, v2, [I

    fill-array-data v2, :array_2b0

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    .line 1097
    const/16 v2, 0x25

    new-array v2, v2, [I

    fill-array-data v2, :array_3b4

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    .line 1121
    const/16 v2, 0x26

    new-array v2, v2, [I

    fill-array-data v2, :array_402

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

    .line 1144
    const/16 v2, 0x26

    new-array v2, v2, [Landroid/icu/text/DateFormat$Field;

    sget-object v3, Landroid/icu/text/DateFormat$Field;->ERA:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->YEAR:Landroid/icu/text/DateFormat$Field;

    const/4 v3, 0x1

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->MONTH:Landroid/icu/text/DateFormat$Field;

    const/4 v3, 0x2

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->DAY_OF_MONTH:Landroid/icu/text/DateFormat$Field;

    const/4 v3, 0x3

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->HOUR_OF_DAY1:Landroid/icu/text/DateFormat$Field;

    const/4 v3, 0x4

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->HOUR_OF_DAY0:Landroid/icu/text/DateFormat$Field;

    const/4 v3, 0x5

    aput-object v0, v2, v3

    const/4 v0, 0x6

    sget-object v3, Landroid/icu/text/DateFormat$Field;->MINUTE:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    const/4 v0, 0x7

    sget-object v3, Landroid/icu/text/DateFormat$Field;->SECOND:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->MILLISECOND:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x8

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->DAY_OF_WEEK:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x9

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->DAY_OF_YEAR:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0xa

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->DAY_OF_WEEK_IN_MONTH:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0xb

    aput-object v0, v2, v3

    const/16 v0, 0xc

    sget-object v3, Landroid/icu/text/DateFormat$Field;->WEEK_OF_YEAR:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->WEEK_OF_MONTH:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0xd

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->AM_PM:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0xe

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->HOUR1:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0xf

    aput-object v0, v2, v3

    const/16 v0, 0x10

    sget-object v3, Landroid/icu/text/DateFormat$Field;->HOUR0:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    const/16 v0, 0x11

    sget-object v3, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->YEAR_WOY:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x12

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->DOW_LOCAL:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x13

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->EXTENDED_YEAR:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x14

    aput-object v0, v2, v3

    sget-object v0, Landroid/icu/text/DateFormat$Field;->JULIAN_DAY:Landroid/icu/text/DateFormat$Field;

    const/16 v3, 0x15

    aput-object v0, v2, v3

    const/16 v0, 0x16

    sget-object v3, Landroid/icu/text/DateFormat$Field;->MILLISECONDS_IN_DAY:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    const/16 v0, 0x17

    sget-object v3, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v3, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v0, v2, v1

    const/16 v0, 0x19

    sget-object v1, Landroid/icu/text/DateFormat$Field;->DAY_OF_WEEK:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x1a

    sget-object v1, Landroid/icu/text/DateFormat$Field;->MONTH:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x1b

    sget-object v1, Landroid/icu/text/DateFormat$Field;->QUARTER:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x1c

    sget-object v1, Landroid/icu/text/DateFormat$Field;->QUARTER:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x1d

    sget-object v1, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    sget-object v0, Landroid/icu/text/DateFormat$Field;->YEAR:Landroid/icu/text/DateFormat$Field;

    const/16 v1, 0x1e

    aput-object v0, v2, v1

    const/16 v0, 0x1f

    sget-object v1, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x20

    sget-object v1, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x21

    sget-object v1, Landroid/icu/text/DateFormat$Field;->TIME_ZONE:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x22

    sget-object v1, Landroid/icu/text/DateFormat$Field;->RELATED_YEAR:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x23

    sget-object v1, Landroid/icu/text/DateFormat$Field;->AM_PM_MIDNIGHT_NOON:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x24

    sget-object v1, Landroid/icu/text/DateFormat$Field;->FLEXIBLE_DAY_PERIOD:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    const/16 v0, 0x25

    sget-object v1, Landroid/icu/text/DateFormat$Field;->TIME_SEPARATOR:Landroid/icu/text/DateFormat$Field;

    aput-object v1, v2, v0

    sput-object v2, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Landroid/icu/text/DateFormat$Field;

    .line 1801
    new-instance v0, Landroid/icu/impl/SimpleCache;

    invoke-direct {v0}, Landroid/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Landroid/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    .line 2554
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[GyYuUQqMLlwWd]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Landroid/icu/text/SimpleDateFormat;->DATE_PATTERN_TYPE:Landroid/icu/text/UnicodeSet;

    return-void

    nop

    :array_134
    .array-data 4
        0x0
        0xa
        0x14
        0x14
        0x1e
        0x1e
        0x14
        0x1e
        0x1e
        0x28
        0x32
        0x32
        0x3c
        0x46
        0x50
        0x0
        0x0
        0xa
        0x1e
        0xa
        0x0
        0x28
        0x0
        0x0
    .end array-data

    :array_168
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x28
        -0x1
        -0x1
        0x14
        0x1e
        0x1e
        0x0
        0x32
        -0x1
        -0x1
        0x32
        0x14
        0x14
        -0x1
        0x0
        -0x1
        0x14
        -0x1
        0x50
        -0x1
        0xa
        0x0
        0x1e
        0x0
        0xa
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x28
        -0x1
        0x1e
        0x1e
        0x1e
        -0x1
        0x0
        0x32
        -0x1
        -0x1
        0x32
        -0x1
        0x3c
        -0x1
        -0x1
        -0x1
        0x14
        0xa
        0x46
        -0x1
        0xa
        0x0
        0x14
        0x0
        0xa
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_26c
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_2b0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x16
        0x24
        -0x1
        0xa
        0x9
        0xb
        0x0
        0x5
        -0x1
        -0x1
        0x10
        0x1a
        0x2
        -0x1
        0x1f
        -0x1
        0x1b
        -0x1
        0x8
        -0x1
        0x1e
        0x1d
        0xd
        0x20
        0x12
        0x17
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0xe
        0x23
        0x19
        0x3
        0x13
        -0x1
        0x15
        0xf
        -0x1
        -0x1
        0x4
        -0x1
        0x6
        -0x1
        -0x1
        -0x1
        0x1c
        0x22
        0x7
        -0x1
        0x14
        0x18
        0xc
        0x21
        0x1
        0x11
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_3b4
    .array-data 4
        0x0
        0x1
        0x2
        0x5
        0xb
        0xb
        0xc
        0xd
        0xe
        0x7
        0x6
        0x8
        0x3
        0x4
        0x9
        0xa
        0xa
        0xf
        0x11
        0x12
        0x13
        0x14
        0x15
        0xf
        0xf
        0x12
        0x2
        0x2
        0x2
        0xf
        0x1
        0xf
        0xf
        0xf
        0x13
        -0x1
        -0x2
    .end array-data

    :array_402
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
    .end array-data
.end method

.method public constructor whitelist test-api <init>()V
    .registers 9

    .line 646
    invoke-static {}, Landroid/icu/text/SimpleDateFormat;->getDefaultPattern()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 647
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 10
    .param p1, "pattern"    # Ljava/lang/String;

    .line 657
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 658
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;)V
    .registers 12
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "formatData"    # Landroid/icu/text/DateFormatSymbols;

    .line 704
    invoke-virtual {p2}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/icu/text/DateFormatSymbols;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 705
    return-void
.end method

.method private constructor greylist-max-o <init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V
    .registers 9
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "formatData"    # Landroid/icu/text/DateFormatSymbols;
    .param p3, "calendar"    # Landroid/icu/util/Calendar;
    .param p4, "numberFormat"    # Landroid/icu/text/NumberFormat;
    .param p5, "locale"    # Landroid/icu/util/ULocale;
    .param p6, "useFastFormat"    # Z
    .param p7, "override"    # Ljava/lang/String;

    .line 733
    invoke-direct {p0}, Landroid/icu/text/DateFormat;-><init>()V

    .line 516
    const/4 v0, 0x2

    iput v0, p0, Landroid/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    .line 593
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    .line 734
    iput-object p1, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    .line 735
    iput-object p2, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 736
    iput-object p3, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    .line 737
    iput-object p4, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    .line 738
    iput-object p5, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 739
    iput-boolean p6, p0, Landroid/icu/text/SimpleDateFormat;->useFastFormat:Z

    .line 740
    iput-object p7, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    .line 741
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->initialize()V

    .line 742
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/util/ULocale;ZLjava/lang/String;)V
    .registers 16
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "formatData"    # Landroid/icu/text/DateFormatSymbols;
    .param p3, "calendar"    # Landroid/icu/util/Calendar;
    .param p4, "locale"    # Landroid/icu/util/ULocale;
    .param p5, "useFastFormat"    # Z
    .param p6, "override"    # Ljava/lang/String;

    .line 726
    invoke-virtual {p2}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {p3}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/icu/util/Calendar;

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v6, p4

    move v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 727
    return-void
.end method

.method public constructor greylist-max-o <init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/ULocale;)V
    .registers 13
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "formatData"    # Landroid/icu/text/DateFormatSymbols;
    .param p3, "loc"    # Landroid/icu/util/ULocale;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 715
    invoke-virtual {p2}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/icu/text/DateFormatSymbols;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 716
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V
    .registers 11
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "loc"    # Landroid/icu/util/ULocale;

    .line 677
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 678
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/ULocale;)V
    .registers 12
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "override"    # Ljava/lang/String;
    .param p3, "loc"    # Landroid/icu/util/ULocale;

    .line 694
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p3

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 695
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/util/Locale;)V
    .registers 11
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "loc"    # Ljava/util/Locale;

    .line 667
    invoke-static {p2}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 668
    return-void
.end method

.method private greylist-max-o allowNumericFallback(I)Z
    .registers 3
    .param p1, "patternCharIndex"    # I

    .line 3525
    const/16 v0, 0x1a

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x13

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x19

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x1b

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x1c

    if-ne p1, v0, :cond_19

    goto :goto_1b

    .line 3533
    :cond_19
    const/4 v0, 0x0

    return v0

    .line 3531
    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    return v0
.end method

.method private static greylist-max-o countDigits(Ljava/lang/String;II)I
    .registers 7
    .param p0, "text"    # Ljava/lang/String;
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 3604
    const/4 v0, 0x0

    .line 3605
    .local v0, "numDigits":I
    move v1, p1

    .line 3606
    .local v1, "idx":I
    :goto_2
    if-ge v1, p2, :cond_16

    .line 3607
    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    .line 3608
    .local v2, "cp":I
    invoke-static {v2}, Landroid/icu/lang/UCharacter;->isDigit(I)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 3609
    add-int/lit8 v0, v0, 0x1

    .line 3611
    :cond_10
    invoke-static {v2}, Landroid/icu/lang/UCharacter;->charCount(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 3612
    .end local v2    # "cp":I
    goto :goto_2

    .line 3613
    :cond_16
    return v0
.end method

.method private greylist-max-o diffCalFieldValue(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;[Ljava/lang/Object;I)Z
    .registers 12
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "items"    # [Ljava/lang/Object;
    .param p4, "i"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 4168
    aget-object v0, p3, p4

    instance-of v0, v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 4169
    return v1

    .line 4171
    :cond_8
    aget-object v0, p3, p4

    check-cast v0, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 4172
    .local v0, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-char v2, v0, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    .line 4173
    .local v2, "ch":C
    invoke-static {v2}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v3

    .line 4174
    .local v3, "patternCharIndex":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_28

    .line 4180
    sget-object v4, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget v4, v4, v3

    .line 4181
    .local v4, "field":I
    if-ltz v4, :cond_27

    .line 4182
    invoke-virtual {p1, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result v5

    .line 4183
    .local v5, "value":I
    invoke-virtual {p2, v4}, Landroid/icu/util/Calendar;->get(I)I

    move-result v6

    .line 4184
    .local v6, "value_2":I
    if-eq v5, v6, :cond_27

    .line 4185
    const/4 v1, 0x1

    return v1

    .line 4188
    .end local v5    # "value":I
    .end local v6    # "value_2":I
    :cond_27
    return v1

    .line 4175
    .end local v4    # "field":I
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Illegal pattern character \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' in \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x22

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private greylist-max-o fastZeroPaddingNumber(Ljava/lang/StringBuffer;III)V
    .registers 11
    .param p1, "buf"    # Ljava/lang/StringBuffer;
    .param p2, "value"    # I
    .param p3, "minDigits"    # I
    .param p4, "maxDigits"    # I

    .line 1979
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    array-length v0, v0

    if-ge v0, p4, :cond_9

    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    array-length v0, v0

    goto :goto_a

    :cond_9
    move v0, p4

    .line 1980
    .local v0, "limit":I
    :goto_a
    add-int/lit8 v1, v0, -0x1

    .line 1982
    .local v1, "index":I
    :goto_c
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    iget-object v3, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    rem-int/lit8 v4, p2, 0xa

    aget-char v3, v3, v4

    aput-char v3, v2, v1

    .line 1983
    div-int/lit8 p2, p2, 0xa

    .line 1984
    if-eqz v1, :cond_20

    if-nez p2, :cond_1d

    .line 1985
    goto :goto_20

    .line 1987
    :cond_1d
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 1989
    :cond_20
    :goto_20
    sub-int v2, v0, v1

    sub-int v2, p3, v2

    .line 1990
    .local v2, "padding":I
    :goto_24
    const/4 v3, 0x0

    if-lez v2, :cond_36

    if-lez v1, :cond_36

    .line 1991
    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    add-int/lit8 v1, v1, -0x1

    iget-object v5, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    aget-char v3, v5, v3

    aput-char v3, v4, v1

    .line 1992
    add-int/lit8 v2, v2, -0x1

    goto :goto_24

    .line 1994
    :cond_36
    :goto_36
    if-lez v2, :cond_42

    .line 1997
    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    aget-char v4, v4, v3

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1998
    add-int/lit8 v2, v2, -0x1

    goto :goto_36

    .line 2000
    :cond_42
    iget-object v3, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    sub-int v4, v0, v1

    invoke-virtual {p1, v3, v1, v4}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    .line 2001
    return-void
.end method

.method private greylist-max-o format(Landroid/icu/util/Calendar;Landroid/icu/text/DisplayContext;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 23
    .param p1, "cal"    # Landroid/icu/util/Calendar;
    .param p2, "capitalizationContext"    # Landroid/icu/text/DisplayContext;
    .param p3, "toAppendTo"    # Ljava/lang/StringBuffer;
    .param p4, "pos"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/text/DisplayContext;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 1029
    .local p5, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    move-object/from16 v10, p0

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1030
    invoke-virtual {v12, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 1036
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v14

    .line 1037
    .local v14, "items":[Ljava/lang/Object;
    const/4 v0, 0x0

    move v15, v0

    .local v15, "i":I
    :goto_15
    array-length v0, v14

    if-ge v15, v0, :cond_a1

    .line 1038
    aget-object v0, v14, v15

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_29

    .line 1039
    aget-object v0, v14, v15

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v16, v14

    goto/16 :goto_99

    .line 1041
    :cond_29
    aget-object v0, v14, v15

    move-object v9, v0

    check-cast v9, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 1042
    .local v9, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    const/4 v0, 0x0

    .line 1043
    .local v0, "start":I
    if-eqz v13, :cond_37

    .line 1045
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    move v8, v0

    goto :goto_38

    .line 1043
    :cond_37
    move v8, v0

    .line 1047
    .end local v0    # "start":I
    .local v8, "start":I
    :goto_38
    iget-boolean v0, v10, Landroid/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v0, :cond_5d

    .line 1048
    iget-char v2, v9, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v9, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    iget-char v7, v9, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v5, v15

    move-object/from16 v6, p2

    move/from16 v16, v7

    move-object/from16 v7, p4

    move v12, v8

    .end local v8    # "start":I
    .local v12, "start":I
    move/from16 v8, v16

    move-object/from16 v16, v14

    move-object v14, v9

    .end local v9    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v14, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v16, "items":[Ljava/lang/Object;
    move-object/from16 v9, p1

    invoke-virtual/range {v0 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    goto :goto_7b

    .line 1051
    .end local v12    # "start":I
    .end local v16    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    .restart local v9    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v14, "items":[Ljava/lang/Object;
    :cond_5d
    move v12, v8

    move-object/from16 v16, v14

    move-object v14, v9

    .end local v8    # "start":I
    .end local v9    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v12    # "start":I
    .local v14, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v16    # "items":[Ljava/lang/Object;
    iget-char v1, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v2, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    iget-char v7, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v0, p0

    move v4, v15

    move-object/from16 v5, p2

    move-object/from16 v6, p4

    move-object/from16 v8, p1

    invoke-virtual/range {v0 .. v8}, Landroid/icu/text/SimpleDateFormat;->subFormat(CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1054
    :goto_7b
    if-eqz v13, :cond_99

    .line 1056
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    .line 1057
    .local v0, "end":I
    sub-int v1, v0, v12

    if-lez v1, :cond_99

    .line 1059
    iget-char v1, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    invoke-virtual {v10, v1}, Landroid/icu/text/SimpleDateFormat;->patternCharToDateFormatField(C)Landroid/icu/text/DateFormat$Field;

    move-result-object v1

    .line 1060
    .local v1, "attr":Landroid/icu/text/DateFormat$Field;
    new-instance v2, Ljava/text/FieldPosition;

    invoke-direct {v2, v1}, Ljava/text/FieldPosition;-><init>(Ljava/text/Format$Field;)V

    .line 1061
    .local v2, "fp":Ljava/text/FieldPosition;
    invoke-virtual {v2, v12}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1062
    invoke-virtual {v2, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 1063
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1037
    .end local v0    # "end":I
    .end local v1    # "attr":Landroid/icu/text/DateFormat$Field;
    .end local v2    # "fp":Ljava/text/FieldPosition;
    .end local v12    # "start":I
    .end local v14    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    :cond_99
    :goto_99
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v12, p4

    move-object/from16 v14, v16

    goto/16 :goto_15

    .line 1068
    .end local v15    # "i":I
    .end local v16    # "items":[Ljava/lang/Object;
    .local v14, "items":[Ljava/lang/Object;
    :cond_a1
    return-object v11
.end method

.method private greylist-max-o getDefaultCenturyStart()Ljava/util/Date;
    .registers 3

    .line 932
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_9

    .line 934
    iget-wide v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Landroid/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    .line 936
    :cond_9
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    return-object v0
.end method

.method private greylist-max-o getDefaultCenturyStartYear()I
    .registers 3

    .line 941
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_9

    .line 943
    iget-wide v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Landroid/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    .line 945
    :cond_9
    iget v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    return v0
.end method

.method private static declared-synchronized greylist-max-o getDefaultPattern()Ljava/lang/String;
    .registers 11

    const-class v0, Landroid/icu/text/SimpleDateFormat;

    monitor-enter v0

    .line 876
    :try_start_3
    sget-object v1, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v1}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v1

    .line 877
    .local v1, "defaultLocale":Landroid/icu/util/ULocale;
    sget-object v2, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    invoke-virtual {v1, v2}, Landroid/icu/util/ULocale;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_82

    .line 878
    sput-object v1, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    .line 879
    sget-object v2, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/util/Calendar;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/util/Calendar;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_86

    .line 883
    .local v2, "cal":Landroid/icu/util/Calendar;
    :try_start_19
    const-string v3, "android/icu/impl/data/icudt75b"

    sget-object v4, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    invoke-static {v3, v4}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/ICUResourceBundle;

    .line 885
    .local v3, "rb":Landroid/icu/impl/ICUResourceBundle;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "calendar/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/DateTimePatterns"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 886
    .local v4, "resourcePath":Ljava/lang/String;
    invoke-virtual {v3, v4}, Landroid/icu/impl/ICUResourceBundle;->findWithFallback(Ljava/lang/String;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v5

    .line 888
    .local v5, "patternsRb":Landroid/icu/impl/ICUResourceBundle;
    if-nez v5, :cond_4d

    .line 889
    const-string v6, "calendar/gregorian/DateTimePatterns"

    invoke-virtual {v3, v6}, Landroid/icu/impl/ICUResourceBundle;->findWithFallback(Ljava/lang/String;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v6

    move-object v5, v6

    .line 891
    :cond_4d
    if-eqz v5, :cond_78

    invoke-virtual {v5}, Landroid/icu/impl/ICUResourceBundle;->getSize()I

    move-result v6

    const/16 v7, 0x9

    if-ge v6, v7, :cond_58

    goto :goto_78

    .line 894
    :cond_58
    sget-object v6, Landroid/icu/text/SimpleDateFormat;->cachedDefaultLocale:Landroid/icu/util/ULocale;

    const/4 v7, 0x3

    invoke-static {v2, v6, v7}, Landroid/icu/util/Calendar;->getDateAtTimePattern(Landroid/icu/util/Calendar;Landroid/icu/util/ULocale;I)Ljava/lang/String;

    move-result-object v6

    .line 896
    .local v6, "basePattern":Ljava/lang/String;
    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/CharSequence;

    .line 898
    invoke-virtual {v5, v7}, Landroid/icu/impl/ICUResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    aput-object v7, v9, v10

    const/4 v7, 0x7

    invoke-virtual {v5, v7}, Landroid/icu/impl/ICUResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x1

    aput-object v7, v9, v10

    .line 896
    invoke-static {v6, v8, v8, v9}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    sput-object v7, Landroid/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;

    goto :goto_7c

    .line 892
    .end local v6    # "basePattern":Ljava/lang/String;
    :cond_78
    :goto_78
    const-string v6, "yy/MM/dd HH:mm"

    sput-object v6, Landroid/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;
    :try_end_7c
    .catch Ljava/util/MissingResourceException; {:try_start_19 .. :try_end_7c} :catch_7d
    .catchall {:try_start_19 .. :try_end_7c} :catchall_86

    .line 902
    .end local v3    # "rb":Landroid/icu/impl/ICUResourceBundle;
    .end local v4    # "resourcePath":Ljava/lang/String;
    .end local v5    # "patternsRb":Landroid/icu/impl/ICUResourceBundle;
    :goto_7c
    goto :goto_82

    .line 900
    :catch_7d
    move-exception v3

    .line 901
    .local v3, "e":Ljava/util/MissingResourceException;
    :try_start_7e
    const-string v4, "yy/MM/dd HH:mm"

    sput-object v4, Landroid/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;

    .line 904
    .end local v2    # "cal":Landroid/icu/util/Calendar;
    .end local v3    # "e":Ljava/util/MissingResourceException;
    :cond_82
    :goto_82
    sget-object v2, Landroid/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;
    :try_end_84
    .catchall {:try_start_7e .. :try_end_84} :catchall_86

    monitor-exit v0

    return-object v2

    .line 875
    .end local v1    # "defaultLocale":Landroid/icu/util/ULocale;
    :catchall_86
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static greylist-max-o getIndexFromChar(C)I
    .registers 3
    .param p0, "ch"    # C

    .line 1093
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    array-length v0, v0

    if-ge p0, v0, :cond_c

    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    and-int/lit16 v1, p0, 0xff

    aget v0, v0, v1

    goto :goto_d

    :cond_c
    const/4 v0, -0x1

    :goto_d
    return v0
.end method

.method public static greylist-max-o getInstance(Landroid/icu/util/Calendar$FormatConfiguration;)Landroid/icu/text/SimpleDateFormat;
    .registers 11
    .param p0, "formatConfig"    # Landroid/icu/util/Calendar$FormatConfiguration;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 755
    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getOverrideString()Ljava/lang/String;

    move-result-object v0

    .line 756
    .local v0, "ostr":Ljava/lang/String;
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    move v8, v1

    .line 758
    .local v8, "useFast":Z
    new-instance v1, Landroid/icu/text/SimpleDateFormat;

    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getPatternString()Ljava/lang/String;

    move-result-object v3

    .line 759
    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getDateFormatSymbols()Landroid/icu/text/DateFormatSymbols;

    move-result-object v4

    .line 760
    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getCalendar()Landroid/icu/util/Calendar;

    move-result-object v5

    .line 762
    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getLocale()Landroid/icu/util/ULocale;

    move-result-object v7

    .line 764
    invoke-virtual {p0}, Landroid/icu/util/Calendar$FormatConfiguration;->getOverrideString()Ljava/lang/String;

    move-result-object v9

    const/4 v6, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;Landroid/icu/text/NumberFormat;Landroid/icu/util/ULocale;ZLjava/lang/String;)V

    .line 758
    return-object v1
.end method

.method private static greylist-max-o getLevelFromChar(C)I
    .registers 3
    .param p0, "ch"    # C

    .line 450
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    array-length v0, v0

    if-ge p0, v0, :cond_c

    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    and-int/lit16 v1, p0, 0xff

    aget v0, v0, v1

    goto :goto_d

    :cond_c
    const/4 v0, -0x1

    :goto_d
    return v0
.end method

.method private greylist-max-o getPatternItems()[Ljava/lang/Object;
    .registers 11

    .line 1810
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    if-eqz v0, :cond_7

    .line 1811
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    return-object v0

    .line 1814
    :cond_7
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    .line 1815
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    if-eqz v0, :cond_1a

    .line 1816
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    return-object v0

    .line 1819
    :cond_1a
    const/4 v0, 0x0

    .line 1820
    .local v0, "isPrevQuote":Z
    const/4 v1, 0x0

    .line 1821
    .local v1, "inQuote":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1822
    .local v2, "text":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .line 1823
    .local v3, "itemType":C
    const/4 v4, 0x1

    .line 1825
    .local v4, "itemLength":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1827
    .local v5, "items":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_29
    iget-object v7, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x0

    if-ge v6, v7, :cond_95

    .line 1828
    iget-object v7, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 1829
    .local v7, "ch":C
    const/16 v9, 0x27

    if-ne v7, v9, :cond_54

    .line 1830
    if-eqz v0, :cond_43

    .line 1831
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1832
    const/4 v0, 0x0

    goto :goto_4f

    .line 1834
    :cond_43
    const/4 v0, 0x1

    .line 1835
    if-eqz v3, :cond_4f

    .line 1836
    new-instance v9, Landroid/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v9, v3, v4}, Landroid/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1837
    const/4 v3, 0x0

    .line 1840
    :cond_4f
    :goto_4f
    if-nez v1, :cond_52

    const/4 v8, 0x1

    :cond_52
    move v1, v8

    goto :goto_92

    .line 1842
    :cond_54
    const/4 v0, 0x0

    .line 1843
    if-eqz v1, :cond_5b

    .line 1844
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_92

    .line 1846
    :cond_5b
    invoke-static {v7}, Landroid/icu/text/SimpleDateFormat;->isSyntaxChar(C)Z

    move-result v9

    if-eqz v9, :cond_84

    .line 1848
    if-ne v7, v3, :cond_66

    .line 1849
    add-int/lit8 v4, v4, 0x1

    goto :goto_92

    .line 1851
    :cond_66
    if-nez v3, :cond_79

    .line 1852
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_81

    .line 1853
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1854
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_81

    .line 1857
    :cond_79
    new-instance v8, Landroid/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v8, v3, v4}, Landroid/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1859
    :cond_81
    :goto_81
    move v3, v7

    .line 1860
    const/4 v4, 0x1

    goto :goto_92

    .line 1864
    :cond_84
    if-eqz v3, :cond_8f

    .line 1865
    new-instance v8, Landroid/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v8, v3, v4}, Landroid/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1866
    const/4 v3, 0x0

    .line 1868
    :cond_8f
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1827
    .end local v7    # "ch":C
    :goto_92
    add-int/lit8 v6, v6, 0x1

    goto :goto_29

    .line 1874
    .end local v6    # "i":I
    :cond_95
    if-nez v3, :cond_a8

    .line 1875
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_b0

    .line 1876
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1877
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_b0

    .line 1880
    :cond_a8
    new-instance v6, Landroid/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v6, v3, v4}, Landroid/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1883
    :cond_b0
    :goto_b0
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/Object;

    invoke-interface {v5, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    .line 1885
    sget-object v6, Landroid/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Landroid/icu/impl/ICUCache;

    iget-object v7, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    iget-object v8, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    invoke-interface {v6, v7, v8}, Landroid/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1887
    iget-object v6, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    return-object v6
.end method

.method private greylist-max-o initLocalZeroPaddingNumberFormat()V
    .registers 9

    .line 1937
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    instance-of v0, v0, Landroid/icu/text/DecimalFormat;

    const/4 v1, 0x0

    const/16 v2, 0xa

    const/4 v3, 0x1

    if-eqz v0, :cond_38

    .line 1938
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    check-cast v0, Landroid/icu/text/DecimalFormat;

    invoke-virtual {v0}, Landroid/icu/text/DecimalFormat;->getDecimalFormatSymbols()Landroid/icu/text/DecimalFormatSymbols;

    move-result-object v0

    .line 1939
    .local v0, "tmpDecfs":Landroid/icu/text/DecimalFormatSymbols;
    invoke-virtual {v0}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v4

    .line 1940
    .local v4, "tmpDigits":[Ljava/lang/String;
    iput-boolean v3, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 1941
    new-array v5, v2, [C

    iput-object v5, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    .line 1942
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1d
    if-ge v5, v2, :cond_37

    .line 1943
    aget-object v6, v4, v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v3, :cond_2a

    .line 1944
    iput-boolean v1, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 1945
    goto :goto_37

    .line 1947
    :cond_2a
    iget-object v6, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    aget-object v7, v4, v5

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    aput-char v7, v6, v5

    .line 1942
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 1949
    .end local v0    # "tmpDecfs":Landroid/icu/text/DecimalFormatSymbols;
    .end local v4    # "tmpDigits":[Ljava/lang/String;
    .end local v5    # "i":I
    :cond_37
    :goto_37
    goto :goto_4d

    :cond_38
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    instance-of v0, v0, Landroid/icu/impl/DateNumberFormat;

    if-eqz v0, :cond_4b

    .line 1950
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    check-cast v0, Landroid/icu/impl/DateNumberFormat;

    invoke-virtual {v0}, Landroid/icu/impl/DateNumberFormat;->getDigits()[C

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->decDigits:[C

    .line 1951
    iput-boolean v3, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    goto :goto_4d

    .line 1953
    :cond_4b
    iput-boolean v1, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 1956
    :goto_4d
    iget-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    if-eqz v0, :cond_55

    .line 1957
    new-array v0, v2, [C

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    .line 1959
    :cond_55
    return-void
.end method

.method private greylist-max-o initNumberFormatters(Landroid/icu/util/ULocale;)V
    .registers 3
    .param p1, "loc"    # Landroid/icu/util/ULocale;

    .line 4284
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 4285
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 4286
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Landroid/icu/text/SimpleDateFormat;->processOverrideString(Landroid/icu/util/ULocale;Ljava/lang/String;)V

    .line 4288
    return-void
.end method

.method private greylist-max-o initialize()V
    .registers 6

    .line 771
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    if-nez v0, :cond_c

    .line 772
    sget-object v0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 774
    :cond_c
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    if-nez v0, :cond_19

    .line 775
    new-instance v0, Landroid/icu/text/DateFormatSymbols;

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-direct {v0, v1}, Landroid/icu/text/DateFormatSymbols;-><init>(Landroid/icu/util/ULocale;)V

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 777
    :cond_19
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    if-nez v0, :cond_25

    .line 778
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v0}, Landroid/icu/util/Calendar;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    .line 780
    :cond_25
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    if-nez v0, :cond_58

    .line 781
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v0}, Landroid/icu/text/NumberingSystem;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberingSystem;

    move-result-object v0

    .line 782
    .local v0, "ns":Landroid/icu/text/NumberingSystem;
    invoke-virtual {v0}, Landroid/icu/text/NumberingSystem;->getDescription()Ljava/lang/String;

    move-result-object v1

    .line 784
    .local v1, "digitString":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/icu/text/NumberingSystem;->isAlgorithmic()Z

    move-result v2

    if-nez v2, :cond_50

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_42

    goto :goto_50

    .line 787
    :cond_42
    invoke-virtual {v0}, Landroid/icu/text/NumberingSystem;->getName()Ljava/lang/String;

    move-result-object v2

    .line 789
    .local v2, "nsName":Ljava/lang/String;
    new-instance v3, Landroid/icu/impl/DateNumberFormat;

    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-direct {v3, v4, v1, v2}, Landroid/icu/impl/DateNumberFormat;-><init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v3, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    goto :goto_58

    .line 785
    .end local v2    # "nsName":Ljava/lang/String;
    :cond_50
    :goto_50
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/NumberFormat;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v2

    iput-object v2, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    .line 792
    .end local v0    # "ns":Landroid/icu/text/NumberingSystem;
    .end local v1    # "digitString":Ljava/lang/String;
    :cond_58
    :goto_58
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    instance-of v0, v0, Landroid/icu/text/DecimalFormat;

    if-eqz v0, :cond_63

    .line 793
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    invoke-static {v0}, Landroid/icu/text/SimpleDateFormat;->fixNumberFormatForDates(Landroid/icu/text/NumberFormat;)V

    .line 798
    :cond_63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    .line 800
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    sget-object v1, Landroid/icu/util/ULocale;->VALID_LOCALE:Landroid/icu/util/ULocale$Type;

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->getLocale(Landroid/icu/util/ULocale$Type;)Landroid/icu/util/ULocale;

    move-result-object v0

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    sget-object v2, Landroid/icu/util/ULocale;->ACTUAL_LOCALE:Landroid/icu/util/ULocale$Type;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->getLocale(Landroid/icu/util/ULocale$Type;)Landroid/icu/util/ULocale;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/SimpleDateFormat;->setLocale(Landroid/icu/util/ULocale;Landroid/icu/util/ULocale;)V

    .line 801
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    .line 803
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->parsePattern()V

    .line 808
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-nez v0, :cond_b2

    iget-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->hasHanYearChar:Z

    if-eqz v0, :cond_b2

    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    if-eqz v0, :cond_b2

    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    .line 809
    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "japanese"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    if-eqz v0, :cond_b2

    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 810
    invoke-virtual {v0}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 811
    const-string v0, "y=jpanyear"

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    .line 814
    :cond_b2
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-eqz v0, :cond_bb

    .line 815
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-direct {p0, v0}, Landroid/icu/text/SimpleDateFormat;->initNumberFormatters(Landroid/icu/util/ULocale;)V

    .line 817
    :cond_bb
    return-void
.end method

.method private greylist-max-o initializeDefaultCenturyStart(J)V
    .registers 6
    .param p1, "baseTime"    # J

    .line 920
    iput-wide p1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    .line 923
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v0}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/util/Calendar;

    .line 924
    .local v0, "tmpCal":Landroid/icu/util/Calendar;
    invoke-virtual {v0, p1, p2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 925
    const/16 v1, -0x50

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/icu/util/Calendar;->add(II)V

    .line 926
    invoke-virtual {v0}, Landroid/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    .line 927
    invoke-virtual {v0, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    iput v1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    .line 928
    return-void
.end method

.method private declared-synchronized greylist-max-o initializeTimeZoneFormat(Z)V
    .registers 9
    .param p1, "bForceUpdate"    # Z

    monitor-enter p0

    .line 826
    if-nez p1, :cond_7

    :try_start_3
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    if-nez v0, :cond_73

    .line 827
    .end local p0    # "this":Landroid/icu/text/SimpleDateFormat;
    :cond_7
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v0}, Landroid/icu/text/TimeZoneFormat;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    .line 829
    const/4 v0, 0x0

    .line 830
    .local v0, "digits":Ljava/lang/String;
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    instance-of v1, v1, Landroid/icu/text/DecimalFormat;

    if-eqz v1, :cond_3a

    .line 831
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    check-cast v1, Landroid/icu/text/DecimalFormat;

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormat;->getDecimalFormatSymbols()Landroid/icu/text/DecimalFormatSymbols;

    move-result-object v1

    .line 832
    .local v1, "decsym":Landroid/icu/text/DecimalFormatSymbols;
    invoke-virtual {v1}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v2

    .line 835
    .local v2, "strDigits":[Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 836
    .local v3, "digitsBuf":Ljava/lang/StringBuilder;
    array-length v4, v2

    const/4 v5, 0x0

    :goto_29
    if-ge v5, v4, :cond_34

    aget-object v6, v2, v5

    .line 837
    .local v6, "digit":Ljava/lang/String;
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 836
    nop

    .end local v6    # "digit":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_29

    .line 839
    :cond_34
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    .end local v1    # "decsym":Landroid/icu/text/DecimalFormatSymbols;
    .end local v2    # "strDigits":[Ljava/lang/String;
    .end local v3    # "digitsBuf":Ljava/lang/StringBuilder;
    goto :goto_4f

    .line 840
    :cond_3a
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    instance-of v1, v1, Landroid/icu/impl/DateNumberFormat;

    if-eqz v1, :cond_4f

    .line 841
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    check-cast v2, Landroid/icu/impl/DateNumberFormat;

    invoke-virtual {v2}, Landroid/icu/impl/DateNumberFormat;->getDigits()[C

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([C)V

    move-object v0, v1

    goto :goto_50

    .line 840
    :cond_4f
    :goto_4f
    nop

    .line 844
    :goto_50
    if-eqz v0, :cond_73

    .line 845
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    invoke-virtual {v1}, Landroid/icu/text/TimeZoneFormat;->getGMTOffsetDigits()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_73

    .line 846
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    invoke-virtual {v1}, Landroid/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 847
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    invoke-virtual {v1}, Landroid/icu/text/TimeZoneFormat;->cloneAsThawed()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    .line 849
    :cond_6e
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    invoke-virtual {v1, v0}, Landroid/icu/text/TimeZoneFormat;->setGMTOffsetDigits(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat;
    :try_end_73
    .catchall {:try_start_3 .. :try_end_73} :catchall_75

    .line 853
    .end local v0    # "digits":Ljava/lang/String;
    :cond_73
    monitor-exit p0

    return-void

    .line 825
    .end local p1    # "bForceUpdate":Z
    :catchall_75
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static greylist-max-o isFieldUnitIgnored(Ljava/lang/String;I)Z
    .registers 13
    .param p0, "pattern"    # Ljava/lang/String;
    .param p1, "field"    # I

    .line 3946
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->CALENDAR_FIELD_TO_LEVEL:[I

    aget v0, v0, p1

    .line 3949
    .local v0, "fieldLevel":I
    const/4 v1, 0x0

    .line 3950
    .local v1, "inQuote":Z
    const/4 v2, 0x0

    .line 3951
    .local v2, "prevCh":C
    const/4 v3, 0x0

    .line 3953
    .local v3, "count":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ge v4, v5, :cond_49

    .line 3954
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 3955
    .local v5, "ch":C
    if-eq v5, v2, :cond_20

    if-lez v3, :cond_20

    .line 3956
    invoke-static {v2}, Landroid/icu/text/SimpleDateFormat;->getLevelFromChar(C)I

    move-result v8

    .line 3957
    .local v8, "level":I
    if-gt v0, v8, :cond_1f

    .line 3958
    return v6

    .line 3960
    :cond_1f
    const/4 v3, 0x0

    .line 3962
    .end local v8    # "level":I
    :cond_20
    const/16 v8, 0x27

    if-ne v5, v8, :cond_3c

    .line 3963
    add-int/lit8 v9, v4, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_37

    add-int/lit8 v9, v4, 0x1

    invoke-virtual {p0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_37

    .line 3964
    add-int/lit8 v4, v4, 0x1

    goto :goto_47

    .line 3966
    :cond_37
    if-nez v1, :cond_3a

    move v6, v7

    :cond_3a
    move v1, v6

    goto :goto_47

    .line 3968
    :cond_3c
    if-nez v1, :cond_47

    invoke-static {v5}, Landroid/icu/text/SimpleDateFormat;->isSyntaxChar(C)Z

    move-result v6

    if-eqz v6, :cond_47

    .line 3969
    move v2, v5

    .line 3970
    add-int/lit8 v3, v3, 0x1

    .line 3953
    :cond_47
    :goto_47
    add-int/2addr v4, v7

    goto :goto_8

    .line 3973
    .end local v4    # "i":I
    .end local v5    # "ch":C
    :cond_49
    if-lez v3, :cond_52

    .line 3975
    invoke-static {v2}, Landroid/icu/text/SimpleDateFormat;->getLevelFromChar(C)I

    move-result v4

    .line 3976
    .local v4, "level":I
    if-gt v0, v4, :cond_52

    .line 3977
    return v6

    .line 3980
    .end local v4    # "level":I
    :cond_52
    return v7
.end method

.method private static final greylist-max-o isNumeric(CI)Z
    .registers 3
    .param p0, "formatChar"    # C
    .param p1, "count"    # I

    .line 2029
    const-string v0, "ADdFgHhKkmrSsuWwYy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_16

    const/4 v0, 0x2

    if-gt p1, v0, :cond_14

    .line 2030
    const-string v0, "ceLMQq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v0, 0x1

    .line 2029
    :goto_17
    return v0
.end method

.method private static greylist-max-o isSyntaxChar(C)Z
    .registers 3
    .param p0, "ch"    # C

    .line 493
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_IS_SYNTAX:[Z

    array-length v0, v0

    if-ge p0, v0, :cond_c

    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_CHAR_IS_SYNTAX:[Z

    and-int/lit16 v1, p0, 0xff

    aget-boolean v0, v0, v1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private greylist-max-o lowerLevel([Ljava/lang/Object;II)Z
    .registers 10
    .param p1, "items"    # [Ljava/lang/Object;
    .param p2, "i"    # I
    .param p3, "level"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 4208
    aget-object v0, p1, p2

    instance-of v0, v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 4209
    return v1

    .line 4211
    :cond_8
    aget-object v0, p1, p2

    check-cast v0, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 4212
    .local v0, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-char v2, v0, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    .line 4213
    .local v2, "ch":C
    invoke-static {v2}, Landroid/icu/text/SimpleDateFormat;->getLevelFromChar(C)I

    move-result v3

    .line 4214
    .local v3, "patternCharIndex":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_1a

    .line 4220
    if-lt v3, p3, :cond_19

    .line 4221
    const/4 v1, 0x1

    return v1

    .line 4223
    :cond_19
    return v1

    .line 4215
    :cond_1a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Illegal pattern character \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' in \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x22

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private blacklist matchAlphaMonthStrings(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;Landroid/icu/util/Calendar;)I
    .registers 12
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "wideData"    # [Ljava/lang/String;
    .param p4, "shortData"    # [Ljava/lang/String;
    .param p5, "cal"    # Landroid/icu/util/Calendar;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2581
    const/4 v0, 0x0

    .local v0, "bestMatchLength":I
    const/4 v1, -0x1

    .line 2583
    .local v1, "bestMatch":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    array-length v3, p3

    if-ge v2, v3, :cond_1d

    .line 2585
    aget-object v3, p3, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 2586
    .local v3, "length":I
    const/4 v4, 0x0

    .line 2589
    .local v4, "matchLength":I
    if-le v3, v0, :cond_1a

    aget-object v5, p3, v2

    .line 2590
    invoke-direct {p0, p1, p2, v5, v3}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v5

    move v4, v5

    if-ltz v5, :cond_1a

    .line 2592
    move v1, v2

    .line 2593
    move v0, v4

    .line 2583
    .end local v3    # "length":I
    .end local v4    # "matchLength":I
    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 2596
    :cond_1d
    const/4 v2, 0x0

    :goto_1e
    array-length v3, p4

    if-ge v2, v3, :cond_38

    .line 2598
    aget-object v3, p4, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 2599
    .restart local v3    # "length":I
    const/4 v4, 0x0

    .line 2602
    .restart local v4    # "matchLength":I
    if-le v3, v0, :cond_35

    aget-object v5, p4, v2

    .line 2603
    invoke-direct {p0, p1, p2, v5, v3}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v5

    move v4, v5

    if-ltz v5, :cond_35

    .line 2605
    move v1, v2

    .line 2606
    move v0, v4

    .line 2596
    .end local v3    # "length":I
    .end local v4    # "matchLength":I
    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 2609
    :cond_38
    if-ltz v1, :cond_41

    .line 2611
    const/4 v3, 0x2

    invoke-virtual {p5, v3, v1}, Landroid/icu/util/Calendar;->set(II)V

    .line 2612
    add-int v3, p2, v0

    return v3

    .line 2614
    :cond_41
    not-int v3, p2

    return v3
.end method

.method private greylist-max-o matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I
    .registers 12
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "data"    # [Ljava/lang/String;
    .param p4, "dataLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[",
            "Ljava/lang/String;",
            "I",
            "Landroid/icu/util/Output<",
            "Landroid/icu/impl/DayPeriodRules$DayPeriod;",
            ">;)I"
        }
    .end annotation

    .line 2783
    .local p5, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    const/4 v0, 0x0

    .local v0, "bestMatchLength":I
    const/4 v1, -0x1

    .line 2784
    .local v1, "bestMatch":I
    const/4 v2, 0x0

    .line 2785
    .local v2, "matchLength":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_4
    if-ge v3, p4, :cond_20

    .line 2787
    aget-object v4, p3, v3

    if-eqz v4, :cond_1d

    .line 2788
    aget-object v4, p3, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    .line 2789
    .local v4, "length":I
    if-le v4, v0, :cond_1d

    aget-object v5, p3, v3

    .line 2790
    invoke-direct {p0, p1, p2, v5, v4}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v5

    move v2, v5

    if-ltz v5, :cond_1d

    .line 2791
    move v1, v3

    .line 2792
    move v0, v2

    .line 2785
    .end local v4    # "length":I
    :cond_1d
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 2797
    .end local v3    # "i":I
    :cond_20
    if-ltz v1, :cond_2b

    .line 2798
    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->VALUES:[Landroid/icu/impl/DayPeriodRules$DayPeriod;

    aget-object v3, v3, v1

    iput-object v3, p5, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    .line 2799
    add-int v3, p2, v0

    return v3

    .line 2802
    :cond_2b
    neg-int v3, p2

    return v3
.end method

.method private greylist-max-o matchLiteral(Ljava/lang/String;I[Ljava/lang/Object;I[Z)I
    .registers 24
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "items"    # [Ljava/lang/Object;
    .param p4, "itemIndex"    # I
    .param p5, "complete"    # [Z

    .line 2481
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    .line 2482
    .local v4, "originalPos":I
    aget-object v5, v2, v3

    check-cast v5, Ljava/lang/String;

    .line 2483
    .local v5, "patternLiteral":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    .line 2484
    .local v6, "plen":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v7

    .line 2485
    .local v7, "tlen":I
    const/4 v8, 0x0

    move v9, v8

    move/from16 v8, p2

    .line 2486
    .end local p2    # "pos":I
    .local v8, "pos":I
    .local v9, "idx":I
    :goto_1a
    const/4 v10, 0x1

    if-ge v9, v6, :cond_c6

    if-ge v8, v7, :cond_c6

    .line 2487
    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 2488
    .local v11, "pch":C
    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v12

    .line 2489
    .local v12, "ich":C
    invoke-static {v11}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v13

    if-nez v13, :cond_33

    invoke-static {v11}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v13

    if-eqz v13, :cond_40

    .line 2490
    :cond_33
    invoke-static {v12}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v13

    if-nez v13, :cond_83

    invoke-static {v12}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v13

    if-eqz v13, :cond_40

    goto :goto_83

    .line 2503
    :cond_40
    if-eq v11, v12, :cond_c1

    .line 2504
    const/16 v13, 0x2e

    if-ne v12, v13, :cond_65

    if-ne v8, v4, :cond_65

    if-lez v3, :cond_65

    sget-object v14, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_WHITESPACE:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v0, v14}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v14

    if-eqz v14, :cond_65

    .line 2505
    add-int/lit8 v13, v3, -0x1

    aget-object v13, v2, v13

    .line 2506
    .local v13, "before":Ljava/lang/Object;
    instance-of v14, v13, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v14, :cond_64

    .line 2507
    move-object v14, v13

    check-cast v14, Landroid/icu/text/SimpleDateFormat$PatternItem;

    iget-boolean v14, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    .line 2508
    .local v14, "isNumeric":Z
    if-nez v14, :cond_64

    .line 2509
    add-int/lit8 v8, v8, 0x1

    .line 2510
    goto :goto_1a

    .line 2513
    .end local v13    # "before":Ljava/lang/Object;
    .end local v14    # "isNumeric":Z
    :cond_64
    goto :goto_c6

    :cond_65
    const/16 v14, 0x20

    if-eq v11, v14, :cond_6b

    if-ne v11, v13, :cond_76

    :cond_6b
    sget-object v13, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_WHITESPACE:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v0, v13}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v13

    if-eqz v13, :cond_76

    .line 2514
    add-int/lit8 v9, v9, 0x1

    .line 2515
    goto :goto_1a

    .line 2516
    :cond_76
    if-eq v8, v4, :cond_c6

    sget-object v13, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_PARTIAL_LITERAL_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v0, v13}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v13

    if-eqz v13, :cond_c6

    .line 2517
    add-int/lit8 v9, v9, 0x1

    .line 2518
    goto :goto_1a

    .line 2493
    :cond_83
    :goto_83
    add-int/lit8 v13, v9, 0x1

    if-ge v13, v6, :cond_a2

    add-int/lit8 v13, v9, 0x1

    .line 2494
    invoke-virtual {v5, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v13

    if-nez v13, :cond_9f

    add-int/lit8 v13, v9, 0x1

    .line 2495
    invoke-virtual {v5, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v13

    if-eqz v13, :cond_a2

    .line 2496
    :cond_9f
    add-int/lit8 v9, v9, 0x1

    goto :goto_83

    .line 2498
    :cond_a2
    :goto_a2
    add-int/lit8 v13, v8, 0x1

    if-ge v13, v7, :cond_c1

    add-int/lit8 v13, v8, 0x1

    .line 2499
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v13

    if-nez v13, :cond_be

    add-int/lit8 v13, v8, 0x1

    .line 2500
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v13

    if-eqz v13, :cond_c1

    .line 2501
    :cond_be
    add-int/lit8 v8, v8, 0x1

    goto :goto_a2

    .line 2522
    :cond_c1
    add-int/2addr v9, v10

    .line 2523
    nop

    .end local v11    # "pch":C
    .end local v12    # "ich":C
    add-int/2addr v8, v10

    .line 2524
    goto/16 :goto_1a

    .line 2525
    :cond_c6
    :goto_c6
    const/4 v11, 0x0

    if-ne v9, v6, :cond_cb

    move v12, v10

    goto :goto_cc

    :cond_cb
    move v12, v11

    :goto_cc
    aput-boolean v12, p5, v11

    .line 2526
    aget-boolean v12, p5, v11

    if-nez v12, :cond_126

    sget-object v12, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_WHITESPACE:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v0, v12}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v12

    if-eqz v12, :cond_126

    if-lez v3, :cond_126

    array-length v12, v2

    sub-int/2addr v12, v10

    if-ge v3, v12, :cond_126

    .line 2530
    if-ge v4, v7, :cond_126

    .line 2531
    add-int/lit8 v12, v3, -0x1

    aget-object v12, v2, v12

    .line 2532
    .local v12, "before":Ljava/lang/Object;
    add-int/lit8 v13, v3, 0x1

    aget-object v13, v2, v13

    .line 2533
    .local v13, "after":Ljava/lang/Object;
    instance-of v14, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v14, :cond_126

    instance-of v14, v13, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v14, :cond_126

    .line 2534
    move-object v14, v12

    check-cast v14, Landroid/icu/text/SimpleDateFormat$PatternItem;

    iget-char v14, v14, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    .line 2535
    .local v14, "beforeType":C
    move-object v15, v13

    check-cast v15, Landroid/icu/text/SimpleDateFormat$PatternItem;

    iget-char v15, v15, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    .line 2536
    .local v15, "afterType":C
    sget-object v10, Landroid/icu/text/SimpleDateFormat;->DATE_PATTERN_TYPE:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v10, v14}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v10

    sget-object v11, Landroid/icu/text/SimpleDateFormat;->DATE_PATTERN_TYPE:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v11, v15}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v11

    if-eq v10, v11, :cond_126

    .line 2537
    move v10, v4

    .line 2538
    .local v10, "newPos":I
    :goto_10b
    if-ge v10, v7, :cond_11c

    .line 2539
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 2540
    .local v11, "ich":C
    invoke-static {v11}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v17

    if-nez v17, :cond_118

    .line 2541
    goto :goto_11c

    .line 2543
    :cond_118
    nop

    .end local v11    # "ich":C
    add-int/lit8 v10, v10, 0x1

    .line 2544
    goto :goto_10b

    .line 2545
    :cond_11c
    :goto_11c
    if-le v10, v4, :cond_120

    const/4 v11, 0x1

    goto :goto_121

    :cond_120
    const/4 v11, 0x0

    :goto_121
    const/16 v16, 0x0

    aput-boolean v11, p5, v16

    .line 2546
    move v8, v10

    .line 2551
    .end local v10    # "newPos":I
    .end local v12    # "before":Ljava/lang/Object;
    .end local v13    # "after":Ljava/lang/Object;
    .end local v14    # "beforeType":C
    .end local v15    # "afterType":C
    :cond_126
    return v8
.end method

.method private greylist-max-o matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I
    .registers 25
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "field"    # I
    .param p4, "data"    # [Ljava/lang/String;
    .param p5, "monthPattern"    # Ljava/lang/String;
    .param p6, "cal"    # Landroid/icu/util/Calendar;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2663
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    const/4 v7, 0x0

    .line 2664
    .local v7, "i":I
    array-length v8, v4

    .line 2666
    .local v8, "count":I
    const/4 v9, 0x7

    if-ne v3, v9, :cond_14

    const/4 v7, 0x1

    .line 2672
    :cond_14
    const/4 v9, 0x0

    .local v9, "bestMatchLength":I
    const/4 v10, -0x1

    .line 2673
    .local v10, "bestMatch":I
    const/4 v11, 0x0

    .line 2674
    .local v11, "isLeapMonth":I
    const/4 v12, 0x0

    .line 2676
    .local v12, "matchLength":I
    :goto_18
    const/4 v13, 0x1

    if-ge v7, v8, :cond_50

    .line 2678
    aget-object v14, v4, v7

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    .line 2681
    .local v14, "length":I
    if-le v14, v9, :cond_2f

    aget-object v15, v4, v7

    .line 2682
    invoke-direct {v0, v1, v2, v15, v14}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v15

    move v12, v15

    if-ltz v15, :cond_2f

    .line 2684
    move v10, v7

    .line 2685
    move v9, v12

    .line 2686
    const/4 v11, 0x0

    .line 2688
    :cond_2f
    if-eqz v5, :cond_4d

    .line 2689
    new-array v15, v13, [Ljava/lang/CharSequence;

    const/16 v16, 0x0

    aget-object v17, v4, v7

    aput-object v17, v15, v16

    invoke-static {v5, v13, v13, v15}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    .line 2691
    .local v13, "leapMonthName":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    .line 2692
    if-le v14, v9, :cond_4d

    .line 2693
    invoke-direct {v0, v1, v2, v13, v14}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v15

    move v12, v15

    if-ltz v15, :cond_4d

    .line 2695
    move v10, v7

    .line 2696
    move v9, v12

    .line 2697
    const/4 v11, 0x1

    .line 2676
    .end local v13    # "leapMonthName":Ljava/lang/String;
    .end local v14    # "length":I
    :cond_4d
    add-int/lit8 v7, v7, 0x1

    goto :goto_18

    .line 2701
    :cond_50
    if-ltz v10, :cond_65

    .line 2703
    if-ltz v3, :cond_62

    .line 2704
    if-ne v3, v13, :cond_58

    .line 2705
    add-int/lit8 v10, v10, 0x1

    .line 2707
    :cond_58
    invoke-virtual {v6, v3, v10}, Landroid/icu/util/Calendar;->set(II)V

    .line 2708
    if-eqz v5, :cond_62

    .line 2709
    const/16 v13, 0x16

    invoke-virtual {v6, v13, v11}, Landroid/icu/util/Calendar;->set(II)V

    .line 2712
    :cond_62
    add-int v13, v2, v9

    return v13

    .line 2714
    :cond_65
    not-int v13, v2

    return v13
.end method

.method private greylist-max-o parseAmbiguousDatesAsAfter(Ljava/util/Date;)V
    .registers 4
    .param p1, "startDate"    # Ljava/util/Date;

    .line 911
    iput-object p1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    .line 912
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v0, p1}, Landroid/icu/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 913
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    .line 914
    return-void
.end method

.method private greylist-max-o parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;
    .registers 13
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "maxDigits"    # I
    .param p3, "pos"    # Ljava/text/ParsePosition;
    .param p4, "allowNegative"    # Z
    .param p5, "fmt"    # Landroid/icu/text/NumberFormat;

    .line 3556
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 3557
    .local v0, "oldPos":I
    if-eqz p4, :cond_b

    .line 3558
    invoke-virtual {p5, p1, p3}, Landroid/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v1

    .local v1, "number":Ljava/lang/Number;
    goto :goto_43

    .line 3561
    .end local v1    # "number":Ljava/lang/Number;
    :cond_b
    instance-of v1, p5, Landroid/icu/text/DecimalFormat;

    if-eqz v1, :cond_2a

    .line 3562
    move-object v1, p5

    check-cast v1, Landroid/icu/text/DecimalFormat;

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormat;->getNegativePrefix()Ljava/lang/String;

    move-result-object v1

    .line 3563
    .local v1, "oldPrefix":Ljava/lang/String;
    move-object v2, p5

    check-cast v2, Landroid/icu/text/DecimalFormat;

    const-string v3, "\uab00"

    invoke-virtual {v2, v3}, Landroid/icu/text/DecimalFormat;->setNegativePrefix(Ljava/lang/String;)V

    .line 3564
    invoke-virtual {p5, p1, p3}, Landroid/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v2

    .line 3565
    .local v2, "number":Ljava/lang/Number;
    move-object v3, p5

    check-cast v3, Landroid/icu/text/DecimalFormat;

    invoke-virtual {v3, v1}, Landroid/icu/text/DecimalFormat;->setNegativePrefix(Ljava/lang/String;)V

    .line 3566
    .end local v1    # "oldPrefix":Ljava/lang/String;
    move-object v1, v2

    goto :goto_43

    .line 3567
    .end local v2    # "number":Ljava/lang/Number;
    :cond_2a
    instance-of v1, p5, Landroid/icu/impl/DateNumberFormat;

    .line 3568
    .local v1, "dateNumberFormat":Z
    if-eqz v1, :cond_35

    .line 3569
    move-object v2, p5

    check-cast v2, Landroid/icu/impl/DateNumberFormat;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/icu/impl/DateNumberFormat;->setParsePositiveOnly(Z)V

    .line 3571
    :cond_35
    invoke-virtual {p5, p1, p3}, Landroid/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v2

    .line 3572
    .restart local v2    # "number":Ljava/lang/Number;
    if-eqz v1, :cond_42

    .line 3573
    move-object v3, p5

    check-cast v3, Landroid/icu/impl/DateNumberFormat;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/icu/impl/DateNumberFormat;->setParsePositiveOnly(Z)V

    .line 3577
    .end local v1    # "dateNumberFormat":Z
    :cond_42
    move-object v1, v2

    .end local v2    # "number":Ljava/lang/Number;
    .local v1, "number":Ljava/lang/Number;
    :goto_43
    if-lez p2, :cond_63

    .line 3580
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v0

    .line 3581
    .local v2, "nDigits":I
    if-le v2, p2, :cond_63

    .line 3582
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    .line 3583
    .local v3, "val":D
    sub-int/2addr v2, p2

    .line 3584
    :goto_51
    if-lez v2, :cond_59

    .line 3585
    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v5

    .line 3586
    add-int/lit8 v2, v2, -0x1

    goto :goto_51

    .line 3588
    :cond_59
    add-int v5, v0, p2

    invoke-virtual {p3, v5}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 3589
    double-to-int v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 3592
    .end local v2    # "nDigits":I
    .end local v3    # "val":D
    :cond_63
    return-object v1
.end method

.method private greylist-max-o parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;
    .registers 11
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;
    .param p3, "allowNegative"    # Z
    .param p4, "fmt"    # Landroid/icu/text/NumberFormat;

    .line 3544
    const/4 v2, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    return-object v0
.end method

.method private greylist-max-o parsePattern()V
    .registers 7

    .line 4344
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->hasMinute:Z

    .line 4345
    iput-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->hasSecond:Z

    .line 4346
    iput-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->hasHanYearChar:Z

    .line 4348
    const/4 v1, 0x0

    .line 4349
    .local v1, "inQuote":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    iget-object v3, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_39

    .line 4350
    iget-object v3, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 4351
    .local v3, "ch":C
    const/16 v4, 0x27

    const/4 v5, 0x1

    if-ne v3, v4, :cond_22

    .line 4352
    if-nez v1, :cond_20

    move v4, v5

    goto :goto_21

    :cond_20
    move v4, v0

    :goto_21
    move v1, v4

    .line 4354
    :cond_22
    const/16 v4, 0x5e74

    if-ne v3, v4, :cond_28

    .line 4355
    iput-boolean v5, p0, Landroid/icu/text/SimpleDateFormat;->hasHanYearChar:Z

    .line 4357
    :cond_28
    if-nez v1, :cond_36

    .line 4358
    const/16 v4, 0x6d

    if-ne v3, v4, :cond_30

    .line 4359
    iput-boolean v5, p0, Landroid/icu/text/SimpleDateFormat;->hasMinute:Z

    .line 4361
    :cond_30
    const/16 v4, 0x73

    if-ne v3, v4, :cond_36

    .line 4362
    iput-boolean v5, p0, Landroid/icu/text/SimpleDateFormat;->hasSecond:Z

    .line 4349
    .end local v3    # "ch":C
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 4366
    .end local v2    # "i":I
    :cond_39
    return-void
.end method

.method private greylist-max-o processOverrideString(Landroid/icu/util/ULocale;Ljava/lang/String;)V
    .registers 15
    .param p1, "loc"    # Landroid/icu/util/ULocale;
    .param p2, "str"    # Ljava/lang/String;

    .line 4292
    if-eqz p2, :cond_85

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_85

    .line 4295
    :cond_a
    const/4 v0, 0x0

    .line 4299
    .local v0, "start":I
    const/4 v1, 0x1

    .line 4302
    .local v1, "moreToProcess":Z
    :goto_c
    if-eqz v1, :cond_84

    .line 4303
    const-string v2, ";"

    invoke-virtual {p2, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 4304
    .local v2, "delimiterPosition":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1d

    .line 4305
    const/4 v1, 0x0

    .line 4306
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    .local v4, "end":I
    goto :goto_1e

    .line 4308
    .end local v4    # "end":I
    :cond_1d
    move v4, v2

    .line 4311
    .restart local v4    # "end":I
    :goto_1e
    invoke-virtual {p2, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 4312
    .local v5, "currentString":Ljava/lang/String;
    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 4313
    .local v6, "equalSignPosition":I
    const/4 v7, 0x0

    if-ne v6, v3, :cond_2e

    .line 4314
    move-object v3, v5

    .line 4315
    .local v3, "nsName":Ljava/lang/String;
    const/4 v8, 0x1

    .local v8, "fullOverride":Z
    goto :goto_43

    .line 4317
    .end local v3    # "nsName":Ljava/lang/String;
    .end local v8    # "fullOverride":Z
    :cond_2e
    add-int/lit8 v3, v6, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 4318
    .restart local v3    # "nsName":Ljava/lang/String;
    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v8

    .line 4319
    .local v8, "ovrField":Ljava/lang/Character;
    iget-object v9, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-virtual {v9, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4320
    const/4 v9, 0x0

    move v8, v9

    .line 4323
    .local v8, "fullOverride":Z
    :goto_43
    new-instance v9, Landroid/icu/util/ULocale;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "@numbers="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 4324
    .local v9, "ovrLoc":Landroid/icu/util/ULocale;
    invoke-static {v9, v7}, Landroid/icu/text/NumberFormat;->createInstance(Landroid/icu/util/ULocale;I)Landroid/icu/text/NumberFormat;

    move-result-object v10

    .line 4325
    .local v10, "nf":Landroid/icu/text/NumberFormat;
    invoke-virtual {v10, v7}, Landroid/icu/text/NumberFormat;->setGroupingUsed(Z)V

    .line 4327
    if-eqz v8, :cond_70

    .line 4328
    invoke-virtual {p0, v10}, Landroid/icu/text/SimpleDateFormat;->setNumberFormat(Landroid/icu/text/NumberFormat;)V

    goto :goto_72

    .line 4332
    :cond_70
    iput-boolean v7, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 4335
    :goto_72
    if-nez v8, :cond_81

    iget-object v7, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_81

    .line 4336
    iget-object v7, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v7, v3, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4339
    :cond_81
    add-int/lit8 v0, v2, 0x1

    .line 4340
    .end local v2    # "delimiterPosition":I
    .end local v5    # "currentString":Ljava/lang/String;
    .end local v6    # "equalSignPosition":I
    .end local v9    # "ovrLoc":Landroid/icu/util/ULocale;
    .end local v10    # "nf":Landroid/icu/text/NumberFormat;
    goto :goto_c

    .line 4341
    .end local v3    # "nsName":Ljava/lang/String;
    .end local v4    # "end":I
    .end local v8    # "fullOverride":Z
    :cond_84
    return-void

    .line 4293
    .end local v0    # "start":I
    .end local v1    # "moreToProcess":Z
    :cond_85
    :goto_85
    return-void
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 9
    .param p1, "stream"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 3829
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 3830
    iget v0, p0, Landroid/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_d

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    goto :goto_e

    :cond_d
    const/4 v0, -0x1

    .line 3833
    .local v0, "capitalizationSettingValue":I
    :goto_e
    iget v2, p0, Landroid/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    if-ge v2, v1, :cond_19

    .line 3835
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    goto :goto_1e

    .line 3840
    :cond_19
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    invoke-direct {p0, v1}, Landroid/icu/text/SimpleDateFormat;->parseAmbiguousDatesAsAfter(Ljava/util/Date;)V

    .line 3842
    :goto_1e
    const/4 v1, 0x2

    iput v1, p0, Landroid/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    .line 3843
    sget-object v1, Landroid/icu/util/ULocale;->VALID_LOCALE:Landroid/icu/util/ULocale$Type;

    invoke-virtual {p0, v1}, Landroid/icu/text/SimpleDateFormat;->getLocale(Landroid/icu/util/ULocale$Type;)Landroid/icu/util/ULocale;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 3844
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    if-nez v1, :cond_35

    .line 3848
    sget-object v1, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v1}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 3851
    :cond_35
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    .line 3853
    sget-object v1, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    invoke-virtual {p0, v1}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    .line 3854
    const/4 v1, 0x0

    if-ltz v0, :cond_57

    .line 3855
    invoke-static {}, Landroid/icu/text/DisplayContext;->values()[Landroid/icu/text/DisplayContext;

    move-result-object v2

    array-length v3, v2

    move v4, v1

    :goto_46
    if-ge v4, v3, :cond_57

    aget-object v5, v2, v4

    .line 3856
    .local v5, "context":Landroid/icu/text/DisplayContext;
    invoke-virtual {v5}, Landroid/icu/text/DisplayContext;->value()I

    move-result v6

    if-ne v6, v0, :cond_54

    .line 3857
    invoke-virtual {p0, v5}, Landroid/icu/text/SimpleDateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    .line 3858
    goto :goto_57

    .line 3855
    .end local v5    # "context":Landroid/icu/text/DisplayContext;
    :cond_54
    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    .line 3864
    :cond_57
    :goto_57
    sget-object v2, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_PARTIAL_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {p0, v2}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v2

    if-nez v2, :cond_64

    .line 3865
    sget-object v2, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_PARTIAL_LITERAL_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {p0, v2, v1}, Landroid/icu/text/SimpleDateFormat;->setBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;Z)Landroid/icu/text/DateFormat;

    .line 3868
    :cond_64
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->parsePattern()V

    .line 3869
    return-void
.end method

.method private greylist-max-o regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I
    .registers 14
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "data"    # Ljava/lang/String;
    .param p4, "length"    # I

    .line 2718
    const/4 v1, 0x1

    const/4 v4, 0x0

    move-object v0, p1

    move v2, p2

    move-object v3, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    .line 2719
    .local v0, "matches":Z
    if-eqz v0, :cond_d

    .line 2720
    return p4

    .line 2722
    :cond_d
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_31

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_31

    .line 2723
    add-int/lit8 v8, p4, -0x1

    const/4 v4, 0x1

    const/4 v7, 0x0

    move-object v3, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v3 .. v8}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 2724
    add-int/lit8 v1, p4, -0x1

    return v1

    .line 2727
    :cond_31
    const/4 v1, -0x1

    return v1
.end method

.method private static greylist-max-o safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V
    .registers 4
    .param p0, "array"    # [Ljava/lang/String;
    .param p1, "value"    # I
    .param p2, "appendTo"    # Ljava/lang/StringBuffer;

    .line 1770
    if-eqz p0, :cond_c

    if-ltz p1, :cond_c

    array-length v0, p0

    if-ge p1, v0, :cond_c

    .line 1771
    aget-object v0, p0, p1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1773
    :cond_c
    return-void
.end method

.method private static greylist-max-o safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V
    .registers 8
    .param p0, "array"    # [Ljava/lang/String;
    .param p1, "value"    # I
    .param p2, "appendTo"    # Ljava/lang/StringBuffer;
    .param p3, "monthPattern"    # Ljava/lang/String;

    .line 1776
    if-eqz p0, :cond_1e

    if-ltz p1, :cond_1e

    array-length v0, p0

    if-ge p1, v0, :cond_1e

    .line 1777
    if-nez p3, :cond_f

    .line 1778
    aget-object v0, p0, p1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1e

    .line 1780
    :cond_f
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    aget-object v3, p0, p1

    aput-object v3, v1, v2

    invoke-static {p3, v0, v0, v1}, Landroid/icu/impl/SimpleFormatterImpl;->formatRawPattern(Ljava/lang/String;II[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 1781
    .local v0, "s":Ljava/lang/String;
    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1784
    .end local v0    # "s":Ljava/lang/String;
    :cond_1e
    :goto_1e
    return-void
.end method

.method private greylist-max-o subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;)I
    .registers 23
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "ch"    # C
    .param p4, "count"    # I
    .param p5, "obeyCount"    # Z
    .param p6, "allowNegative"    # Z
    .param p7, "ambiguousYear"    # [Z
    .param p8, "cal"    # Landroid/icu/util/Calendar;
    .param p9, "numericLeapMonthFormatter"    # Landroid/icu/text/MessageFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ICIZZ[Z",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/text/MessageFormat;",
            "Landroid/icu/util/Output<",
            "Landroid/icu/text/TimeZoneFormat$TimeType;",
            ">;)I"
        }
    .end annotation

    .line 2838
    .local p10, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v11}, Landroid/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;Landroid/icu/util/Output;)I

    move-result v0

    return v0
.end method

.method private greylist-max-o subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;Landroid/icu/util/Output;)I
    .registers 44
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "ch"    # C
    .param p4, "count"    # I
    .param p5, "obeyCount"    # Z
    .param p6, "allowNegative"    # Z
    .param p7, "ambiguousYear"    # [Z
    .param p8, "cal"    # Landroid/icu/util/Calendar;
    .param p9, "numericLeapMonthFormatter"    # Landroid/icu/text/MessageFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ICIZZ[Z",
            "Landroid/icu/util/Calendar;",
            "Landroid/icu/text/MessageFormat;",
            "Landroid/icu/util/Output<",
            "Landroid/icu/text/TimeZoneFormat$TimeType;",
            ">;",
            "Landroid/icu/util/Output<",
            "Landroid/icu/impl/DayPeriodRules$DayPeriod;",
            ">;)I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2873
    .local p10, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local p11, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move/from16 v14, p4

    move/from16 v15, p6

    move-object/from16 v11, p8

    move-object/from16 v10, p9

    move-object/from16 v9, p10

    const/4 v0, 0x0

    .line 2874
    .local v0, "number":Ljava/lang/Number;
    const/4 v1, 0x0

    .line 2875
    .local v1, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/4 v6, 0x0

    .line 2877
    .local v6, "value":I
    new-instance v2, Ljava/text/ParsePosition;

    const/4 v7, 0x0

    invoke-direct {v2, v7}, Ljava/text/ParsePosition;-><init>(I)V

    move-object v8, v2

    .line 2879
    .local v8, "pos":Ljava/text/ParsePosition;
    invoke-static/range {p3 .. p3}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v5

    .line 2880
    .local v5, "patternCharIndex":I
    const/4 v2, -0x1

    if-ne v5, v2, :cond_23

    .line 2881
    move/from16 v2, p2

    not-int v3, v2

    return v3

    .line 2884
    :cond_23
    move/from16 v2, p2

    move/from16 v4, p3

    invoke-virtual {v12, v4}, Landroid/icu/text/SimpleDateFormat;->getNumberFormat(C)Landroid/icu/text/NumberFormat;

    move-result-object v3

    .line 2886
    .end local v1    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v3, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    sget-object v1, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget v1, v1, v5

    .line 2888
    .local v1, "field":I
    if-eqz v10, :cond_34

    .line 2889
    invoke-virtual {v10, v7, v3}, Landroid/icu/text/MessageFormat;->setFormatByArgumentIndex(ILjava/text/Format;)V

    .line 2891
    :cond_34
    invoke-virtual/range {p8 .. p8}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v17, v0

    .end local v0    # "number":Ljava/lang/Number;
    .local v17, "number":Ljava/lang/Number;
    const-string v0, "chinese"

    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    invoke-virtual/range {p8 .. p8}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v7, "dangi"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    goto :goto_51

    :cond_4f
    const/4 v0, 0x0

    goto :goto_52

    :cond_51
    :goto_51
    const/4 v0, 0x1

    :goto_52
    move/from16 v19, v0

    move v7, v2

    .line 2896
    .end local p2    # "start":I
    .local v7, "start":I
    .local v19, "isChineseCalendar":Z
    :goto_55
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v7, v0, :cond_5d

    .line 2897
    not-int v0, v7

    return v0

    .line 2899
    :cond_5d
    invoke-static {v13, v7}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 2902
    .local v0, "c":I
    invoke-static {v0}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v2

    if-nez v2, :cond_a43

    invoke-static {v0}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v2

    if-nez v2, :cond_a43

    .line 2903
    nop

    .line 2907
    .end local v0    # "c":I
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2913
    const/4 v2, 0x4

    const/4 v0, 0x2

    if-eq v5, v2, :cond_ab

    const/16 v2, 0xf

    if-eq v5, v2, :cond_ab

    if-ne v5, v0, :cond_7d

    if-le v14, v0, :cond_ab

    :cond_7d
    const/16 v2, 0x1a

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x13

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x19

    if-eq v5, v2, :cond_ab

    const/4 v2, 0x1

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x12

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x1e

    if-eq v5, v2, :cond_ab

    if-nez v5, :cond_98

    if-nez v19, :cond_ab

    :cond_98
    const/16 v2, 0x1b

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x1c

    if-eq v5, v2, :cond_ab

    const/16 v2, 0x8

    if-ne v5, v2, :cond_a5

    goto :goto_ab

    :cond_a5
    move/from16 v25, v1

    move v11, v5

    move-object v5, v3

    goto/16 :goto_149

    .line 2929
    :cond_ab
    :goto_ab
    const/4 v2, 0x0

    .line 2930
    .local v2, "parsedNumericLeapMonth":Z
    if-eqz v10, :cond_fa

    if-eq v5, v0, :cond_ba

    const/16 v0, 0x1a

    if-ne v5, v0, :cond_b5

    goto :goto_ba

    :cond_b5
    move/from16 v22, v1

    move/from16 v23, v2

    goto :goto_fe

    .line 2932
    :cond_ba
    :goto_ba
    invoke-virtual {v10, v13, v8}, Landroid/icu/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object v0

    .line 2933
    .local v0, "args":[Ljava/lang/Object;
    move/from16 v22, v1

    .end local v1    # "field":I
    .local v22, "field":I
    if-eqz v0, :cond_ec

    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-le v1, v7, :cond_ec

    move/from16 v23, v2

    const/4 v1, 0x0

    .end local v2    # "parsedNumericLeapMonth":Z
    .local v23, "parsedNumericLeapMonth":Z
    aget-object v2, v0, v1

    instance-of v2, v2, Ljava/lang/Number;

    if-eqz v2, :cond_e7

    .line 2934
    const/4 v2, 0x1

    .line 2935
    .end local v23    # "parsedNumericLeapMonth":Z
    .restart local v2    # "parsedNumericLeapMonth":Z
    aget-object v23, v0, v1

    move-object/from16 v1, v23

    check-cast v1, Ljava/lang/Number;

    .line 2936
    .end local v17    # "number":Ljava/lang/Number;
    .local v1, "number":Ljava/lang/Number;
    move-object/from16 v24, v0

    move-object/from16 p2, v1

    const/16 v0, 0x16

    const/4 v1, 0x1

    .end local v0    # "args":[Ljava/lang/Object;
    .end local v1    # "number":Ljava/lang/Number;
    .local v24, "args":[Ljava/lang/Object;
    .local p2, "number":Ljava/lang/Number;
    invoke-virtual {v11, v0, v1}, Landroid/icu/util/Calendar;->set(II)V

    move-object/from16 v17, p2

    move/from16 v23, v2

    goto :goto_fe

    .line 2933
    .end local v2    # "parsedNumericLeapMonth":Z
    .end local v24    # "args":[Ljava/lang/Object;
    .end local p2    # "number":Ljava/lang/Number;
    .restart local v0    # "args":[Ljava/lang/Object;
    .restart local v17    # "number":Ljava/lang/Number;
    .restart local v23    # "parsedNumericLeapMonth":Z
    :cond_e7
    move-object/from16 v24, v0

    const/16 v0, 0x16

    .end local v0    # "args":[Ljava/lang/Object;
    .restart local v24    # "args":[Ljava/lang/Object;
    goto :goto_f2

    .end local v23    # "parsedNumericLeapMonth":Z
    .end local v24    # "args":[Ljava/lang/Object;
    .restart local v0    # "args":[Ljava/lang/Object;
    .restart local v2    # "parsedNumericLeapMonth":Z
    :cond_ec
    move-object/from16 v24, v0

    move/from16 v23, v2

    const/16 v0, 0x16

    .line 2938
    .end local v0    # "args":[Ljava/lang/Object;
    .end local v2    # "parsedNumericLeapMonth":Z
    .restart local v23    # "parsedNumericLeapMonth":Z
    .restart local v24    # "args":[Ljava/lang/Object;
    :goto_f2
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2939
    const/4 v1, 0x0

    invoke-virtual {v11, v0, v1}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_fe

    .line 2930
    .end local v22    # "field":I
    .end local v23    # "parsedNumericLeapMonth":Z
    .end local v24    # "args":[Ljava/lang/Object;
    .local v1, "field":I
    .restart local v2    # "parsedNumericLeapMonth":Z
    :cond_fa
    move/from16 v22, v1

    move/from16 v23, v2

    .line 2943
    .end local v1    # "field":I
    .end local v2    # "parsedNumericLeapMonth":Z
    .restart local v22    # "field":I
    .restart local v23    # "parsedNumericLeapMonth":Z
    :goto_fe
    if-nez v23, :cond_138

    .line 2944
    if-eqz p5, :cond_123

    .line 2945
    add-int v0, v7, v14

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v0, v1, :cond_10c

    .line 2946
    not-int v0, v7

    return v0

    .line 2948
    :cond_10c
    const/4 v2, 0x2

    move-object/from16 v0, p0

    move/from16 v25, v22

    .end local v22    # "field":I
    .local v25, "field":I
    move-object/from16 v1, p1

    const/4 v11, 0x4

    move/from16 v2, p4

    move-object/from16 p2, v3

    .end local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local p2, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    move-object v3, v8

    move/from16 v4, p6

    move v11, v5

    .end local v5    # "patternCharIndex":I
    .local v11, "patternCharIndex":I
    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    .end local v17    # "number":Ljava/lang/Number;
    .local v0, "number":Ljava/lang/Number;
    goto :goto_12e

    .line 2950
    .end local v0    # "number":Ljava/lang/Number;
    .end local v11    # "patternCharIndex":I
    .end local v25    # "field":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "patternCharIndex":I
    .restart local v17    # "number":Ljava/lang/Number;
    .restart local v22    # "field":I
    :cond_123
    move-object/from16 p2, v3

    move v11, v5

    move/from16 v25, v22

    .end local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v5    # "patternCharIndex":I
    .end local v22    # "field":I
    .restart local v11    # "patternCharIndex":I
    .restart local v25    # "field":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    move-object/from16 v5, p2

    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v5, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    invoke-direct {v12, v13, v8, v15, v5}, Landroid/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    .line 2952
    .end local v17    # "number":Ljava/lang/Number;
    .restart local v0    # "number":Ljava/lang/Number;
    :goto_12e
    if-nez v0, :cond_13e

    invoke-direct {v12, v11}, Landroid/icu/text/SimpleDateFormat;->allowNumericFallback(I)Z

    move-result v1

    if-nez v1, :cond_13e

    .line 2954
    not-int v1, v7

    return v1

    .line 2943
    .end local v0    # "number":Ljava/lang/Number;
    .end local v11    # "patternCharIndex":I
    .end local v25    # "field":I
    .restart local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v5, "patternCharIndex":I
    .restart local v17    # "number":Ljava/lang/Number;
    .restart local v22    # "field":I
    :cond_138
    move v11, v5

    move/from16 v25, v22

    move-object v5, v3

    .end local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v22    # "field":I
    .local v5, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v11    # "patternCharIndex":I
    .restart local v25    # "field":I
    move-object/from16 v0, v17

    .line 2958
    .end local v17    # "number":Ljava/lang/Number;
    .restart local v0    # "number":Ljava/lang/Number;
    :cond_13e
    if-eqz v0, :cond_147

    .line 2959
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v6

    move-object/from16 v17, v0

    goto :goto_149

    .line 2958
    :cond_147
    move-object/from16 v17, v0

    .line 2963
    .end local v0    # "number":Ljava/lang/Number;
    .end local v23    # "parsedNumericLeapMonth":Z
    .restart local v17    # "number":Ljava/lang/Number;
    :goto_149
    const/4 v4, 0x6

    const/4 v3, 0x5

    const/4 v2, 0x3

    packed-switch v11, :pswitch_data_a60

    .line 3499
    :pswitch_14f
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v16, v6

    move-object v9, v8

    move v8, v11

    move/from16 v15, v25

    move v11, v7

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v25    # "field":I
    .local v8, "patternCharIndex":I
    .local v9, "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .local v15, "field":I
    .local v16, "value":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-eqz p5, :cond_a0c

    .line 3500
    add-int v7, v11, v14

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v7, v0, :cond_9f9

    neg-int v0, v11

    return v0

    .line 3406
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v15    # "field":I
    .end local v16    # "value":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .local v8, "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v4, v0

    .line 3407
    .local v4, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {v0}, Landroid/icu/text/DateFormatSymbols;->getTimeSeparatorString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3410
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {v0}, Landroid/icu/text/DateFormatSymbols;->getTimeSeparatorString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_186

    .line 3411
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3415
    :cond_186
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_PARTIAL_LITERAL_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_19f

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 3416
    invoke-virtual {v0}, Landroid/icu/text/DateFormatSymbols;->getTimeSeparatorString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19f

    .line 3417
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3420
    :cond_19f
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, [Ljava/lang/String;

    const/4 v3, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v7

    move-object/from16 v18, v4

    .end local v4    # "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v18, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v4, v16

    move-object/from16 p2, v5

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    return v0

    .line 3457
    .end local v18    # "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    :pswitch_1bd
    move-object/from16 p2, v5

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/16 v16, 0x0

    .line 3458
    .local v16, "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_1cb

    if-ne v14, v2, :cond_1e4

    .line 3459
    :cond_1cb
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    array-length v4, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v7

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_1e4

    .line 3462
    return v16

    .line 3465
    :cond_1e4
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_1ef

    const/4 v0, 0x4

    if-ne v14, v0, :cond_208

    .line 3466
    :cond_1ef
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    array-length v4, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v7

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_208

    .line 3469
    return v16

    .line 3472
    :cond_208
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_213

    const/4 v5, 0x4

    if-ne v14, v5, :cond_22c

    .line 3473
    :cond_213
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    array-length v4, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v7

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_22c

    .line 3476
    return v16

    .line 3480
    :cond_22c
    return v16

    .line 3425
    .end local v16    # "newStart":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    :pswitch_22d
    move-object/from16 p2, v5

    const/4 v5, 0x4

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/16 v3, 0x61

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v2

    move v2, v7

    move/from16 v4, p4

    move/from16 v16, v5

    move/from16 v5, p5

    move/from16 v26, v6

    .end local v6    # "value":I
    .local v26, "value":I
    move/from16 v6, p6

    move/from16 v20, v7

    .end local v7    # "start":I
    .local v20, "start":I
    move-object/from16 v7, p7

    move-object/from16 v27, v8

    .end local v8    # "pos":Ljava/text/ParsePosition;
    .local v27, "pos":Ljava/text/ParsePosition;
    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v28, v11

    move/from16 v15, v16

    .end local v11    # "patternCharIndex":I
    .local v28, "patternCharIndex":I
    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Landroid/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;Landroid/icu/util/Output;)I

    move-result v6

    .line 3428
    .local v6, "ampmStart":I
    if-lez v6, :cond_25b

    .line 3429
    return v6

    .line 3431
    :cond_25b
    const/4 v7, 0x0

    .line 3432
    .local v7, "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_267

    const/4 v8, 0x3

    if-ne v14, v8, :cond_27c

    .line 3433
    :cond_267
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move v7, v0

    if-lez v0, :cond_27c

    .line 3435
    return v7

    .line 3438
    :cond_27c
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_286

    if-ne v14, v15, :cond_29b

    .line 3439
    :cond_286
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move v7, v0

    if-lez v0, :cond_29b

    .line 3441
    return v7

    .line 3444
    :cond_29b
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_2a5

    if-ne v14, v15, :cond_2ba

    .line 3445
    :cond_2a5
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchDayPeriodString(Ljava/lang/String;I[Ljava/lang/String;ILandroid/icu/util/Output;)I

    move-result v0

    move v7, v0

    if-lez v0, :cond_2ba

    .line 3447
    return v7

    .line 3451
    :cond_2ba
    return v7

    .line 3302
    .end local v20    # "start":I
    .end local v26    # "value":I
    .end local v27    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v6, "value":I
    .local v7, "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v11    # "patternCharIndex":I
    :pswitch_2bb
    move-object/from16 p2, v5

    move/from16 v26, v6

    move/from16 v20, v7

    move-object/from16 v27, v8

    move/from16 v28, v11

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v11    # "patternCharIndex":I
    .restart local v20    # "start":I
    .restart local v26    # "value":I
    .restart local v27    # "pos":Ljava/text/ParsePosition;
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    packed-switch v14, :pswitch_data_ab0

    .line 3316
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    .local v0, "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_2d7

    .line 3313
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_2cb
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3314
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_2d7

    .line 3310
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_2ce
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_LOCAL_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3311
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_2d7

    .line 3307
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_2d1
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3308
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_2d7

    .line 3304
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_2d4
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3305
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    nop

    .line 3319
    :goto_2d7
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    move-object/from16 v7, p10

    move-object/from16 v9, v27

    .end local v27    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3320
    .local v1, "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_2ef

    .line 3321
    move-object/from16 v10, p8

    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3322
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3324
    :cond_2ef
    move-object/from16 v10, p8

    move/from16 v11, v20

    .end local v20    # "start":I
    .local v11, "start":I
    not-int v2, v11

    return v2

    .line 3275
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v26    # "value":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_2f5
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v26, v6

    move/from16 v28, v11

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v26    # "value":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    packed-switch v14, :pswitch_data_abc

    .line 3289
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_312

    .line 3286
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_306
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3287
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_312

    .line 3283
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_309
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3284
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_312

    .line 3280
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_30c
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3281
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    goto :goto_312

    .line 3277
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :pswitch_30f
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3278
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    nop

    .line 3292
    :goto_312
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3293
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_324

    .line 3294
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3295
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3297
    :cond_324
    not-int v2, v11

    return v2

    .line 3264
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v26    # "value":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_326
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v26, v6

    move/from16 v28, v11

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v26    # "value":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-ge v14, v15, :cond_337

    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_339

    :cond_337
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3265
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :goto_339
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3266
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_34b

    .line 3267
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3268
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3270
    :cond_34b
    not-int v2, v11

    return v2

    .line 3026
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v26    # "value":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_34d
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v26, v6

    move/from16 v28, v11

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v26    # "value":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    if-eqz v0, :cond_372

    .line 3027
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    .line 3028
    .local v0, "newStart":I
    if-lez v0, :cond_372

    .line 3029
    return v0

    .line 3032
    .end local v0    # "newStart":I
    :cond_372
    if-eqz v17, :cond_397

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_38c

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    if-eqz v0, :cond_38c

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    array-length v0, v0

    move/from16 v6, v26

    .end local v26    # "value":I
    .restart local v6    # "value":I
    if-le v6, v0, :cond_399

    goto :goto_38e

    .end local v6    # "value":I
    .restart local v26    # "value":I
    :cond_38c
    move/from16 v6, v26

    .line 3033
    .end local v26    # "value":I
    .restart local v6    # "value":I
    :goto_38e
    const/4 v0, 0x1

    invoke-virtual {v10, v0, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 3034
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3032
    .end local v6    # "value":I
    .restart local v26    # "value":I
    :cond_397
    move/from16 v6, v26

    .line 3036
    .end local v26    # "value":I
    .restart local v6    # "value":I
    :cond_399
    not-int v0, v11

    return v0

    .line 3240
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_39b
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/4 v0, 0x0

    .line 3241
    .local v0, "style":Landroid/icu/text/TimeZoneFormat$Style;
    packed-switch v14, :pswitch_data_ac8

    .line 3252
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_3b4

    .line 3249
    :pswitch_3ab
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->EXEMPLAR_LOCATION:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3250
    goto :goto_3b4

    .line 3246
    :pswitch_3ae
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ZONE_ID:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3247
    goto :goto_3b4

    .line 3243
    :pswitch_3b1
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ZONE_ID_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3244
    nop

    .line 3255
    :goto_3b4
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3256
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_3c6

    .line 3257
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3258
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3260
    :cond_3c6
    not-int v2, v11

    return v2

    .line 3365
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_3c8
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/4 v5, 0x2

    if-gt v14, v5, :cond_3e3

    if-eqz v17, :cond_3e3

    .line 3370
    add-int/lit8 v0, v6, -0x1

    mul-int/2addr v0, v8

    invoke-virtual {v10, v5, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 3371
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3376
    :cond_3e3
    const/16 v16, 0x0

    .line 3377
    .restart local v16    # "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_3f2

    if-ne v14, v15, :cond_3f0

    goto :goto_3f2

    :cond_3f0
    move v15, v5

    goto :goto_409

    .line 3378
    :cond_3f2
    :goto_3f2
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneQuarters:[Ljava/lang/String;

    const/4 v15, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    move v15, v5

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_409

    .line 3379
    return v16

    .line 3383
    :cond_409
    :goto_409
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_413

    if-ne v14, v8, :cond_428

    .line 3384
    :cond_413
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortQuarters:[Ljava/lang/String;

    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_428

    .line 3385
    return v16

    .line 3389
    :cond_428
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_433

    const/4 v5, 0x5

    if-ne v14, v5, :cond_448

    .line 3390
    :cond_433
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneNarrowQuarters:[Ljava/lang/String;

    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_448

    .line 3391
    return v16

    .line 3395
    :cond_448
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_45d

    if-eqz v17, :cond_45d

    .line 3396
    add-int/lit8 v0, v6, -0x1

    mul-int/2addr v0, v8

    invoke-virtual {v10, v15, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 3397
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3399
    :cond_45d
    return v16

    .line 3327
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v16    # "newStart":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_45e
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    const/4 v4, 0x2

    const/4 v15, 0x4

    move v5, v3

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-gt v14, v4, :cond_47a

    if-eqz v17, :cond_47a

    .line 3332
    add-int/lit8 v0, v6, -0x1

    mul-int/2addr v0, v8

    invoke-virtual {v10, v4, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 3333
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3338
    :cond_47a
    const/16 v16, 0x0

    .line 3339
    .restart local v16    # "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_489

    if-ne v14, v15, :cond_487

    goto :goto_489

    :cond_487
    move v15, v5

    goto :goto_4a0

    .line 3340
    :cond_489
    :goto_489
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v15, v0, Landroid/icu/text/DateFormatSymbols;->quarters:[Ljava/lang/String;

    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object v4, v15

    move v15, v5

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_4a0

    .line 3341
    return v16

    .line 3345
    :cond_4a0
    :goto_4a0
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_4aa

    if-ne v14, v8, :cond_4bf

    .line 3346
    :cond_4aa
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->shortQuarters:[Ljava/lang/String;

    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_4bf

    .line 3347
    return v16

    .line 3351
    :cond_4bf
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_4c9

    if-ne v14, v15, :cond_4de

    .line 3352
    :cond_4c9
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->narrowQuarters:[Ljava/lang/String;

    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_4de

    .line 3353
    return v16

    .line 3357
    :cond_4de
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_4f4

    if-eqz v17, :cond_4f4

    .line 3358
    add-int/lit8 v0, v6, -0x1

    mul-int/2addr v0, v8

    const/4 v5, 0x2

    invoke-virtual {v10, v5, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 3359
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3361
    :cond_4f4
    return v16

    .line 3156
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v16    # "newStart":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_4f5
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/4 v0, 0x1

    if-eq v14, v0, :cond_57c

    if-eqz v17, :cond_510

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_510

    move v15, v6

    goto/16 :goto_57d

    .line 3162
    :cond_510
    const/16 v16, 0x0

    .line 3163
    .restart local v16    # "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_51f

    if-ne v14, v15, :cond_51d

    goto :goto_51f

    :cond_51d
    move v15, v6

    goto :goto_538

    .line 3164
    :cond_51f
    :goto_51f
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v5, v0, Landroid/icu/text/DateFormatSymbols;->standaloneWeekdays:[Ljava/lang/String;

    const/4 v15, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object v4, v5

    move-object v5, v15

    move v15, v6

    .end local v6    # "value":I
    .local v15, "value":I
    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_538

    .line 3165
    return v16

    .line 3168
    :cond_538
    :goto_538
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_542

    if-ne v14, v8, :cond_558

    .line 3169
    :cond_542
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortWeekdays:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_558

    .line 3170
    return v16

    .line 3173
    :cond_558
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_563

    const/4 v6, 0x6

    if-ne v14, v6, :cond_57b

    .line 3174
    :cond_563
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShorterWeekdays:[Ljava/lang/String;

    if-eqz v0, :cond_57b

    .line 3175
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShorterWeekdays:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    return v0

    .line 3178
    :cond_57b
    return v16

    .line 3156
    .end local v15    # "value":I
    .end local v16    # "newStart":I
    .restart local v6    # "value":I
    :cond_57c
    move v15, v6

    .line 3158
    .end local v6    # "value":I
    .restart local v15    # "value":I
    :goto_57d
    move/from16 v4, v25

    .end local v25    # "field":I
    .local v4, "field":I
    invoke-virtual {v10, v4, v15}, Landroid/icu/util/Calendar;->set(II)V

    .line 3159
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3230
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v15    # "value":I
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_587
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move v3, v6

    move/from16 v28, v11

    move/from16 v4, v25

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .local v3, "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-ge v14, v15, :cond_599

    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_59b

    :cond_599
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3231
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :goto_59b
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3232
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_5ad

    .line 3233
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3234
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3236
    :cond_5ad
    not-int v2, v11

    return v2

    .line 3219
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v3    # "value":I
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_5af
    move-object/from16 v10, p8

    move v2, v3

    move-object/from16 p2, v5

    move v3, v6

    move/from16 v28, v11

    move/from16 v4, v25

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v3    # "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-ge v14, v15, :cond_5c2

    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_5c9

    :cond_5c2
    if-ne v14, v2, :cond_5c7

    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_5c9

    :cond_5c7
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3220
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :goto_5c9
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3221
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_5db

    .line 3222
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3223
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3225
    :cond_5db
    not-int v2, v11

    return v2

    .line 3119
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v3    # "value":I
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_5dd
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    const/4 v5, 0x2

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    move v2, v3

    move v3, v6

    move v6, v4

    move/from16 v4, v25

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v3    # "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-le v14, v5, :cond_602

    if-eqz v17, :cond_5fb

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_5fb

    goto :goto_602

    :cond_5fb
    move/from16 v29, v3

    move v5, v4

    move v4, v8

    move v8, v2

    goto/16 :goto_6d4

    .line 3121
    :cond_602
    :goto_602
    invoke-virtual {v10, v4, v3}, Landroid/icu/util/Calendar;->set(II)V

    .line 3122
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3209
    .end local v3    # "value":I
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_60a
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move v3, v6

    move/from16 v28, v11

    move/from16 v4, v25

    const/4 v15, 0x4

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v3    # "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-ge v14, v15, :cond_61c

    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    goto :goto_61e

    :cond_61c
    sget-object v0, Landroid/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Landroid/icu/text/TimeZoneFormat$Style;

    .line 3210
    .restart local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    :goto_61e
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v9, v7}, Landroid/icu/text/TimeZoneFormat;->parse(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;

    move-result-object v1

    .line 3211
    .restart local v1    # "tz":Landroid/icu/util/TimeZone;
    if-eqz v1, :cond_630

    .line 3212
    invoke-virtual {v10, v1}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 3213
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 3215
    :cond_630
    not-int v2, v11

    return v2

    .line 3202
    .end local v0    # "style":Landroid/icu/text/TimeZoneFormat$Style;
    .end local v1    # "tz":Landroid/icu/util/TimeZone;
    .end local v3    # "value":I
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_632
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move v3, v6

    move/from16 v28, v11

    move/from16 v4, v25

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v3    # "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/16 v0, 0xa

    invoke-virtual {v10, v0}, Landroid/icu/util/Calendar;->getLeastMaximum(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-ne v3, v1, :cond_64a

    .line 3203
    const/4 v6, 0x0

    .end local v3    # "value":I
    .restart local v6    # "value":I
    goto :goto_64b

    .line 3202
    .end local v6    # "value":I
    .restart local v3    # "value":I
    :cond_64a
    move v6, v3

    .line 3205
    .end local v3    # "value":I
    .restart local v6    # "value":I
    :goto_64b
    invoke-virtual {v10, v0, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 3206
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3184
    .end local v4    # "field":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_653
    move-object/from16 v10, p8

    move v2, v3

    move-object/from16 p2, v5

    move v3, v6

    move/from16 v28, v11

    move/from16 v4, v25

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v3    # "value":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/4 v8, 0x0

    .line 3186
    .local v8, "newStart":I
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->ampmsNarrow:[Ljava/lang/String;

    if-eqz v0, :cond_679

    if-lt v14, v2, :cond_679

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_672

    goto :goto_679

    :cond_672
    move/from16 v29, v3

    move v15, v4

    move/from16 v16, v8

    move v8, v2

    goto :goto_69a

    .line 3187
    :cond_679
    :goto_679
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v5, v0, Landroid/icu/text/DateFormatSymbols;->ampms:[Ljava/lang/String;

    const/4 v6, 0x0

    const/16 v15, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v8

    move v8, v2

    .end local v8    # "newStart":I
    .restart local v16    # "newStart":I
    move v2, v11

    move/from16 v29, v3

    .end local v3    # "value":I
    .local v29, "value":I
    move v3, v15

    move v15, v4

    .end local v4    # "field":I
    .local v15, "field":I
    move-object v4, v5

    move-object v5, v6

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move v1, v0

    .end local v16    # "newStart":I
    .local v1, "newStart":I
    if-lez v0, :cond_698

    .line 3188
    return v1

    .line 3187
    :cond_698
    move/from16 v16, v1

    .line 3192
    .end local v1    # "newStart":I
    .restart local v16    # "newStart":I
    :goto_69a
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->ampmsNarrow:[Ljava/lang/String;

    if-eqz v0, :cond_6c1

    if-ge v14, v8, :cond_6aa

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_6c1

    .line 3193
    :cond_6aa
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->ampmsNarrow:[Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v3, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_6c1

    .line 3194
    return v16

    .line 3198
    :cond_6c1
    not-int v0, v11

    return v0

    .line 2963
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v15    # "field":I
    .end local v16    # "newStart":I
    .end local v28    # "patternCharIndex":I
    .end local v29    # "value":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .local v8, "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_6c3
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v29, v6

    move/from16 v28, v11

    move/from16 v5, v25

    const/4 v15, 0x4

    move v6, v4

    move v11, v7

    move-object v7, v9

    move v4, v2

    move-object v9, v8

    move v8, v3

    .line 3128
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .local v5, "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local v29    # "value":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    :goto_6d4
    const/16 v16, 0x0

    .line 3129
    .restart local v16    # "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_6e6

    if-ne v14, v15, :cond_6e1

    goto :goto_6e6

    :cond_6e1
    move v8, v4

    move/from16 v25, v5

    move v15, v6

    goto :goto_705

    .line 3130
    :cond_6e6
    :goto_6e6
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v15, v0, Landroid/icu/text/DateFormatSymbols;->weekdays:[Ljava/lang/String;

    const/16 v18, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v8, v4

    move-object v4, v15

    move v15, v5

    .end local v5    # "field":I
    .restart local v15    # "field":I
    move-object/from16 v5, v18

    move/from16 v25, v15

    move v15, v6

    .end local v15    # "field":I
    .restart local v25    # "field":I
    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_705

    .line 3131
    return v16

    .line 3134
    :cond_705
    :goto_705
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_70f

    if-ne v14, v8, :cond_725

    .line 3135
    :cond_70f
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->shortWeekdays:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_725

    .line 3136
    return v16

    .line 3139
    :cond_725
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_72f

    if-ne v14, v15, :cond_74b

    .line 3140
    :cond_72f
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shorterWeekdays:[Ljava/lang/String;

    if-eqz v0, :cond_74b

    .line 3141
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->shorterWeekdays:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_74b

    .line 3142
    return v16

    .line 3146
    :cond_74b
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_756

    const/4 v0, 0x5

    if-ne v14, v0, :cond_772

    .line 3147
    :cond_756
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->narrowWeekdays:[Ljava/lang/String;

    if-eqz v0, :cond_772

    .line 3148
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->narrowWeekdays:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    move/from16 v16, v0

    if-lez v0, :cond_772

    .line 3149
    return v16

    .line 3153
    :cond_772
    return v16

    .line 3102
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v16    # "newStart":I
    .end local v28    # "patternCharIndex":I
    .end local v29    # "value":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v5, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v6    # "value":I
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_773
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v29, v6

    move/from16 v28, v11

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v6    # "value":I
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local v29    # "value":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    invoke-static {v13, v11, v0}, Landroid/icu/text/SimpleDateFormat;->countDigits(Ljava/lang/String;II)I

    move-result v0

    .line 3103
    .local v0, "i":I
    if-ge v0, v8, :cond_792

    move/from16 v6, v29

    .line 3104
    .end local v29    # "value":I
    .restart local v6    # "value":I
    :goto_78b
    if-ge v0, v8, :cond_79d

    .line 3105
    mul-int/lit8 v6, v6, 0xa

    .line 3106
    add-int/lit8 v0, v0, 0x1

    goto :goto_78b

    .line 3109
    .end local v6    # "value":I
    .restart local v29    # "value":I
    :cond_792
    const/4 v1, 0x1

    .line 3110
    .local v1, "a":I
    :goto_793
    if-le v0, v8, :cond_79a

    .line 3111
    mul-int/lit8 v1, v1, 0xa

    .line 3112
    add-int/lit8 v0, v0, -0x1

    goto :goto_793

    .line 3114
    :cond_79a
    move/from16 v6, v29

    .end local v29    # "value":I
    .restart local v6    # "value":I
    div-int/2addr v6, v1

    .line 3116
    .end local v1    # "a":I
    :cond_79d
    const/16 v1, 0xe

    invoke-virtual {v10, v1, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 3117
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    return v1

    .line 3095
    .end local v0    # "i":I
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_7a7
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move/from16 v28, v11

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    const/16 v0, 0xb

    invoke-virtual {v10, v0}, Landroid/icu/util/Calendar;->getMaximum(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-ne v6, v1, :cond_7bb

    .line 3096
    const/4 v6, 0x0

    .line 3098
    :cond_7bb
    invoke-virtual {v10, v0, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 3099
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 3039
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v28    # "patternCharIndex":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .restart local v8    # "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    :pswitch_7c3
    move-object/from16 v10, p8

    move v15, v4

    move-object/from16 p2, v5

    move/from16 v28, v11

    move/from16 v4, v25

    const/4 v3, 0x4

    const/4 v5, 0x2

    move v11, v7

    move-object v7, v9

    move-object v9, v8

    move v8, v2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v8    # "pos":Ljava/text/ParsePosition;
    .end local v25    # "field":I
    .restart local v4    # "field":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v28    # "patternCharIndex":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-le v14, v5, :cond_8f6

    if-eqz v17, :cond_7e7

    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_NUMERIC:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_7e7

    move/from16 v30, v4

    move v7, v5

    move/from16 v31, v6

    move/from16 v8, v28

    goto/16 :goto_8fd

    .line 3062
    :cond_7e7
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    if-eqz v0, :cond_7f7

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_7f7

    const/4 v0, 0x1

    goto :goto_7f8

    :cond_7f7
    const/4 v0, 0x0

    :goto_7f8
    move v15, v0

    .line 3064
    .local v15, "haveMonthPat":Z
    const/16 v20, 0x0

    .line 3065
    .local v20, "newStart":I
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-eqz v0, :cond_849

    if-lt v14, v8, :cond_849

    if-gt v14, v3, :cond_849

    if-nez v15, :cond_849

    .line 3066
    move/from16 v2, v28

    .end local v28    # "patternCharIndex":I
    .local v2, "patternCharIndex":I
    if-ne v2, v5, :cond_82d

    .line 3067
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v0, Landroid/icu/text/DateFormatSymbols;->months:[Ljava/lang/String;

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortMonths:[Ljava/lang/String;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    move-object/from16 v22, v1

    move-object/from16 v1, p1

    move v8, v2

    .end local v2    # "patternCharIndex":I
    .local v8, "patternCharIndex":I
    move v2, v11

    move v7, v3

    move-object/from16 v3, v22

    move/from16 v30, v4

    .end local v4    # "field":I
    .local v30, "field":I
    move-object/from16 v4, v21

    move-object/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchAlphaMonthStrings(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    goto :goto_844

    .line 3068
    .end local v8    # "patternCharIndex":I
    .end local v30    # "field":I
    .restart local v2    # "patternCharIndex":I
    .restart local v4    # "field":I
    :cond_82d
    move v8, v2

    move v7, v3

    move/from16 v30, v4

    .end local v2    # "patternCharIndex":I
    .end local v4    # "field":I
    .restart local v8    # "patternCharIndex":I
    .restart local v30    # "field":I
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/DateFormatSymbols;->standaloneMonths:[Ljava/lang/String;

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortMonths:[Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->matchAlphaMonthStrings(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    :goto_844
    move/from16 v20, v0

    .line 3069
    if-lez v20, :cond_84e

    .line 3070
    return v20

    .line 3065
    .end local v8    # "patternCharIndex":I
    .end local v30    # "field":I
    .restart local v4    # "field":I
    .restart local v28    # "patternCharIndex":I
    :cond_849
    move v7, v3

    move/from16 v30, v4

    move/from16 v8, v28

    .line 3073
    .end local v4    # "field":I
    .end local v28    # "patternCharIndex":I
    .restart local v8    # "patternCharIndex":I
    .restart local v30    # "field":I
    :cond_84e
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    const/16 v21, 0x0

    if-nez v0, :cond_85f

    if-ne v14, v7, :cond_85b

    goto :goto_85f

    :cond_85b
    move/from16 v31, v6

    const/4 v7, 0x2

    goto :goto_8ab

    .line 3074
    :cond_85f
    :goto_85f
    const/4 v5, 0x2

    if-ne v8, v5, :cond_886

    .line 3075
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->months:[Ljava/lang/String;

    .line 3076
    if-eqz v15, :cond_872

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    move-object/from16 v16, v0

    goto :goto_874

    :cond_872
    move-object/from16 v16, v21

    .line 3075
    :goto_874
    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v7, v5

    move-object/from16 v5, v16

    move/from16 v31, v6

    .end local v6    # "value":I
    .local v31, "value":I
    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    goto :goto_8a6

    .line 3077
    .end local v31    # "value":I
    .restart local v6    # "value":I
    :cond_886
    move v7, v5

    move/from16 v31, v6

    .end local v6    # "value":I
    .restart local v31    # "value":I
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneMonths:[Ljava/lang/String;

    .line 3078
    if-eqz v15, :cond_898

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    move-object v5, v0

    goto :goto_89a

    :cond_898
    move-object/from16 v5, v21

    .line 3077
    :goto_89a
    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    :goto_8a6
    move/from16 v20, v0

    .line 3079
    if-lez v20, :cond_8ab

    .line 3080
    return v20

    .line 3084
    :cond_8ab
    :goto_8ab
    sget-object v0, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_MULTIPLE_PATTERNS_FOR_MATCH:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v12, v0}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v0

    if-nez v0, :cond_8b8

    const/4 v0, 0x3

    if-ne v14, v0, :cond_8b7

    goto :goto_8b8

    .line 3091
    :cond_8b7
    return v20

    .line 3085
    :cond_8b8
    :goto_8b8
    if-ne v8, v7, :cond_8d8

    .line 3086
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->shortMonths:[Ljava/lang/String;

    .line 3087
    if-eqz v15, :cond_8c9

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    move-object v5, v0

    goto :goto_8cb

    :cond_8c9
    move-object/from16 v5, v21

    .line 3086
    :goto_8cb
    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    goto :goto_8f5

    .line 3088
    :cond_8d8
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortMonths:[Ljava/lang/String;

    .line 3089
    if-eqz v15, :cond_8e7

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    move-object v5, v0

    goto :goto_8e9

    :cond_8e7
    move-object/from16 v5, v21

    .line 3088
    :goto_8e9
    const/4 v3, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    .line 3085
    :goto_8f5
    return v0

    .line 3039
    .end local v8    # "patternCharIndex":I
    .end local v15    # "haveMonthPat":Z
    .end local v20    # "newStart":I
    .end local v30    # "field":I
    .end local v31    # "value":I
    .restart local v4    # "field":I
    .restart local v6    # "value":I
    .restart local v28    # "patternCharIndex":I
    :cond_8f6
    move/from16 v30, v4

    move v7, v5

    move/from16 v31, v6

    move/from16 v8, v28

    .line 3044
    .end local v4    # "field":I
    .end local v6    # "value":I
    .end local v28    # "patternCharIndex":I
    .restart local v8    # "patternCharIndex":I
    .restart local v30    # "field":I
    .restart local v31    # "value":I
    :goto_8fd
    move/from16 v6, v31

    .end local v31    # "value":I
    .restart local v6    # "value":I
    add-int/lit8 v0, v6, -0x1

    invoke-virtual {v10, v7, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 3049
    invoke-virtual/range {p8 .. p8}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hebrew"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_929

    if-lt v6, v15, :cond_929

    .line 3050
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/icu/util/Calendar;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_927

    .line 3051
    invoke-virtual {v10, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Landroid/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v0

    if-nez v0, :cond_929

    .line 3052
    invoke-virtual {v10, v7, v6}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_929

    .line 3055
    :cond_927
    sput-boolean v0, Landroid/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    .line 3058
    :cond_929
    :goto_929
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 2999
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v30    # "field":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .local v8, "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_92e
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move-object v9, v8

    move v8, v11

    move/from16 v30, v25

    move v11, v7

    const/4 v7, 0x2

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v25    # "field":I
    .local v8, "patternCharIndex":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v30    # "field":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-eqz v0, :cond_957

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    const-string v1, "hebr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_950

    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    const-string v1, "y=hebr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_957

    :cond_950
    const/16 v0, 0x3e8

    if-ge v6, v0, :cond_957

    .line 3000
    add-int/lit16 v6, v6, 0x1388

    goto :goto_984

    .line 3001
    :cond_957
    if-ne v14, v7, :cond_984

    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    invoke-static {v13, v11, v0}, Landroid/icu/text/SimpleDateFormat;->countDigits(Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v7, :cond_984

    invoke-virtual/range {p8 .. p8}, Landroid/icu/util/Calendar;->haveDefaultCentury()Z

    move-result v0

    if-eqz v0, :cond_984

    .line 3010
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v0

    const/16 v1, 0x64

    rem-int/2addr v0, v1

    .line 3011
    .local v0, "ambiguousTwoDigitYear":I
    if-ne v6, v0, :cond_974

    const/4 v2, 0x1

    goto :goto_975

    :cond_974
    const/4 v2, 0x0

    :goto_975
    const/4 v3, 0x0

    aput-boolean v2, p7, v3

    .line 3012
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v2

    div-int/2addr v2, v1

    mul-int/2addr v2, v1

    .line 3013
    if-ge v6, v0, :cond_981

    goto :goto_982

    :cond_981
    const/4 v1, 0x0

    :goto_982
    add-int/2addr v2, v1

    add-int/2addr v6, v2

    .line 3015
    .end local v0    # "ambiguousTwoDigitYear":I
    :cond_984
    :goto_984
    move/from16 v15, v30

    .end local v30    # "field":I
    .local v15, "field":I
    invoke-virtual {v10, v15, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 3018
    sget-boolean v0, Landroid/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    if-eqz v0, :cond_99a

    .line 3019
    invoke-static {v6}, Landroid/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v0

    if-nez v0, :cond_997

    .line 3020
    const/4 v1, 0x1

    invoke-virtual {v10, v7, v1}, Landroid/icu/util/Calendar;->add(II)V

    .line 3022
    :cond_997
    const/4 v2, 0x0

    sput-boolean v2, Landroid/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    .line 3024
    :cond_99a
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 2966
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v15    # "field":I
    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v7    # "start":I
    .local v8, "pos":Ljava/text/ParsePosition;
    .local v11, "patternCharIndex":I
    .restart local v25    # "field":I
    :pswitch_99f
    move-object/from16 v10, p8

    move-object/from16 p2, v5

    move-object v9, v8

    move v8, v11

    move/from16 v15, v25

    const/4 v2, 0x0

    move v11, v7

    .end local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .end local v25    # "field":I
    .local v8, "patternCharIndex":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .local v11, "start":I
    .restart local v15    # "field":I
    .restart local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    if-eqz v19, :cond_9b3

    .line 2969
    invoke-virtual {v10, v2, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 2970
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 2972
    :cond_9b3
    const/4 v7, 0x0

    .line 2973
    .local v7, "ps":I
    const/4 v0, 0x5

    if-ne v14, v0, :cond_9cb

    .line 2974
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->narrowEras:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move/from16 v16, v6

    .end local v6    # "value":I
    .local v16, "value":I
    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    .end local v7    # "ps":I
    .local v0, "ps":I
    goto :goto_9f3

    .line 2975
    .end local v0    # "ps":I
    .end local v16    # "value":I
    .restart local v6    # "value":I
    .restart local v7    # "ps":I
    :cond_9cb
    move/from16 v16, v6

    .end local v6    # "value":I
    .restart local v16    # "value":I
    const/4 v0, 0x4

    if-ne v14, v0, :cond_9e2

    .line 2976
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->eraNames:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    .end local v7    # "ps":I
    .restart local v0    # "ps":I
    goto :goto_9f3

    .line 2978
    .end local v0    # "ps":I
    .restart local v7    # "ps":I
    :cond_9e2
    iget-object v0, v12, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v0, Landroid/icu/text/DateFormatSymbols;->eras:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    .line 2984
    .end local v7    # "ps":I
    .restart local v0    # "ps":I
    :goto_9f3
    not-int v1, v11

    if-ne v0, v1, :cond_9f8

    .line 2985
    const/16 v0, -0x7d00

    .line 2987
    :cond_9f8
    return v0

    .line 3501
    .end local v0    # "ps":I
    :cond_9f9
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move-object v3, v9

    move/from16 v4, p6

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    move/from16 v3, p6

    move-object v4, v10

    .end local v17    # "number":Ljava/lang/Number;
    .local v0, "number":Ljava/lang/Number;
    goto :goto_a15

    .line 3503
    .end local v0    # "number":Ljava/lang/Number;
    .restart local v17    # "number":Ljava/lang/Number;
    :cond_a0c
    move-object/from16 v5, p2

    move/from16 v3, p6

    move-object v4, v10

    .end local p2    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .restart local v5    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    invoke-direct {v12, v13, v9, v3, v5}, Landroid/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLandroid/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    .line 3505
    .end local v17    # "number":Ljava/lang/Number;
    .restart local v0    # "number":Ljava/lang/Number;
    :goto_a15
    if-eqz p5, :cond_a27

    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->isLenient()Z

    move-result v1

    if-nez v1, :cond_a27

    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int v7, v11, v14

    if-ge v1, v7, :cond_a27

    .line 3506
    neg-int v1, v11

    return v1

    .line 3508
    :cond_a27
    if-eqz v0, :cond_a41

    .line 3509
    const/16 v1, 0x22

    if-eq v8, v1, :cond_a35

    .line 3510
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v4, v15, v1}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_a3c

    .line 3512
    :cond_a35
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/icu/util/Calendar;->setRelatedYear(I)V

    .line 3514
    :goto_a3c
    invoke-virtual {v9}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    return v1

    .line 3516
    :cond_a41
    not-int v1, v11

    return v1

    .line 2902
    .end local v9    # "pos":Ljava/text/ParsePosition;
    .end local v11    # "start":I
    .end local v15    # "field":I
    .end local v16    # "value":I
    .local v0, "c":I
    .local v1, "field":I
    .local v3, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v5, "patternCharIndex":I
    .restart local v6    # "value":I
    .local v7, "start":I
    .local v8, "pos":Ljava/text/ParsePosition;
    .restart local v17    # "number":Ljava/lang/Number;
    :cond_a43
    move-object v9, v8

    move-object v4, v11

    const/4 v2, 0x0

    move v8, v5

    move v11, v7

    move-object v5, v3

    move v3, v15

    move v15, v1

    const/4 v1, 0x1

    .line 2905
    .end local v1    # "field":I
    .end local v3    # "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .end local v7    # "start":I
    .local v5, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    .local v8, "patternCharIndex":I
    .restart local v9    # "pos":Ljava/text/ParsePosition;
    .restart local v11    # "start":I
    .restart local v15    # "field":I
    invoke-static {v0}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v7

    add-int/2addr v7, v11

    .line 2906
    .end local v0    # "c":I
    .end local v11    # "start":I
    .restart local v7    # "start":I
    move-object/from16 v10, p9

    move-object v11, v4

    move v1, v15

    move/from16 v4, p3

    move v15, v3

    move-object v3, v5

    move v5, v8

    move-object v8, v9

    move-object/from16 v9, p10

    goto/16 :goto_55

    nop

    :pswitch_data_a60
    .packed-switch 0x0
        :pswitch_99f
        :pswitch_92e
        :pswitch_7c3
        :pswitch_14f
        :pswitch_7a7
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_773
        :pswitch_6c3
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_653
        :pswitch_632
        :pswitch_14f
        :pswitch_60a
        :pswitch_92e
        :pswitch_5dd
        :pswitch_14f
        :pswitch_14f
        :pswitch_14f
        :pswitch_5af
        :pswitch_587
        :pswitch_4f5
        :pswitch_7c3
        :pswitch_45e
        :pswitch_3c8
        :pswitch_39b
        :pswitch_34d
        :pswitch_326
        :pswitch_2f5
        :pswitch_2bb
        :pswitch_14f
        :pswitch_22d
        :pswitch_1bd
        :pswitch_166
    .end packed-switch

    :pswitch_data_ab0
    .packed-switch 0x1
        :pswitch_2d4
        :pswitch_2d1
        :pswitch_2ce
        :pswitch_2cb
    .end packed-switch

    :pswitch_data_abc
    .packed-switch 0x1
        :pswitch_30f
        :pswitch_30c
        :pswitch_309
        :pswitch_306
    .end packed-switch

    :pswitch_data_ac8
    .packed-switch 0x1
        :pswitch_3b1
        :pswitch_3ae
        :pswitch_3ab
    .end packed-switch
.end method

.method private greylist-max-o translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .param p1, "pat"    # Ljava/lang/String;
    .param p2, "from"    # Ljava/lang/String;
    .param p3, "to"    # Ljava/lang/String;

    .line 3621
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3622
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 3623
    .local v1, "inQuote":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_34

    .line 3624
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 3625
    .local v3, "c":C
    const/16 v4, 0x27

    if-eqz v1, :cond_19

    .line 3626
    if-ne v3, v4, :cond_2e

    .line 3627
    const/4 v1, 0x0

    goto :goto_2e

    .line 3629
    :cond_19
    if-ne v3, v4, :cond_1d

    .line 3630
    const/4 v1, 0x1

    goto :goto_2e

    .line 3631
    :cond_1d
    invoke-static {v3}, Landroid/icu/text/SimpleDateFormat;->isSyntaxChar(C)Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 3632
    invoke-virtual {p2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 3633
    .local v4, "ci":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_2e

    .line 3634
    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 3640
    .end local v4    # "ci":I
    :cond_2e
    :goto_2e
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3623
    .end local v3    # "c":C
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 3642
    .end local v2    # "i":I
    :cond_34
    if-nez v1, :cond_3b

    .line 3645
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 3643
    :cond_3b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unfinished quote in pattern"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private greylist-max-o tzFormat()Landroid/icu/text/TimeZoneFormat;
    .registers 2

    .line 860
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    if-nez v0, :cond_8

    .line 861
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    .line 863
    :cond_8
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    return-object v0
.end method

.method private whitelist writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 4
    .param p1, "stream"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3813
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_9

    .line 3816
    iget-wide v0, p0, Landroid/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Landroid/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    .line 3818
    :cond_9
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    .line 3819
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 3820
    sget-object v0, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    invoke-virtual {p0, v0}, Landroid/icu/text/SimpleDateFormat;->getContext(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/DisplayContext;->value()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 3821
    return-void
.end method


# virtual methods
.method public whitelist test-api applyLocalizedPattern(Ljava/lang/String;)V
    .registers 4
    .param p1, "pat"    # Ljava/lang/String;

    .line 3712
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->localPatternChars:Ljava/lang/String;

    const-string v1, "GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB"

    invoke-direct {p0, p1, v0, v1}, Landroid/icu/text/SimpleDateFormat;->translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    .line 3715
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/icu/text/SimpleDateFormat;->setLocale(Landroid/icu/util/ULocale;Landroid/icu/util/ULocale;)V

    .line 3716
    return-void
.end method

.method public whitelist test-api applyPattern(Ljava/lang/String;)V
    .registers 7
    .param p1, "pat"    # Ljava/lang/String;

    .line 3675
    iput-object p1, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    .line 3676
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->parsePattern()V

    .line 3678
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/icu/text/SimpleDateFormat;->setLocale(Landroid/icu/util/ULocale;Landroid/icu/util/ULocale;)V

    .line 3680
    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    .line 3684
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    if-eqz v1, :cond_9a

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "japanese"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9a

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    if-eqz v1, :cond_9a

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    .line 3685
    invoke-virtual {v1}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ja"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 3686
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    const-string v2, "y=jpanyear"

    if-eqz v1, :cond_48

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-boolean v1, p0, Landroid/icu/text/SimpleDateFormat;->hasHanYearChar:Z

    if-nez v1, :cond_48

    .line 3689
    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 3690
    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 3691
    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    goto :goto_9a

    .line 3692
    :cond_48
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-nez v0, :cond_9a

    iget-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->hasHanYearChar:Z

    if-eqz v0, :cond_9a

    .line 3695
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 3696
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 3697
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    const/16 v1, 0x79

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v3, "jpanyear"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3698
    new-instance v0, Landroid/icu/util/ULocale;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-virtual {v4}, Landroid/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "@numbers=jpanyear"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 3699
    .local v0, "ovrLoc":Landroid/icu/util/ULocale;
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/icu/text/NumberFormat;->createInstance(Landroid/icu/util/ULocale;I)Landroid/icu/text/NumberFormat;

    move-result-object v4

    .line 3700
    .local v4, "nf":Landroid/icu/text/NumberFormat;
    invoke-virtual {v4, v1}, Landroid/icu/text/NumberFormat;->setGroupingUsed(Z)V

    .line 3701
    iput-boolean v1, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 3702
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3703
    iput-object v2, p0, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    .line 3706
    .end local v0    # "ovrLoc":Landroid/icu/util/ULocale;
    .end local v4    # "nf":Landroid/icu/text/NumberFormat;
    :cond_9a
    :goto_9a
    return-void
.end method

.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 3

    .line 3775
    invoke-super {p0}, Landroid/icu/text/DateFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/SimpleDateFormat;

    .line 3776
    .local v0, "other":Landroid/icu/text/SimpleDateFormat;
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {v1}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateFormatSymbols;

    iput-object v1, v0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 3779
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    if-eqz v1, :cond_1a

    .line 3780
    const/16 v1, 0xa

    new-array v1, v1, [C

    iput-object v1, v0, Landroid/icu/text/SimpleDateFormat;->decimalBuf:[C

    .line 3782
    :cond_1a
    return-object v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "obj"    # Ljava/lang/Object;

    .line 3802
    invoke-super {p0, p1}, Landroid/icu/text/DateFormat;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 3803
    :cond_8
    move-object v0, p1

    check-cast v0, Landroid/icu/text/SimpleDateFormat;

    .line 3804
    .local v0, "that":Landroid/icu/text/SimpleDateFormat;
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    iget-object v3, v0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v3, v0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 3805
    invoke-virtual {v2, v3}, Landroid/icu/text/DateFormatSymbols;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const/4 v1, 0x1

    goto :goto_22

    :cond_21
    nop

    .line 3804
    :goto_22
    return v1
.end method

.method public whitelist test-api format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 5
    .param p1, "cal"    # Landroid/icu/util/Calendar;
    .param p2, "toAppendTo"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;

    .line 1001
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method blacklist format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 12
    .param p1, "cal"    # Landroid/icu/util/Calendar;
    .param p2, "toAppendTo"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/util/Calendar;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 1006
    .local p4, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    const/4 v0, 0x0

    .line 1007
    .local v0, "backupTZ":Landroid/icu/util/TimeZone;
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    if-eq p1, v1, :cond_2f

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v2}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 1011
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 1012
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v0

    .line 1013
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {p1}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 1014
    iget-object p1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    .line 1016
    :cond_2f
    sget-object v1, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    invoke-virtual {p0, v1}, Landroid/icu/text/SimpleDateFormat;->getContext(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Landroid/icu/text/DisplayContext;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 1017
    .local v1, "result":Ljava/lang/StringBuffer;
    if-eqz v0, :cond_45

    .line 1019
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v2, v0}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 1021
    :cond_45
    return-object v1
.end method

.method public whitelist test-api formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .registers 12
    .param p1, "obj"    # Ljava/lang/Object;

    .line 3880
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    .line 3881
    .local v0, "cal":Landroid/icu/util/Calendar;
    instance-of v1, p1, Landroid/icu/util/Calendar;

    if-eqz v1, :cond_a

    .line 3882
    move-object v0, p1

    check-cast v0, Landroid/icu/util/Calendar;

    goto :goto_27

    .line 3883
    :cond_a
    instance-of v1, p1, Ljava/util/Date;

    if-eqz v1, :cond_17

    .line 3884
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    move-object v2, p1

    check-cast v2, Ljava/util/Date;

    invoke-virtual {v1, v2}, Landroid/icu/util/Calendar;->setTime(Ljava/util/Date;)V

    goto :goto_27

    .line 3885
    :cond_17
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_70

    .line 3886
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    move-object v2, p1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3890
    :goto_27
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    .line 3891
    .local v7, "toAppendTo":Ljava/lang/StringBuffer;
    new-instance v8, Ljava/text/FieldPosition;

    const/4 v1, 0x0

    invoke-direct {v8, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 3892
    .local v8, "pos":Ljava/text/FieldPosition;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3893
    .local v1, "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    sget-object v2, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    invoke-virtual {p0, v2}, Landroid/icu/text/SimpleDateFormat;->getContext(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;

    move-result-object v6

    move-object v4, p0

    move-object v5, v0

    move-object v9, v1

    invoke-direct/range {v4 .. v9}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Landroid/icu/text/DisplayContext;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 3895
    new-instance v2, Ljava/text/AttributedString;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 3898
    .local v2, "as":Ljava/text/AttributedString;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_4d
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6b

    .line 3899
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/text/FieldPosition;

    .line 3900
    .local v4, "fp":Ljava/text/FieldPosition;
    invoke-virtual {v4}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v5

    .line 3901
    .local v5, "attribute":Ljava/text/Format$Field;
    invoke-virtual {v4}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v6

    invoke-virtual {v4}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v9

    invoke-virtual {v2, v5, v5, v6, v9}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;II)V

    .line 3898
    .end local v4    # "fp":Ljava/text/FieldPosition;
    .end local v5    # "attribute":Ljava/text/Format$Field;
    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    .line 3904
    .end local v3    # "i":I
    :cond_6b
    invoke-virtual {v2}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object v3

    return-object v3

    .line 3888
    .end local v1    # "attributes":Ljava/util/List;, "Ljava/util/List<Ljava/text/FieldPosition;>;"
    .end local v2    # "as":Ljava/text/AttributedString;
    .end local v7    # "toAppendTo":Ljava/lang/StringBuffer;
    .end local v8    # "pos":Ljava/text/FieldPosition;
    :cond_70
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Cannot format given Object as a Date"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist test-api get2DigitYearStart()Ljava/util/Date;
    .registers 2

    .line 965
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->getDefaultCenturyStart()Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getDateFormatSymbols()Landroid/icu/text/DateFormatSymbols;
    .registers 2

    .line 3725
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {v0}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateFormatSymbols;

    return-object v0
.end method

.method greylist-max-o getLocale()Landroid/icu/util/ULocale;
    .registers 2

    .line 3915
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    return-object v0
.end method

.method public whitelist test-api getNumberFormat(C)Landroid/icu/text/NumberFormat;
    .registers 5
    .param p1, "field"    # C

    .line 4272
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    .line 4273
    .local v0, "ovrField":Ljava/lang/Character;
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    if-eqz v1, :cond_25

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 4274
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4275
    .local v1, "nsName":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/text/NumberFormat;

    .line 4276
    .local v2, "nf":Landroid/icu/text/NumberFormat;
    return-object v2

    .line 4278
    .end local v1    # "nsName":Ljava/lang/String;
    .end local v2    # "nf":Landroid/icu/text/NumberFormat;
    :cond_25
    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    return-object v1
.end method

.method protected whitelist test-api getSymbols()Landroid/icu/text/DateFormatSymbols;
    .registers 2

    .line 3741
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    return-object v0
.end method

.method public whitelist test-api getTimeZoneFormat()Landroid/icu/text/TimeZoneFormat;
    .registers 2

    .line 3752
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/TimeZoneFormat;->freeze()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 3792
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final greylist-max-o intervalFormatByAlgorithm(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 27
    .param p1, "fromCalendar"    # Landroid/icu/util/Calendar;
    .param p2, "toCalendar"    # Landroid/icu/util/Calendar;
    .param p3, "appendTo"    # Ljava/lang/StringBuffer;
    .param p4, "pos"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4011
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    invoke-virtual/range {p1 .. p2}, Landroid/icu/util/Calendar;->isEquivalentTo(Landroid/icu/util/Calendar;)Z

    move-result v0

    if-eqz v0, :cond_1e4

    .line 4015
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v10

    .line 4016
    .local v10, "items":[Ljava/lang/Object;
    const/4 v1, -0x1

    .line 4017
    .local v1, "diffBegin":I
    const/4 v2, -0x1

    .line 4022
    .local v2, "diffEnd":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_17
    :try_start_17
    array-length v3, v10
    :try_end_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_18} :catch_1d8

    if-ge v0, v3, :cond_29

    .line 4023
    :try_start_1a
    invoke-direct {v11, v12, v13, v10, v0}, Landroid/icu/text/SimpleDateFormat;->diffCalFieldValue(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;[Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 4024
    move v1, v0

    .line 4025
    goto :goto_29

    .line 4022
    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 4041
    .end local v0    # "i":I
    :catch_25
    move-exception v0

    move-object v13, v10

    goto/16 :goto_1da

    .line 4029
    :cond_29
    :goto_29
    const/4 v0, -0x1

    if-ne v1, v0, :cond_31

    .line 4031
    invoke-virtual {v11, v12, v14, v15}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object v0
    :try_end_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_30} :catch_25

    return-object v0

    .line 4035
    :cond_31
    :try_start_31
    array-length v3, v10
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_32} :catch_1d8

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_34
    if-lt v3, v1, :cond_41

    .line 4036
    :try_start_36
    invoke-direct {v11, v12, v13, v10, v3}, Landroid/icu/text/SimpleDateFormat;->diffCalFieldValue(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;[Ljava/lang/Object;I)Z

    move-result v4
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_36 .. :try_end_3a} :catch_25

    if-eqz v4, :cond_3e

    .line 4037
    move v2, v3

    .line 4038
    goto :goto_41

    .line 4035
    :cond_3e
    add-int/lit8 v3, v3, -0x1

    goto :goto_34

    .line 4043
    .end local v3    # "i":I
    :cond_41
    :goto_41
    nop

    .line 4046
    const-string v9, " \u2013 "

    if-nez v1, :cond_55

    array-length v3, v10

    add-int/lit8 v3, v3, -0x1

    if-ne v2, v3, :cond_55

    .line 4047
    invoke-virtual {v11, v12, v14, v15}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 4048
    invoke-virtual {v14, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4049
    invoke-virtual {v11, v13, v14, v15}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 4050
    return-object v14

    .line 4055
    :cond_55
    const/16 v3, 0x3e8

    .line 4056
    .local v3, "highestLevel":I
    move v4, v1

    move v8, v3

    .end local v3    # "highestLevel":I
    .local v4, "i":I
    .local v8, "highestLevel":I
    :goto_59
    if-gt v4, v2, :cond_a0

    .line 4057
    aget-object v3, v10, v4

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_62

    .line 4058
    goto :goto_72

    .line 4060
    :cond_62
    aget-object v3, v10, v4

    check-cast v3, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 4061
    .local v3, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-char v5, v3, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    .line 4062
    .local v5, "ch":C
    invoke-static {v5}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v6

    .line 4063
    .local v6, "patternCharIndex":I
    if-eq v6, v0, :cond_75

    .line 4069
    if-ge v6, v8, :cond_72

    .line 4070
    move v7, v6

    move v8, v7

    .line 4056
    .end local v3    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v5    # "ch":C
    .end local v6    # "patternCharIndex":I
    :cond_72
    :goto_72
    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    .line 4064
    .restart local v3    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v5    # "ch":C
    .restart local v6    # "patternCharIndex":I
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Illegal pattern character \'"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "\' in \""

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v11, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v9, 0x22

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4078
    .end local v3    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v4    # "i":I
    .end local v5    # "ch":C
    .end local v6    # "patternCharIndex":I
    :cond_a0
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_a1
    if-ge v0, v1, :cond_b6

    .line 4079
    :try_start_a3
    invoke-direct {v11, v10, v0, v8}, Landroid/icu/text/SimpleDateFormat;->lowerLevel([Ljava/lang/Object;II)Z

    move-result v3
    :try_end_a7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a3 .. :try_end_a7} :catch_b0

    if-eqz v3, :cond_ad

    .line 4080
    move v1, v0

    .line 4081
    move/from16 v16, v1

    goto :goto_b8

    .line 4078
    :cond_ad
    add-int/lit8 v0, v0, 0x1

    goto :goto_a1

    .line 4092
    .end local v0    # "i":I
    :catch_b0
    move-exception v0

    move/from16 v21, v8

    move-object v13, v10

    goto/16 :goto_1ce

    .line 4078
    .restart local v0    # "i":I
    :cond_b6
    move/from16 v16, v1

    .line 4086
    .end local v0    # "i":I
    .end local v1    # "diffBegin":I
    .local v16, "diffBegin":I
    :goto_b8
    :try_start_b8
    array-length v0, v10
    :try_end_b9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b8 .. :try_end_b9} :catch_1c8

    add-int/lit8 v0, v0, -0x1

    .restart local v0    # "i":I
    :goto_bb
    if-le v0, v2, :cond_d0

    .line 4087
    :try_start_bd
    invoke-direct {v11, v10, v0, v8}, Landroid/icu/text/SimpleDateFormat;->lowerLevel([Ljava/lang/Object;II)Z

    move-result v1
    :try_end_c1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_bd .. :try_end_c1} :catch_c8

    if-eqz v1, :cond_c5

    .line 4088
    move v2, v0

    .line 4089
    goto :goto_d1

    .line 4086
    :cond_c5
    add-int/lit8 v0, v0, -0x1

    goto :goto_bb

    .line 4092
    .end local v0    # "i":I
    :catch_c8
    move-exception v0

    move/from16 v21, v8

    move-object v13, v10

    move/from16 v1, v16

    goto/16 :goto_1ce

    .line 4086
    .restart local v0    # "i":I
    :cond_d0
    move v0, v2

    .line 4094
    .end local v2    # "diffEnd":I
    .local v0, "diffEnd":I
    :goto_d1
    nop

    .line 4098
    if-nez v16, :cond_e3

    array-length v1, v10

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_e3

    .line 4099
    invoke-virtual {v11, v12, v14, v15}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 4100
    invoke-virtual {v14, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4101
    invoke-virtual {v11, v13, v14, v15}, Landroid/icu/text/SimpleDateFormat;->format(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 4102
    return-object v14

    .line 4108
    :cond_e3
    const/4 v1, 0x0

    invoke-virtual {v15, v1}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 4109
    invoke-virtual {v15, v1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 4110
    sget-object v1, Landroid/icu/text/DisplayContext$Type;->CAPITALIZATION:Landroid/icu/text/DisplayContext$Type;

    invoke-virtual {v11, v1}, Landroid/icu/text/SimpleDateFormat;->getContext(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;

    move-result-object v17

    .line 4113
    .local v17, "capSetting":Landroid/icu/text/DisplayContext;
    const/4 v1, 0x0

    move v7, v1

    .local v7, "i":I
    :goto_f2
    if-gt v7, v0, :cond_16a

    .line 4114
    aget-object v1, v10, v7

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_10a

    .line 4115
    aget-object v1, v10, v7

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move/from16 v19, v0

    move/from16 v20, v7

    move/from16 v21, v8

    move-object v12, v9

    move-object v13, v10

    goto :goto_15d

    .line 4117
    :cond_10a
    aget-object v1, v10, v7

    move-object v6, v1

    check-cast v6, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 4118
    .local v6, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-boolean v1, v11, Landroid/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v1, :cond_139

    .line 4119
    iget-char v3, v6, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v4, v6, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    iget-char v2, v6, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v1, p0

    move/from16 v18, v2

    move-object/from16 v2, p3

    move/from16 v19, v0

    move-object v0, v6

    .end local v6    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v0, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v19, "diffEnd":I
    move v6, v7

    move/from16 v20, v7

    .end local v7    # "i":I
    .local v20, "i":I
    move-object/from16 v7, v17

    move/from16 v21, v8

    .end local v8    # "highestLevel":I
    .local v21, "highestLevel":I
    move-object/from16 v8, p4

    move-object v12, v9

    move/from16 v9, v18

    move-object v13, v10

    .end local v10    # "items":[Ljava/lang/Object;
    .local v13, "items":[Ljava/lang/Object;
    move-object/from16 v10, p1

    invoke-virtual/range {v1 .. v10}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    goto :goto_15d

    .line 4122
    .end local v13    # "items":[Ljava/lang/Object;
    .end local v19    # "diffEnd":I
    .end local v20    # "i":I
    .end local v21    # "highestLevel":I
    .local v0, "diffEnd":I
    .restart local v6    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v7    # "i":I
    .restart local v8    # "highestLevel":I
    .restart local v10    # "items":[Ljava/lang/Object;
    :cond_139
    move/from16 v19, v0

    move-object v0, v6

    move/from16 v20, v7

    move/from16 v21, v8

    move-object v12, v9

    move-object v13, v10

    .end local v6    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v7    # "i":I
    .end local v8    # "highestLevel":I
    .end local v10    # "items":[Ljava/lang/Object;
    .local v0, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v13    # "items":[Ljava/lang/Object;
    .restart local v19    # "diffEnd":I
    .restart local v20    # "i":I
    .restart local v21    # "highestLevel":I
    iget-char v2, v0, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v0, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    iget-char v8, v0, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v1, p0

    move/from16 v5, v20

    move-object/from16 v6, v17

    move-object/from16 v7, p4

    move-object/from16 v9, p1

    invoke-virtual/range {v1 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4113
    .end local v0    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    :goto_15d
    add-int/lit8 v7, v20, 0x1

    move-object v9, v12

    move-object v10, v13

    move/from16 v0, v19

    move/from16 v8, v21

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    .end local v20    # "i":I
    .restart local v7    # "i":I
    goto :goto_f2

    .end local v13    # "items":[Ljava/lang/Object;
    .end local v19    # "diffEnd":I
    .end local v21    # "highestLevel":I
    .local v0, "diffEnd":I
    .restart local v8    # "highestLevel":I
    .restart local v10    # "items":[Ljava/lang/Object;
    :cond_16a
    move/from16 v19, v0

    move/from16 v20, v7

    move/from16 v21, v8

    move-object v12, v9

    move-object v13, v10

    .line 4128
    .end local v0    # "diffEnd":I
    .end local v7    # "i":I
    .end local v8    # "highestLevel":I
    .end local v10    # "items":[Ljava/lang/Object;
    .restart local v13    # "items":[Ljava/lang/Object;
    .restart local v19    # "diffEnd":I
    .restart local v21    # "highestLevel":I
    invoke-virtual {v14, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4131
    move/from16 v0, v16

    .local v0, "i":I
    :goto_177
    array-length v1, v13

    if-ge v0, v1, :cond_1c7

    .line 4132
    aget-object v1, v13, v0

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_188

    .line 4133
    aget-object v1, v13, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1c4

    .line 4135
    :cond_188
    aget-object v1, v13, v0

    move-object v12, v1

    check-cast v12, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 4136
    .local v12, "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-boolean v1, v11, Landroid/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v1, :cond_1aa

    .line 4137
    iget-char v3, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v4, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    iget-char v9, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move v6, v0

    move-object/from16 v7, v17

    move-object/from16 v8, p4

    move-object/from16 v10, p2

    invoke-virtual/range {v1 .. v10}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    goto :goto_1c4

    .line 4140
    :cond_1aa
    iget-char v2, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    iget-char v8, v12, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    move-object/from16 v1, p0

    move v5, v0

    move-object/from16 v6, v17

    move-object/from16 v7, p4

    move-object/from16 v9, p2

    invoke-virtual/range {v1 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4131
    .end local v12    # "item":Landroid/icu/text/SimpleDateFormat$PatternItem;
    :goto_1c4
    add-int/lit8 v0, v0, 0x1

    goto :goto_177

    .line 4145
    .end local v0    # "i":I
    :cond_1c7
    return-object v14

    .line 4092
    .end local v13    # "items":[Ljava/lang/Object;
    .end local v17    # "capSetting":Landroid/icu/text/DisplayContext;
    .end local v19    # "diffEnd":I
    .end local v21    # "highestLevel":I
    .restart local v2    # "diffEnd":I
    .restart local v8    # "highestLevel":I
    .restart local v10    # "items":[Ljava/lang/Object;
    :catch_1c8
    move-exception v0

    move/from16 v21, v8

    move-object v13, v10

    move/from16 v1, v16

    .line 4093
    .end local v8    # "highestLevel":I
    .end local v10    # "items":[Ljava/lang/Object;
    .end local v16    # "diffBegin":I
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    .restart local v1    # "diffBegin":I
    .restart local v13    # "items":[Ljava/lang/Object;
    .restart local v21    # "highestLevel":I
    :goto_1ce
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 4041
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v13    # "items":[Ljava/lang/Object;
    .end local v21    # "highestLevel":I
    .restart local v10    # "items":[Ljava/lang/Object;
    :catch_1d8
    move-exception v0

    move-object v13, v10

    .line 4042
    .end local v10    # "items":[Ljava/lang/Object;
    .restart local v0    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v13    # "items":[Ljava/lang/Object;
    :goto_1da
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 4012
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v1    # "diffBegin":I
    .end local v2    # "diffEnd":I
    .end local v13    # "items":[Ljava/lang/Object;
    :cond_1e4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "can not format on two different calendars"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o isFieldUnitIgnored(I)Z
    .registers 3
    .param p1, "field"    # I

    .line 3931
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/icu/text/SimpleDateFormat;->isFieldUnitIgnored(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method protected whitelist test-api matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I
    .registers 13
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "field"    # I
    .param p4, "data"    # [Ljava/lang/String;
    .param p5, "cal"    # Landroid/icu/util/Calendar;

    .line 2748
    const/4 v0, 0x0

    .line 2749
    .local v0, "i":I
    array-length v1, p4

    .line 2755
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "bestMatchLength":I
    const/4 v3, -0x1

    .line 2756
    .local v3, "bestMatch":I
    const/4 v4, 0x0

    .line 2757
    .local v4, "matchLength":I
    :goto_5
    if-ge v0, v1, :cond_1d

    .line 2758
    aget-object v5, p4, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    .line 2761
    .local v5, "length":I
    if-le v5, v2, :cond_1a

    aget-object v6, p4, v0

    .line 2762
    invoke-direct {p0, p1, p2, v6, v5}, Landroid/icu/text/SimpleDateFormat;->regionMatchesWithOptionalDot(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v6

    move v4, v6

    if-ltz v6, :cond_1a

    .line 2764
    move v3, v0

    .line 2765
    move v2, v4

    .line 2757
    .end local v5    # "length":I
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 2769
    :cond_1d
    if-ltz v3, :cond_27

    .line 2770
    mul-int/lit8 v5, v3, 0x3

    invoke-virtual {p5, p3, v5}, Landroid/icu/util/Calendar;->set(II)V

    .line 2771
    add-int v5, p2, v2

    return v5

    .line 2774
    :cond_27
    neg-int v5, p2

    return v5
.end method

.method protected whitelist test-api matchString(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I
    .registers 13
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "field"    # I
    .param p4, "data"    # [Ljava/lang/String;
    .param p5, "cal"    # Landroid/icu/util/Calendar;

    .line 2637
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Calendar;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api parse(Ljava/lang/String;Landroid/icu/util/Calendar;Ljava/text/ParsePosition;)V
    .registers 41
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "cal"    # Landroid/icu/util/Calendar;
    .param p3, "parsePos"    # Ljava/text/ParsePosition;

    .line 2047
    move-object/from16 v13, p0

    move-object/from16 v14, p3

    const/4 v0, 0x0

    .line 2048
    .local v0, "backupTZ":Landroid/icu/util/TimeZone;
    const/4 v1, 0x0

    .line 2049
    .local v1, "resultCal":Landroid/icu/util/Calendar;
    iget-object v2, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    move-object/from16 v3, p2

    if-eq v3, v2, :cond_3c

    invoke-virtual/range {p2 .. p2}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v4}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3c

    .line 2053
    iget-object v2, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual/range {p2 .. p2}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 2054
    iget-object v2, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v2}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v0

    .line 2055
    iget-object v2, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual/range {p2 .. p2}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2056
    move-object/from16 v1, p2

    .line 2057
    iget-object v2, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    move-object v12, v0

    move-object v11, v1

    move-object v15, v2

    .end local p2    # "cal":Landroid/icu/util/Calendar;
    .local v2, "cal":Landroid/icu/util/Calendar;
    goto :goto_3f

    .line 2060
    .end local v2    # "cal":Landroid/icu/util/Calendar;
    .restart local p2    # "cal":Landroid/icu/util/Calendar;
    :cond_3c
    move-object v12, v0

    move-object v11, v1

    move-object v15, v3

    .end local v0    # "backupTZ":Landroid/icu/util/TimeZone;
    .end local v1    # "resultCal":Landroid/icu/util/Calendar;
    .end local p2    # "cal":Landroid/icu/util/Calendar;
    .local v11, "resultCal":Landroid/icu/util/Calendar;
    .local v12, "backupTZ":Landroid/icu/util/TimeZone;
    .local v15, "cal":Landroid/icu/util/Calendar;
    :goto_3f
    invoke-virtual/range {p3 .. p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 2061
    .local v0, "pos":I
    const/4 v10, 0x0

    if-gez v0, :cond_4a

    .line 2062
    invoke-virtual {v14, v10}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2063
    return-void

    .line 2065
    :cond_4a
    move v9, v0

    .line 2070
    .local v9, "start":I
    new-instance v1, Landroid/icu/util/Output;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/icu/util/Output;-><init>(Ljava/lang/Object;)V

    move-object v8, v1

    .line 2072
    .local v8, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    new-instance v1, Landroid/icu/util/Output;

    sget-object v2, Landroid/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Landroid/icu/text/TimeZoneFormat$TimeType;

    invoke-direct {v1, v2}, Landroid/icu/util/Output;-><init>(Ljava/lang/Object;)V

    move-object v7, v1

    .line 2073
    .local v7, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    const/4 v6, 0x1

    new-array v1, v6, [Z

    aput-boolean v10, v1, v10

    move-object/from16 v16, v1

    .line 2076
    .local v16, "ambiguousYear":[Z
    const/4 v1, -0x1

    .line 2078
    .local v1, "numericFieldStart":I
    const/4 v2, 0x0

    .line 2080
    .local v2, "numericFieldLength":I
    const/4 v3, 0x0

    .line 2082
    .local v3, "numericStartPos":I
    const/4 v4, 0x0

    .line 2083
    .local v4, "numericLeapMonthFormatter":Landroid/icu/text/MessageFormat;
    iget-object v5, v13, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v5, v5, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    if-eqz v5, :cond_86

    iget-object v5, v13, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v5, v5, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    array-length v5, v5

    const/4 v6, 0x7

    if-lt v5, v6, :cond_86

    .line 2084
    new-instance v5, Landroid/icu/text/MessageFormat;

    iget-object v6, v13, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v6, v6, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/16 v17, 0x6

    aget-object v6, v6, v17

    iget-object v10, v13, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-direct {v5, v6, v10}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    move-object v4, v5

    move-object/from16 v18, v4

    goto :goto_88

    .line 2087
    :cond_86
    move-object/from16 v18, v4

    .end local v4    # "numericLeapMonthFormatter":Landroid/icu/text/MessageFormat;
    .local v18, "numericLeapMonthFormatter":Landroid/icu/text/MessageFormat;
    :goto_88
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v10

    .line 2088
    .local v10, "items":[Ljava/lang/Object;
    const/4 v4, 0x0

    move/from16 v19, v2

    move/from16 v20, v3

    move v6, v4

    .line 2089
    .end local v2    # "numericFieldLength":I
    .end local v3    # "numericStartPos":I
    .local v6, "i":I
    .local v19, "numericFieldLength":I
    .local v20, "numericStartPos":I
    :goto_92
    array-length v2, v10

    if-ge v6, v2, :cond_24e

    .line 2090
    aget-object v2, v10, v6

    instance-of v2, v2, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v2, :cond_20c

    .line 2092
    aget-object v2, v10, v6

    move-object v5, v2

    check-cast v5, Landroid/icu/text/SimpleDateFormat$PatternItem;

    .line 2093
    .local v5, "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-boolean v2, v5, Landroid/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    const/4 v3, -0x1

    if-eqz v2, :cond_c8

    .line 2101
    if-ne v1, v3, :cond_c8

    .line 2103
    add-int/lit8 v2, v6, 0x1

    array-length v4, v10

    if-ge v2, v4, :cond_c8

    add-int/lit8 v2, v6, 0x1

    aget-object v2, v10, v2

    instance-of v2, v2, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v2, :cond_c8

    add-int/lit8 v2, v6, 0x1

    aget-object v2, v10, v2

    check-cast v2, Landroid/icu/text/SimpleDateFormat$PatternItem;

    iget-boolean v2, v2, Landroid/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    if-eqz v2, :cond_c8

    .line 2107
    move v1, v6

    .line 2108
    iget v2, v5, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    .line 2109
    .end local v19    # "numericFieldLength":I
    .restart local v2    # "numericFieldLength":I
    move v4, v0

    move/from16 v19, v2

    move/from16 v20, v4

    move v4, v1

    .end local v20    # "numericStartPos":I
    .local v4, "numericStartPos":I
    goto :goto_c9

    .line 2113
    .end local v2    # "numericFieldLength":I
    .end local v4    # "numericStartPos":I
    .restart local v19    # "numericFieldLength":I
    .restart local v20    # "numericStartPos":I
    :cond_c8
    move v4, v1

    .end local v1    # "numericFieldStart":I
    .local v4, "numericFieldStart":I
    :goto_c9
    if-eq v4, v3, :cond_13d

    .line 2115
    iget v1, v5, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    .line 2116
    .local v1, "len":I
    if-ne v4, v6, :cond_d4

    .line 2117
    move/from16 v1, v19

    move/from16 v21, v1

    goto :goto_d6

    .line 2116
    :cond_d4
    move/from16 v21, v1

    .line 2121
    .end local v1    # "len":I
    .local v21, "len":I
    :goto_d6
    iget-char v3, v5, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 v22, 0x1

    const/16 v23, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v24, v3

    move v3, v0

    move/from16 v25, v4

    .end local v4    # "numericFieldStart":I
    .local v25, "numericFieldStart":I
    move/from16 v4, v24

    move-object/from16 v26, v5

    .end local v5    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v26, "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    move/from16 v5, v21

    move/from16 v24, v6

    .end local v6    # "i":I
    .local v24, "i":I
    move/from16 v6, v22

    move-object/from16 p2, v7

    .end local v7    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local p2, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    move/from16 v7, v23

    move-object/from16 v22, v8

    .end local v8    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .local v22, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    move-object/from16 v8, v16

    move/from16 v28, v9

    .end local v9    # "start":I
    .local v28, "start":I
    move-object v9, v15

    move-object/from16 v29, v10

    .end local v10    # "items":[Ljava/lang/Object;
    .local v29, "items":[Ljava/lang/Object;
    move-object/from16 v10, v18

    move-object/from16 v30, v11

    .end local v11    # "resultCal":Landroid/icu/util/Calendar;
    .local v30, "resultCal":Landroid/icu/util/Calendar;
    move-object/from16 v11, p2

    invoke-direct/range {v1 .. v11}, Landroid/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;)I

    move-result v0

    .line 2124
    if-gez v0, :cond_12f

    .line 2128
    add-int/lit8 v19, v19, -0x1

    .line 2129
    if-nez v19, :cond_11c

    .line 2131
    move/from16 v11, v28

    .end local v28    # "start":I
    .local v11, "start":I
    invoke-virtual {v14, v11}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2132
    invoke-virtual {v14, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2133
    if-eqz v12, :cond_11b

    .line 2134
    iget-object v1, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v12}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2136
    :cond_11b
    return-void

    .line 2138
    .end local v11    # "start":I
    .restart local v28    # "start":I
    :cond_11c
    move/from16 v11, v28

    .end local v28    # "start":I
    .restart local v11    # "start":I
    move/from16 v6, v25

    .line 2139
    .end local v24    # "i":I
    .restart local v6    # "i":I
    move/from16 v0, v20

    .line 2140
    move-object/from16 v7, p2

    move v9, v11

    move-object/from16 v8, v22

    move/from16 v1, v25

    move-object/from16 v10, v29

    move-object/from16 v11, v30

    goto/16 :goto_92

    .line 2124
    .end local v6    # "i":I
    .end local v11    # "start":I
    .restart local v24    # "i":I
    .restart local v28    # "start":I
    :cond_12f
    move/from16 v11, v28

    .line 2143
    .end local v21    # "len":I
    .end local v28    # "start":I
    .restart local v11    # "start":I
    move v8, v11

    move-object/from16 v26, v15

    move/from16 v6, v24

    move/from16 v4, v25

    move-object/from16 v7, v29

    move-object v15, v12

    goto/16 :goto_208

    .end local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .end local v24    # "i":I
    .end local v25    # "numericFieldStart":I
    .end local v26    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v29    # "items":[Ljava/lang/Object;
    .end local v30    # "resultCal":Landroid/icu/util/Calendar;
    .end local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v4    # "numericFieldStart":I
    .restart local v5    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v6    # "i":I
    .restart local v7    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v8    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .restart local v9    # "start":I
    .restart local v10    # "items":[Ljava/lang/Object;
    .local v11, "resultCal":Landroid/icu/util/Calendar;
    :cond_13d
    move/from16 v25, v4

    move-object/from16 v26, v5

    move/from16 v24, v6

    move-object/from16 p2, v7

    move-object/from16 v22, v8

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    move v11, v9

    .end local v4    # "numericFieldStart":I
    .end local v5    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v6    # "i":I
    .end local v7    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v8    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .end local v9    # "start":I
    .end local v10    # "items":[Ljava/lang/Object;
    .local v11, "start":I
    .restart local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .restart local v24    # "i":I
    .restart local v25    # "numericFieldStart":I
    .restart local v26    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v29    # "items":[Ljava/lang/Object;
    .restart local v30    # "resultCal":Landroid/icu/util/Calendar;
    .restart local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    move-object/from16 v10, v26

    .end local v26    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v10, "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    iget-char v1, v10, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 v2, 0x6c

    if-eq v1, v2, :cond_1fc

    .line 2145
    const/16 v17, -0x1

    .line 2147
    .end local v25    # "numericFieldStart":I
    .local v17, "numericFieldStart":I
    move v9, v0

    .line 2148
    .local v9, "s":I
    iget-char v4, v10, Landroid/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v5, v10, Landroid/icu/text/SimpleDateFormat$PatternItem;->length:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v0

    move-object/from16 v8, v16

    move/from16 v21, v9

    .end local v9    # "s":I
    .local v21, "s":I
    move-object v9, v15

    move-object/from16 v23, v10

    .end local v10    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .local v23, "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    move-object/from16 v10, v18

    move/from16 v31, v11

    .end local v11    # "start":I
    .local v31, "start":I
    move-object/from16 v11, p2

    move-object/from16 v26, v15

    move-object v15, v12

    .end local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v15, "backupTZ":Landroid/icu/util/TimeZone;
    .local v26, "cal":Landroid/icu/util/Calendar;
    move-object/from16 v12, v22

    invoke-direct/range {v1 .. v12}, Landroid/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;Landroid/icu/util/Output;)I

    move-result v0

    .line 2151
    if-gez v0, :cond_1f1

    .line 2152
    const/16 v1, -0x7d00

    if-ne v0, v1, :cond_1dd

    .line 2154
    move/from16 v1, v21

    .line 2156
    .end local v0    # "pos":I
    .local v1, "pos":I
    add-int/lit8 v6, v24, 0x1

    move-object/from16 v7, v29

    .end local v29    # "items":[Ljava/lang/Object;
    .local v7, "items":[Ljava/lang/Object;
    array-length v0, v7

    if-ge v6, v0, :cond_1d3

    .line 2158
    const/4 v2, 0x0

    .line 2161
    .local v2, "patl":Ljava/lang/String;
    add-int/lit8 v6, v24, 0x1

    :try_start_18a
    aget-object v0, v7, v6

    check-cast v0, Ljava/lang/String;
    :try_end_18e
    .catch Ljava/lang/ClassCastException; {:try_start_18a .. :try_end_18e} :catch_1c0

    .line 2169
    .end local v2    # "patl":Ljava/lang/String;
    .local v0, "patl":Ljava/lang/String;
    nop

    .line 2172
    if-nez v0, :cond_198

    .line 2173
    add-int/lit8 v6, v24, 0x1

    aget-object v2, v7, v6

    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    .line 2174
    :cond_198
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 2175
    .local v2, "plen":I
    const/4 v3, 0x0

    .line 2179
    .local v3, "idx":I
    :goto_19d
    if-ge v3, v2, :cond_1b3

    .line 2181
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 2182
    .local v4, "pch":C
    invoke-static {v4}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v5

    if-nez v5, :cond_1af

    invoke-static {v4}, Landroid/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v5

    if-eqz v5, :cond_1b3

    .line 2183
    :cond_1af
    nop

    .end local v4    # "pch":C
    add-int/lit8 v3, v3, 0x1

    .line 2186
    goto :goto_19d

    .line 2189
    :cond_1b3
    if-ne v3, v2, :cond_1b8

    .line 2190
    add-int/lit8 v6, v24, 0x1

    .end local v24    # "i":I
    .restart local v6    # "i":I
    goto :goto_1ba

    .line 2189
    .end local v6    # "i":I
    .restart local v24    # "i":I
    :cond_1b8
    move/from16 v6, v24

    .line 2193
    .end local v0    # "patl":Ljava/lang/String;
    .end local v2    # "plen":I
    .end local v3    # "idx":I
    .end local v24    # "i":I
    .restart local v6    # "i":I
    :goto_1ba
    move v0, v1

    move/from16 v4, v17

    move/from16 v8, v31

    goto :goto_208

    .line 2162
    .end local v6    # "i":I
    .local v2, "patl":Ljava/lang/String;
    .restart local v24    # "i":I
    :catch_1c0
    move-exception v0

    .line 2163
    .local v0, "cce":Ljava/lang/ClassCastException;
    move/from16 v8, v31

    .end local v31    # "start":I
    .local v8, "start":I
    invoke-virtual {v14, v8}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2164
    move/from16 v3, v21

    .end local v21    # "s":I
    .local v3, "s":I
    invoke-virtual {v14, v3}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2165
    if-eqz v15, :cond_1d2

    .line 2166
    iget-object v4, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v4, v15}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2168
    :cond_1d2
    return-void

    .line 2156
    .end local v0    # "cce":Ljava/lang/ClassCastException;
    .end local v2    # "patl":Ljava/lang/String;
    .end local v3    # "s":I
    .end local v8    # "start":I
    .restart local v21    # "s":I
    .restart local v31    # "start":I
    :cond_1d3
    move/from16 v3, v21

    move/from16 v8, v31

    .end local v21    # "s":I
    .end local v31    # "start":I
    .restart local v3    # "s":I
    .restart local v8    # "start":I
    move v0, v1

    move/from16 v4, v17

    move/from16 v6, v24

    goto :goto_208

    .line 2195
    .end local v1    # "pos":I
    .end local v3    # "s":I
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .local v0, "pos":I
    .restart local v21    # "s":I
    .restart local v29    # "items":[Ljava/lang/Object;
    .restart local v31    # "start":I
    :cond_1dd
    move/from16 v3, v21

    move-object/from16 v7, v29

    move/from16 v8, v31

    .end local v21    # "s":I
    .end local v29    # "items":[Ljava/lang/Object;
    .end local v31    # "start":I
    .restart local v3    # "s":I
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    invoke-virtual {v14, v8}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2196
    invoke-virtual {v14, v3}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2197
    if-eqz v15, :cond_1f0

    .line 2198
    iget-object v1, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v15}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2200
    :cond_1f0
    return-void

    .line 2151
    .end local v3    # "s":I
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v21    # "s":I
    .restart local v29    # "items":[Ljava/lang/Object;
    .restart local v31    # "start":I
    :cond_1f1
    move/from16 v3, v21

    move-object/from16 v7, v29

    move/from16 v8, v31

    .end local v21    # "s":I
    .end local v29    # "items":[Ljava/lang/Object;
    .end local v31    # "start":I
    .restart local v3    # "s":I
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    move/from16 v4, v17

    move/from16 v6, v24

    goto :goto_208

    .line 2143
    .end local v3    # "s":I
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .end local v17    # "numericFieldStart":I
    .end local v23    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v26    # "cal":Landroid/icu/util/Calendar;
    .restart local v10    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v11    # "start":I
    .restart local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v15, "cal":Landroid/icu/util/Calendar;
    .restart local v25    # "numericFieldStart":I
    .restart local v29    # "items":[Ljava/lang/Object;
    :cond_1fc
    move-object/from16 v23, v10

    move v8, v11

    move-object/from16 v26, v15

    move-object/from16 v7, v29

    move-object v15, v12

    .end local v10    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v11    # "start":I
    .end local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .end local v29    # "items":[Ljava/lang/Object;
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    .local v15, "backupTZ":Landroid/icu/util/TimeZone;
    .restart local v23    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .restart local v26    # "cal":Landroid/icu/util/Calendar;
    move/from16 v6, v24

    move/from16 v4, v25

    .line 2205
    .end local v23    # "field":Landroid/icu/text/SimpleDateFormat$PatternItem;
    .end local v24    # "i":I
    .end local v25    # "numericFieldStart":I
    .local v4, "numericFieldStart":I
    .restart local v6    # "i":I
    :goto_208
    move v1, v4

    const/4 v2, 0x0

    const/4 v10, 0x1

    goto :goto_240

    .line 2207
    .end local v4    # "numericFieldStart":I
    .end local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .end local v26    # "cal":Landroid/icu/util/Calendar;
    .end local v30    # "resultCal":Landroid/icu/util/Calendar;
    .end local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local v1, "numericFieldStart":I
    .local v7, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local v8, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .local v9, "start":I
    .local v10, "items":[Ljava/lang/Object;
    .local v11, "resultCal":Landroid/icu/util/Calendar;
    .restart local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v15, "cal":Landroid/icu/util/Calendar;
    :cond_20c
    move/from16 v24, v6

    move-object/from16 p2, v7

    move-object/from16 v22, v8

    move v8, v9

    move-object v7, v10

    move-object/from16 v30, v11

    move-object/from16 v26, v15

    move-object v15, v12

    .end local v6    # "i":I
    .end local v9    # "start":I
    .end local v10    # "items":[Ljava/lang/Object;
    .end local v11    # "resultCal":Landroid/icu/util/Calendar;
    .end local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v7, "items":[Ljava/lang/Object;
    .local v8, "start":I
    .local v15, "backupTZ":Landroid/icu/util/TimeZone;
    .restart local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .restart local v24    # "i":I
    .restart local v26    # "cal":Landroid/icu/util/Calendar;
    .restart local v30    # "resultCal":Landroid/icu/util/Calendar;
    .restart local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    const/4 v9, -0x1

    .line 2208
    .end local v1    # "numericFieldStart":I
    .local v9, "numericFieldStart":I
    const/4 v10, 0x1

    new-array v11, v10, [Z

    .line 2209
    .local v11, "complete":[Z
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v0

    move-object v4, v7

    move/from16 v5, v24

    move-object v6, v11

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/SimpleDateFormat;->matchLiteral(Ljava/lang/String;I[Ljava/lang/Object;I[Z)I

    move-result v0

    .line 2210
    const/4 v2, 0x0

    aget-boolean v1, v11, v2

    if-nez v1, :cond_23d

    .line 2212
    invoke-virtual {v14, v8}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2213
    invoke-virtual {v14, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2214
    if-eqz v15, :cond_23c

    .line 2215
    iget-object v1, v13, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v1, v15}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2217
    :cond_23c
    return-void

    .line 2210
    :cond_23d
    move v1, v9

    move/from16 v6, v24

    .line 2220
    .end local v9    # "numericFieldStart":I
    .end local v11    # "complete":[Z
    .end local v24    # "i":I
    .restart local v1    # "numericFieldStart":I
    .restart local v6    # "i":I
    :goto_240
    add-int/2addr v6, v10

    move-object v10, v7

    move v9, v8

    move-object v12, v15

    move-object/from16 v8, v22

    move-object/from16 v15, v26

    move-object/from16 v11, v30

    move-object/from16 v7, p2

    goto/16 :goto_92

    .line 2224
    .end local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .end local v26    # "cal":Landroid/icu/util/Calendar;
    .end local v30    # "resultCal":Landroid/icu/util/Calendar;
    .end local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local v7, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local v8, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .local v9, "start":I
    .restart local v10    # "items":[Ljava/lang/Object;
    .local v11, "resultCal":Landroid/icu/util/Calendar;
    .restart local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v15, "cal":Landroid/icu/util/Calendar;
    :cond_24e
    move/from16 v24, v6

    move-object/from16 p2, v7

    move-object/from16 v22, v8

    move v8, v9

    move-object v7, v10

    move-object/from16 v30, v11

    move-object/from16 v26, v15

    const/4 v2, 0x0

    const/4 v10, 0x1

    move-object v15, v12

    .end local v6    # "i":I
    .end local v9    # "start":I
    .end local v10    # "items":[Ljava/lang/Object;
    .end local v11    # "resultCal":Landroid/icu/util/Calendar;
    .end local v12    # "backupTZ":Landroid/icu/util/TimeZone;
    .local v7, "items":[Ljava/lang/Object;
    .local v8, "start":I
    .local v15, "backupTZ":Landroid/icu/util/TimeZone;
    .restart local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .restart local v24    # "i":I
    .restart local v26    # "cal":Landroid/icu/util/Calendar;
    .restart local v30    # "resultCal":Landroid/icu/util/Calendar;
    .restart local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_28b

    .line 2225
    move-object/from16 v3, p1

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 2226
    .local v4, "extra":C
    const/16 v5, 0x2e

    if-ne v4, v5, :cond_28d

    sget-object v5, Landroid/icu/text/DateFormat$BooleanAttribute;->PARSE_ALLOW_WHITESPACE:Landroid/icu/text/DateFormat$BooleanAttribute;

    invoke-virtual {v13, v5}, Landroid/icu/text/SimpleDateFormat;->getBooleanAttribute(Landroid/icu/text/DateFormat$BooleanAttribute;)Z

    move-result v5

    if-eqz v5, :cond_28d

    array-length v5, v7

    if-eqz v5, :cond_28d

    .line 2228
    array-length v5, v7

    sub-int/2addr v5, v10

    aget-object v5, v7, v5

    .line 2229
    .local v5, "lastItem":Ljava/lang/Object;
    instance-of v6, v5, Landroid/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v6, :cond_28d

    move-object v6, v5

    check-cast v6, Landroid/icu/text/SimpleDateFormat$PatternItem;

    iget-boolean v6, v6, Landroid/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    if-nez v6, :cond_28d

    .line 2230
    add-int/lit8 v0, v0, 0x1

    move v4, v0

    goto :goto_28e

    .line 2224
    .end local v4    # "extra":C
    .end local v5    # "lastItem":Ljava/lang/Object;
    :cond_28b
    move-object/from16 v3, p1

    .line 2236
    :cond_28d
    move v4, v0

    .end local v0    # "pos":I
    .local v4, "pos":I
    :goto_28e
    move-object/from16 v5, v22

    .end local v22    # "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    .local v5, "dayPeriod":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/impl/DayPeriodRules$DayPeriod;>;"
    iget-object v0, v5, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    if-eqz v0, :cond_322

    .line 2237
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getLocale()Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Landroid/icu/impl/DayPeriodRules;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/impl/DayPeriodRules;

    move-result-object v0

    .line 2239
    .local v0, "ruleSet":Landroid/icu/impl/DayPeriodRules;
    const/16 v6, 0xa

    move-object/from16 v9, v26

    .end local v26    # "cal":Landroid/icu/util/Calendar;
    .local v9, "cal":Landroid/icu/util/Calendar;
    invoke-virtual {v9, v6}, Landroid/icu/util/Calendar;->isSet(I)Z

    move-result v11

    const/16 v10, 0xb

    if-nez v11, :cond_2cd

    invoke-virtual {v9, v10}, Landroid/icu/util/Calendar;->isSet(I)Z

    move-result v11

    if-nez v11, :cond_2cd

    .line 2242
    iget-object v6, v5, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    check-cast v6, Landroid/icu/impl/DayPeriodRules$DayPeriod;

    invoke-virtual {v0, v6}, Landroid/icu/impl/DayPeriodRules;->getMidPointForDayPeriod(Landroid/icu/impl/DayPeriodRules$DayPeriod;)D

    move-result-wide v2

    .line 2246
    .local v2, "midPoint":D
    double-to-int v6, v2

    .line 2247
    .local v6, "midPointHour":I
    int-to-double v12, v6

    sub-double v12, v2, v12

    const-wide/16 v21, 0x0

    cmpl-double v12, v12, v21

    if-lez v12, :cond_2c3

    const/16 v12, 0x1e

    goto :goto_2c4

    :cond_2c3
    const/4 v12, 0x0

    .line 2250
    .local v12, "midPointMinute":I
    :goto_2c4
    invoke-virtual {v9, v10, v6}, Landroid/icu/util/Calendar;->set(II)V

    .line 2251
    const/16 v10, 0xc

    invoke-virtual {v9, v10, v12}, Landroid/icu/util/Calendar;->set(II)V

    .line 2252
    .end local v2    # "midPoint":D
    .end local v6    # "midPointHour":I
    .end local v12    # "midPointMinute":I
    goto :goto_324

    .line 2255
    :cond_2cd
    invoke-virtual {v9, v10}, Landroid/icu/util/Calendar;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_2d8

    .line 2256
    invoke-virtual {v9, v10}, Landroid/icu/util/Calendar;->get(I)I

    move-result v2

    .local v2, "hourOfDay":I
    goto :goto_2e0

    .line 2258
    .end local v2    # "hourOfDay":I
    :cond_2d8
    invoke-virtual {v9, v6}, Landroid/icu/util/Calendar;->get(I)I

    move-result v2

    .line 2261
    .restart local v2    # "hourOfDay":I
    if-nez v2, :cond_2e0

    const/16 v2, 0xc

    .line 2263
    :cond_2e0
    :goto_2e0
    nop

    .line 2267
    if-eqz v2, :cond_31e

    const/16 v3, 0xd

    if-gt v3, v2, :cond_2ec

    const/16 v3, 0x17

    if-gt v2, v3, :cond_2ec

    goto :goto_31e

    .line 2282
    :cond_2ec
    const/16 v3, 0xc

    if-ne v2, v3, :cond_2f1

    const/4 v2, 0x0

    .line 2283
    :cond_2f1
    int-to-double v10, v2

    invoke-virtual {v9, v3}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    int-to-double v12, v3

    const-wide/high16 v21, 0x404e000000000000L    # 60.0

    div-double v12, v12, v21

    add-double/2addr v10, v12

    .line 2284
    .local v10, "currentHour":D
    iget-object v3, v5, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    check-cast v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;

    invoke-virtual {v0, v3}, Landroid/icu/impl/DayPeriodRules;->getMidPointForDayPeriod(Landroid/icu/impl/DayPeriodRules$DayPeriod;)D

    move-result-wide v12

    .line 2286
    .local v12, "midPointHour":D
    sub-double v21, v10, v12

    .line 2289
    .local v21, "hoursAheadMidPoint":D
    const-wide/high16 v25, -0x3fe8000000000000L    # -6.0

    cmpg-double v3, v25, v21

    const/16 v6, 0x9

    if-gtz v3, :cond_319

    const-wide/high16 v25, 0x4018000000000000L    # 6.0

    cmpg-double v3, v21, v25

    if-gez v3, :cond_319

    .line 2291
    const/4 v3, 0x0

    invoke-virtual {v9, v6, v3}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_324

    .line 2293
    :cond_319
    const/4 v3, 0x1

    invoke-virtual {v9, v6, v3}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_324

    .line 2269
    .end local v10    # "currentHour":D
    .end local v12    # "midPointHour":D
    .end local v21    # "hoursAheadMidPoint":D
    :cond_31e
    :goto_31e
    invoke-virtual {v9, v10, v2}, Landroid/icu/util/Calendar;->set(II)V

    goto :goto_324

    .line 2236
    .end local v0    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .end local v2    # "hourOfDay":I
    .end local v9    # "cal":Landroid/icu/util/Calendar;
    .restart local v26    # "cal":Landroid/icu/util/Calendar;
    :cond_322
    move-object/from16 v9, v26

    .line 2303
    .end local v26    # "cal":Landroid/icu/util/Calendar;
    .restart local v9    # "cal":Landroid/icu/util/Calendar;
    :goto_324
    invoke-virtual {v14, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2328
    move-object/from16 v2, p2

    .end local p2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .local v2, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    :try_start_329
    iget-object v0, v2, Landroid/icu/util/Output;->value:Ljava/lang/Object;

    check-cast v0, Landroid/icu/text/TimeZoneFormat$TimeType;

    .line 2329
    .local v0, "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    const/4 v3, 0x0

    aget-boolean v6, v16, v3
    :try_end_330
    .catch Ljava/lang/IllegalArgumentException; {:try_start_329 .. :try_end_330} :catch_4ff

    if-nez v6, :cond_34e

    :try_start_332
    sget-object v3, Landroid/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Landroid/icu/text/TimeZoneFormat$TimeType;
    :try_end_334
    .catch Ljava/lang/IllegalArgumentException; {:try_start_332 .. :try_end_334} :catch_340

    if-eq v0, v3, :cond_337

    goto :goto_34e

    :cond_337
    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    goto/16 :goto_4df

    .line 2451
    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :catch_340
    move-exception v0

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-object/from16 v1, v30

    move-object/from16 v2, p0

    goto/16 :goto_50b

    .line 2335
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :cond_34e
    :goto_34e
    const/4 v3, 0x0

    :try_start_34f
    aget-boolean v6, v16, v3
    :try_end_351
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34f .. :try_end_351} :catch_4ff

    if-eqz v6, :cond_371

    .line 2336
    :try_start_353
    invoke-virtual {v9}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/icu/util/Calendar;

    .line 2337
    .local v3, "copy":Landroid/icu/util/Calendar;
    invoke-virtual {v3}, Landroid/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    .line 2338
    .local v6, "parsedDate":Ljava/util/Date;
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getDefaultCenturyStart()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v10

    if-eqz v10, :cond_371

    .line 2340
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v10

    add-int/lit8 v10, v10, 0x64

    const/4 v11, 0x1

    invoke-virtual {v9, v11, v10}, Landroid/icu/util/Calendar;->set(II)V
    :try_end_371
    .catch Ljava/lang/IllegalArgumentException; {:try_start_353 .. :try_end_371} :catch_340

    .line 2343
    .end local v3    # "copy":Landroid/icu/util/Calendar;
    .end local v6    # "parsedDate":Ljava/util/Date;
    :cond_371
    :try_start_371
    sget-object v3, Landroid/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Landroid/icu/text/TimeZoneFormat$TimeType;
    :try_end_373
    .catch Ljava/lang/IllegalArgumentException; {:try_start_371 .. :try_end_373} :catch_4ff

    if-eq v0, v3, :cond_4d6

    .line 2344
    :try_start_375
    invoke-virtual {v9}, Landroid/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/icu/util/Calendar;

    .line 2345
    .restart local v3    # "copy":Landroid/icu/util/Calendar;
    invoke-virtual {v3}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v6

    .line 2346
    .local v6, "tz":Landroid/icu/util/TimeZone;
    const/4 v10, 0x0

    .line 2347
    .local v10, "btz":Landroid/icu/util/BasicTimeZone;
    instance-of v11, v6, Landroid/icu/util/BasicTimeZone;
    :try_end_382
    .catch Ljava/lang/IllegalArgumentException; {:try_start_375 .. :try_end_382} :catch_4c9

    if-eqz v11, :cond_388

    .line 2348
    :try_start_384
    move-object v11, v6

    check-cast v11, Landroid/icu/util/BasicTimeZone;
    :try_end_387
    .catch Ljava/lang/IllegalArgumentException; {:try_start_384 .. :try_end_387} :catch_340

    move-object v10, v11

    .line 2352
    :cond_388
    const/16 v11, 0xf

    const/4 v12, 0x0

    :try_start_38b
    invoke-virtual {v3, v11, v12}, Landroid/icu/util/Calendar;->set(II)V

    .line 2353
    const/16 v13, 0x10

    invoke-virtual {v3, v13, v12}, Landroid/icu/util/Calendar;->set(II)V

    .line 2354
    invoke-virtual {v3}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v21

    move-wide/from16 v25, v21

    .line 2358
    .local v25, "localMillis":J
    const/4 v12, 0x2

    new-array v12, v12, [I
    :try_end_39c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_38b .. :try_end_39c} :catch_4c9

    .line 2359
    .local v12, "offsets":[I
    if-eqz v10, :cond_3d0

    .line 2360
    :try_start_39e
    sget-object v13, Landroid/icu/text/TimeZoneFormat$TimeType;->STANDARD:Landroid/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v13, :cond_3b9

    .line 2361
    sget-object v34, Landroid/icu/util/BasicTimeZone$LocalOption;->STANDARD_FORMER:Landroid/icu/util/BasicTimeZone$LocalOption;

    sget-object v35, Landroid/icu/util/BasicTimeZone$LocalOption;->STANDARD_LATTER:Landroid/icu/util/BasicTimeZone$LocalOption;

    move-object/from16 v31, v10

    move-wide/from16 v32, v25

    move-object/from16 v36, v12

    invoke-virtual/range {v31 .. v36}, Landroid/icu/util/BasicTimeZone;->getOffsetFromLocal(JLandroid/icu/util/BasicTimeZone$LocalOption;Landroid/icu/util/BasicTimeZone$LocalOption;[I)V

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-wide/from16 v1, v25

    goto :goto_40a

    .line 2364
    :cond_3b9
    sget-object v34, Landroid/icu/util/BasicTimeZone$LocalOption;->DAYLIGHT_FORMER:Landroid/icu/util/BasicTimeZone$LocalOption;

    sget-object v35, Landroid/icu/util/BasicTimeZone$LocalOption;->DAYLIGHT_LATTER:Landroid/icu/util/BasicTimeZone$LocalOption;

    move-object/from16 v31, v10

    move-wide/from16 v32, v25

    move-object/from16 v36, v12

    invoke-virtual/range {v31 .. v36}, Landroid/icu/util/BasicTimeZone;->getOffsetFromLocal(JLandroid/icu/util/BasicTimeZone$LocalOption;Landroid/icu/util/BasicTimeZone$LocalOption;[I)V
    :try_end_3c6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_39e .. :try_end_3c6} :catch_340

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-wide/from16 v1, v25

    goto :goto_40a

    .line 2370
    :cond_3d0
    move v13, v1

    move-object/from16 v17, v2

    move-wide/from16 v1, v25

    const/4 v11, 0x1

    .end local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v25    # "localMillis":J
    .local v1, "localMillis":J
    .local v13, "numericFieldStart":I
    .local v17, "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    :try_start_3d6
    invoke-virtual {v6, v1, v2, v11, v12}, Landroid/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 2372
    sget-object v11, Landroid/icu/text/TimeZoneFormat$TimeType;->STANDARD:Landroid/icu/text/TimeZoneFormat$TimeType;
    :try_end_3db
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3d6 .. :try_end_3db} :catch_4bf

    if-ne v0, v11, :cond_3f0

    const/4 v11, 0x1

    :try_start_3de
    aget v22, v12, v11
    :try_end_3e0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3de .. :try_end_3e0} :catch_3e5

    if-nez v22, :cond_3e3

    goto :goto_3f0

    :cond_3e3
    const/4 v11, 0x1

    goto :goto_3f9

    .line 2451
    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .end local v1    # "localMillis":J
    .end local v3    # "copy":Landroid/icu/util/Calendar;
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .end local v10    # "btz":Landroid/icu/util/BasicTimeZone;
    .end local v12    # "offsets":[I
    :catch_3e5
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-object/from16 v1, v30

    goto/16 :goto_50b

    .line 2372
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v1    # "localMillis":J
    .restart local v3    # "copy":Landroid/icu/util/Calendar;
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v10    # "btz":Landroid/icu/util/BasicTimeZone;
    .restart local v12    # "offsets":[I
    :cond_3f0
    :goto_3f0
    :try_start_3f0
    sget-object v11, Landroid/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Landroid/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v11, :cond_406

    const/4 v11, 0x1

    aget v22, v12, v11
    :try_end_3f7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f0 .. :try_end_3f7} :catch_4bf

    if-nez v22, :cond_406

    .line 2379
    :goto_3f9
    const-wide/32 v22, 0x5265c00

    move-object/from16 v29, v7

    move/from16 v28, v8

    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    sub-long v7, v1, v22

    :try_start_402
    invoke-virtual {v6, v7, v8, v11, v12}, Landroid/icu/util/TimeZone;->getOffset(JZ[I)V

    goto :goto_40a

    .line 2372
    .end local v28    # "start":I
    .end local v29    # "items":[Ljava/lang/Object;
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    :cond_406
    move-object/from16 v29, v7

    move/from16 v28, v8

    .line 2385
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    :goto_40a
    const/4 v7, 0x1

    aget v8, v12, v7

    .line 2386
    .local v8, "resolvedSavings":I
    sget-object v11, Landroid/icu/text/TimeZoneFormat$TimeType;->STANDARD:Landroid/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v11, :cond_420

    .line 2387
    aget v7, v12, v7

    if-eqz v7, :cond_41a

    .line 2389
    const/4 v8, 0x0

    move-object/from16 v23, v0

    goto/16 :goto_4ab

    .line 2387
    :cond_41a
    move-object/from16 v23, v0

    move/from16 v22, v8

    goto/16 :goto_4a9

    .line 2392
    :cond_420
    const/4 v7, 0x1

    aget v11, v12, v7

    if-nez v11, :cond_4a5

    .line 2393
    if-eqz v10, :cond_496

    .line 2396
    const/4 v7, 0x0

    aget v11, v12, v7

    move/from16 v22, v8

    .end local v8    # "resolvedSavings":I
    .local v22, "resolvedSavings":I
    int-to-long v7, v11

    add-long v25, v1, v7

    .line 2397
    .local v25, "baseTime":J
    move-wide/from16 v7, v25

    .line 2398
    .local v7, "time":J
    const-wide v31, 0xdc46c32800L

    add-long v33, v25, v31

    .line 2399
    .local v33, "limit":J
    const/4 v11, 0x0

    .line 2402
    .local v11, "trs":Landroid/icu/util/TimeZoneTransition;
    :goto_439
    cmp-long v23, v7, v33

    if-gez v23, :cond_45f

    .line 2403
    move-object/from16 v23, v0

    const/4 v0, 0x0

    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .local v23, "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    invoke-virtual {v10, v7, v8, v0}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v35

    move-object/from16 v11, v35

    .line 2404
    if-nez v11, :cond_449

    .line 2405
    goto :goto_461

    .line 2407
    :cond_449
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v0

    move/from16 v22, v0

    .line 2408
    if-eqz v22, :cond_456

    .line 2409
    goto :goto_461

    .line 2411
    :cond_456
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v35

    move-wide/from16 v7, v35

    move-object/from16 v0, v23

    goto :goto_439

    .line 2402
    .end local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :cond_45f
    move-object/from16 v23, v0

    .line 2414
    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :goto_461
    if-nez v22, :cond_493

    .line 2417
    move-wide/from16 v7, v25

    .line 2418
    sub-long v31, v25, v31

    .line 2419
    .end local v33    # "limit":J
    .local v31, "limit":J
    :goto_467
    cmp-long v0, v7, v31

    if-lez v0, :cond_48b

    .line 2420
    const/4 v0, 0x1

    invoke-virtual {v10, v7, v8, v0}, Landroid/icu/util/BasicTimeZone;->getPreviousTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v27

    move-object/from16 v11, v27

    .line 2421
    if-nez v11, :cond_475

    .line 2422
    goto :goto_48b

    .line 2424
    :cond_475
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v27

    move/from16 v22, v27

    .line 2425
    if-eqz v22, :cond_482

    .line 2426
    goto :goto_48b

    .line 2428
    :cond_482
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v33

    const-wide/16 v35, 0x1

    sub-long v7, v33, v35

    goto :goto_467

    .line 2431
    :cond_48b
    :goto_48b
    if-nez v22, :cond_493

    .line 2432
    invoke-virtual {v10}, Landroid/icu/util/BasicTimeZone;->getDSTSavings()I

    move-result v0

    move/from16 v22, v0

    .line 2435
    .end local v7    # "time":J
    .end local v11    # "trs":Landroid/icu/util/TimeZoneTransition;
    .end local v25    # "baseTime":J
    .end local v31    # "limit":J
    :cond_493
    move/from16 v8, v22

    goto :goto_49f

    .line 2436
    .end local v22    # "resolvedSavings":I
    .end local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v8    # "resolvedSavings":I
    :cond_496
    move-object/from16 v23, v0

    move/from16 v22, v8

    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .end local v8    # "resolvedSavings":I
    .restart local v22    # "resolvedSavings":I
    .restart local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    invoke-virtual {v6}, Landroid/icu/util/TimeZone;->getDSTSavings()I

    move-result v0

    move v8, v0

    .line 2438
    .end local v22    # "resolvedSavings":I
    .restart local v8    # "resolvedSavings":I
    :goto_49f
    if-nez v8, :cond_4ab

    .line 2440
    const v8, 0x36ee80

    goto :goto_4ab

    .line 2392
    .end local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :cond_4a5
    move-object/from16 v23, v0

    move/from16 v22, v8

    .line 2444
    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .end local v8    # "resolvedSavings":I
    .restart local v22    # "resolvedSavings":I
    .restart local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :goto_4a9
    move/from16 v8, v22

    .end local v22    # "resolvedSavings":I
    .restart local v8    # "resolvedSavings":I
    :cond_4ab
    :goto_4ab
    const/4 v0, 0x0

    aget v0, v12, v0

    const/16 v7, 0xf

    invoke-virtual {v9, v7, v0}, Landroid/icu/util/Calendar;->set(II)V

    .line 2445
    const/16 v0, 0x10

    invoke-virtual {v9, v0, v8}, Landroid/icu/util/Calendar;->set(II)V
    :try_end_4b8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_402 .. :try_end_4b8} :catch_4b9

    goto :goto_4df

    .line 2451
    .end local v1    # "localMillis":J
    .end local v3    # "copy":Landroid/icu/util/Calendar;
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .end local v8    # "resolvedSavings":I
    .end local v10    # "btz":Landroid/icu/util/BasicTimeZone;
    .end local v12    # "offsets":[I
    .end local v23    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    :catch_4b9
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v1, v30

    goto :goto_50b

    .end local v28    # "start":I
    .end local v29    # "items":[Ljava/lang/Object;
    .local v7, "items":[Ljava/lang/Object;
    .local v8, "start":I
    :catch_4bf
    move-exception v0

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-object/from16 v2, p0

    move-object/from16 v1, v30

    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    goto :goto_50b

    .end local v13    # "numericFieldStart":I
    .end local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v28    # "start":I
    .end local v29    # "items":[Ljava/lang/Object;
    .local v1, "numericFieldStart":I
    .restart local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    :catch_4c9
    move-exception v0

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-object/from16 v2, p0

    move-object/from16 v1, v30

    .end local v1    # "numericFieldStart":I
    .end local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v13    # "numericFieldStart":I
    .restart local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    goto :goto_50b

    .line 2343
    .end local v13    # "numericFieldStart":I
    .end local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v28    # "start":I
    .end local v29    # "items":[Ljava/lang/Object;
    .restart local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .restart local v1    # "numericFieldStart":I
    .restart local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    :cond_4d6
    move-object/from16 v23, v0

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    .line 2458
    .end local v0    # "tztype":Landroid/icu/text/TimeZoneFormat$TimeType;
    .end local v1    # "numericFieldStart":I
    .end local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .restart local v13    # "numericFieldStart":I
    .restart local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    :goto_4df
    nop

    .line 2461
    move-object/from16 v1, v30

    .end local v30    # "resultCal":Landroid/icu/util/Calendar;
    .local v1, "resultCal":Landroid/icu/util/Calendar;
    if-eqz v1, :cond_4f2

    .line 2462
    invoke-virtual {v9}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2463
    invoke-virtual {v9}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 2466
    :cond_4f2
    if-eqz v15, :cond_4fc

    .line 2467
    move-object/from16 v2, p0

    iget-object v0, v2, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v0, v15}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    goto :goto_4fe

    .line 2466
    :cond_4fc
    move-object/from16 v2, p0

    .line 2469
    :goto_4fe
    return-void

    .line 2451
    .end local v13    # "numericFieldStart":I
    .end local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v28    # "start":I
    .end local v29    # "items":[Ljava/lang/Object;
    .local v1, "numericFieldStart":I
    .restart local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v7    # "items":[Ljava/lang/Object;
    .restart local v8    # "start":I
    .restart local v30    # "resultCal":Landroid/icu/util/Calendar;
    :catch_4ff
    move-exception v0

    move v13, v1

    move-object/from16 v17, v2

    move-object/from16 v29, v7

    move/from16 v28, v8

    move-object/from16 v1, v30

    move-object/from16 v2, p0

    .line 2452
    .end local v2    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .end local v7    # "items":[Ljava/lang/Object;
    .end local v8    # "start":I
    .end local v30    # "resultCal":Landroid/icu/util/Calendar;
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    .local v1, "resultCal":Landroid/icu/util/Calendar;
    .restart local v13    # "numericFieldStart":I
    .restart local v17    # "tzTimeType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;"
    .restart local v28    # "start":I
    .restart local v29    # "items":[Ljava/lang/Object;
    :goto_50b
    invoke-virtual {v14, v4}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 2453
    move/from16 v3, v28

    .end local v28    # "start":I
    .local v3, "start":I
    invoke-virtual {v14, v3}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2454
    if-eqz v15, :cond_51a

    .line 2455
    iget-object v6, v2, Landroid/icu/text/SimpleDateFormat;->calendar:Landroid/icu/util/Calendar;

    invoke-virtual {v6, v15}, Landroid/icu/util/Calendar;->setTimeZone(Landroid/icu/util/TimeZone;)V

    .line 2457
    :cond_51a
    return-void
.end method

.method protected whitelist test-api patternCharToDateFormatField(C)Landroid/icu/text/DateFormat$Field;
    .registers 4
    .param p1, "ch"    # C

    .line 1174
    invoke-static {p1}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v0

    .line 1175
    .local v0, "patternCharIndex":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_c

    .line 1176
    sget-object v1, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Landroid/icu/text/DateFormat$Field;

    aget-object v1, v1, v0

    return-object v1

    .line 1178
    :cond_c
    const/4 v1, 0x0

    return-object v1
.end method

.method public whitelist test-api set2DigitYearStart(Ljava/util/Date;)V
    .registers 2
    .param p1, "startDate"    # Ljava/util/Date;

    .line 955
    invoke-direct {p0, p1}, Landroid/icu/text/SimpleDateFormat;->parseAmbiguousDatesAsAfter(Ljava/util/Date;)V

    .line 956
    return-void
.end method

.method public whitelist test-api setContext(Landroid/icu/text/DisplayContext;)V
    .registers 3
    .param p1, "context"    # Landroid/icu/text/DisplayContext;

    .line 978
    invoke-super {p0, p1}, Landroid/icu/text/DateFormat;->setContext(Landroid/icu/text/DisplayContext;)V

    .line 979
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    if-nez v0, :cond_1b

    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE:Landroid/icu/text/DisplayContext;

    if-eq p1, v0, :cond_13

    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_FOR_UI_LIST_OR_MENU:Landroid/icu/text/DisplayContext;

    if-eq p1, v0, :cond_13

    sget-object v0, Landroid/icu/text/DisplayContext;->CAPITALIZATION_FOR_STANDALONE:Landroid/icu/text/DisplayContext;

    if-ne p1, v0, :cond_1b

    .line 982
    :cond_13
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v0}, Landroid/icu/text/BreakIterator;->getSentenceInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    .line 984
    :cond_1b
    return-void
.end method

.method public whitelist test-api setDateFormatSymbols(Landroid/icu/text/DateFormatSymbols;)V
    .registers 3
    .param p1, "newFormatSymbols"    # Landroid/icu/text/DateFormatSymbols;

    .line 3734
    invoke-virtual {p1}, Landroid/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/DateFormatSymbols;

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    .line 3735
    return-void
.end method

.method public whitelist test-api setNumberFormat(Landroid/icu/text/NumberFormat;)V
    .registers 4
    .param p1, "newNumberFormat"    # Landroid/icu/text/NumberFormat;

    .line 1920
    invoke-super {p0, p1}, Landroid/icu/text/DateFormat;->setNumberFormat(Landroid/icu/text/NumberFormat;)V

    .line 1921
    invoke-direct {p0}, Landroid/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    .line 1922
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    .line 1924
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 1925
    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 1927
    :cond_11
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    if-eqz v0, :cond_17

    .line 1928
    iput-object v1, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 1930
    :cond_17
    return-void
.end method

.method public whitelist test-api setNumberFormat(Ljava/lang/String;Landroid/icu/text/NumberFormat;)V
    .registers 9
    .param p1, "fields"    # Ljava/lang/String;
    .param p2, "overrideNF"    # Landroid/icu/text/NumberFormat;

    .line 4239
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/icu/text/NumberFormat;->setGroupingUsed(Z)V

    .line 4240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "$"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4243
    .local v1, "nsName":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    if-nez v2, :cond_2a

    .line 4244
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 4246
    :cond_2a
    iget-object v2, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    if-nez v2, :cond_35

    .line 4247
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 4251
    :cond_35
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_36
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_79

    .line 4252
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 4253
    .local v3, "field":C
    const-string v4, "GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_5a

    .line 4256
    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4257
    iget-object v4, p0, Landroid/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v4, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4251
    .end local v3    # "field":C
    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    .line 4254
    .restart local v3    # "field":C
    :cond_5a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Illegal field character \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' in setNumberFormat."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4262
    .end local v2    # "i":I
    .end local v3    # "field":C
    :cond_79
    iput-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 4263
    return-void
.end method

.method public whitelist test-api setTimeZoneFormat(Landroid/icu/text/TimeZoneFormat;)V
    .registers 3
    .param p1, "tzfmt"    # Landroid/icu/text/TimeZoneFormat;

    .line 3761
    invoke-virtual {p1}, Landroid/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 3763
    iput-object p1, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    goto :goto_13

    .line 3766
    :cond_9
    invoke-virtual {p1}, Landroid/icu/text/TimeZoneFormat;->cloneAsThawed()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/TimeZoneFormat;->freeze()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/SimpleDateFormat;->tzFormat:Landroid/icu/text/TimeZoneFormat;

    .line 3768
    :goto_13
    return-void
.end method

.method protected blacklist subFormat(CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)Ljava/lang/String;
    .registers 19
    .param p1, "ch"    # C
    .param p2, "count"    # I
    .param p3, "beginOffset"    # I
    .param p4, "fieldNum"    # I
    .param p5, "capitalizationContext"    # Landroid/icu/text/DisplayContext;
    .param p6, "pos"    # Ljava/text/FieldPosition;
    .param p7, "patternCharToOutput"    # C
    .param p8, "cal"    # Landroid/icu/util/Calendar;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1215
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 1216
    .local v1, "buf":Ljava/lang/StringBuffer;
    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-virtual/range {v0 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    .line 1217
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected whitelist test-api subFormat(CIILjava/text/FieldPosition;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;)Ljava/lang/String;
    .registers 16
    .param p1, "ch"    # C
    .param p2, "count"    # I
    .param p3, "beginOffset"    # I
    .param p4, "pos"    # Ljava/text/FieldPosition;
    .param p5, "fmtData"    # Landroid/icu/text/DateFormatSymbols;
    .param p6, "cal"    # Landroid/icu/util/Calendar;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1198
    const/4 v4, 0x0

    sget-object v5, Landroid/icu/text/DisplayContext;->CAPITALIZATION_NONE:Landroid/icu/text/DisplayContext;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v6, p4

    move v7, p1

    move-object v8, p6

    invoke-virtual/range {v0 .. v8}, Landroid/icu/text/SimpleDateFormat;->subFormat(CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V
    .registers 45
    .param p1, "buf"    # Ljava/lang/StringBuffer;
    .param p2, "ch"    # C
    .param p3, "count"    # I
    .param p4, "beginOffset"    # I
    .param p5, "fieldNum"    # I
    .param p6, "capitalizationContext"    # Landroid/icu/text/DisplayContext;
    .param p7, "pos"    # Ljava/text/FieldPosition;
    .param p8, "patternCharToOutput"    # C
    .param p9, "cal"    # Landroid/icu/util/Calendar;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1241
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    move-object/from16 v15, p6

    move-object/from16 v9, p7

    move-object/from16 v8, p9

    const v16, 0x7fffffff

    .line 1242
    .local v16, "maxIntCount":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    .line 1243
    .local v7, "bufstart":I
    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getTimeZone()Landroid/icu/util/TimeZone;

    move-result-object v6

    .line 1244
    .local v6, "tz":Landroid/icu/util/TimeZone;
    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 1245
    .local v4, "date":J
    const/16 v17, 0x0

    .line 1247
    .local v17, "result":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v3

    .line 1248
    .local v3, "patternCharIndex":I
    const/4 v1, -0x1

    if-ne v3, v1, :cond_58

    .line 1249
    const/16 v1, 0x6c

    if-ne v12, v1, :cond_2d

    .line 1250
    return-void

    .line 1252
    :cond_2d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Illegal pattern character \'"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\' in \""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1258
    :cond_58
    sget-object v0, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget v2, v0, v3

    .line 1259
    .local v2, "field":I
    const/4 v0, 0x0

    .line 1261
    .local v0, "value":I
    if-ltz v2, :cond_6e

    .line 1262
    const/16 v1, 0x22

    if-eq v3, v1, :cond_68

    invoke-virtual {v8, v2}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    goto :goto_6c

    :cond_68
    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getRelatedYear()I

    move-result v1

    :goto_6c
    move v0, v1

    goto :goto_6f

    .line 1261
    :cond_6e
    move v1, v0

    .line 1265
    .end local v0    # "value":I
    .local v1, "value":I
    :goto_6f
    invoke-virtual {v10, v12}, Landroid/icu/text/SimpleDateFormat;->getNumberFormat(C)Landroid/icu/text/NumberFormat;

    move-result-object v18

    .line 1266
    .local v18, "currentNumberFormat":Landroid/icu/text/NumberFormat;
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->OTHER:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    .line 1268
    .local v20, "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    const/16 v0, 0xc

    move/from16 v27, v2

    .end local v2    # "field":I
    .local v27, "field":I
    const/4 v2, 0x4

    packed-switch v3, :pswitch_data_a26

    .line 1718
    :pswitch_7d
    move-object/from16 v12, p9

    move/from16 v23, v3

    move-wide v8, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    const/4 v7, 0x0

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v7    # "bufstart":I
    .local v6, "value":I
    .local v8, "date":J
    .local v23, "patternCharIndex":I
    .local v32, "tz":Landroid/icu/util/TimeZone;
    .local v33, "bufstart":I
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_973

    .line 1702
    .end local v8    # "date":J
    .end local v23    # "patternCharIndex":I
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .restart local v7    # "bufstart":I
    :pswitch_99
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    invoke-virtual {v0}, Landroid/icu/text/DateFormatSymbols;->getTimeSeparatorString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1703
    move-object/from16 v12, p9

    move/from16 v23, v3

    move-wide v8, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    const/4 v7, 0x0

    move v6, v1

    goto/16 :goto_973

    .line 1615
    :pswitch_af
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->getLocale()Landroid/icu/util/ULocale;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Landroid/icu/impl/DayPeriodRules;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/impl/DayPeriodRules;

    move-result-object v8

    .line 1616
    .local v8, "ruleSet":Landroid/icu/impl/DayPeriodRules;
    if-nez v8, :cond_e0

    .line 1622
    const/16 v2, 0x61

    const/16 v19, 0x42

    move-object/from16 v0, p0

    move/from16 v28, v1

    .end local v1    # "value":I
    .local v28, "value":I
    move-object/from16 v1, p1

    move/from16 v29, v3

    .end local v3    # "patternCharIndex":I
    .local v29, "patternCharIndex":I
    move/from16 v3, p3

    move-wide/from16 v30, v4

    .end local v4    # "date":J
    .local v30, "date":J
    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v32, v6

    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    move-object/from16 v6, p6

    move/from16 v33, v7

    .end local v7    # "bufstart":I
    .restart local v33    # "bufstart":I
    move-object/from16 v7, p7

    move-object/from16 v22, v8

    .end local v8    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .local v22, "ruleSet":Landroid/icu/impl/DayPeriodRules;
    move/from16 v8, v19

    move-object v12, v9

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    .line 1623
    return-void

    .line 1627
    .end local v22    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v30    # "date":J
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v7    # "bufstart":I
    .restart local v8    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    :cond_e0
    move/from16 v28, v1

    move/from16 v29, v3

    move-wide/from16 v30, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    move-object/from16 v22, v8

    move-object v12, v9

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .end local v7    # "bufstart":I
    .end local v8    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .restart local v22    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v30    # "date":J
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v33    # "bufstart":I
    move-object/from16 v9, p9

    const/16 v1, 0xb

    invoke-virtual {v9, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v8

    .line 1628
    .local v8, "hour":I
    const/4 v1, 0x0

    .line 1629
    .local v1, "minute":I
    const/4 v3, 0x0

    .line 1630
    .local v3, "second":I
    iget-boolean v4, v10, Landroid/icu/text/SimpleDateFormat;->hasMinute:Z

    if-eqz v4, :cond_ff

    invoke-virtual {v9, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    :cond_ff
    move/from16 v19, v1

    .line 1631
    .end local v1    # "minute":I
    .local v19, "minute":I
    iget-boolean v1, v10, Landroid/icu/text/SimpleDateFormat;->hasSecond:Z

    if-eqz v1, :cond_10b

    const/16 v1, 0xd

    invoke-virtual {v9, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v3

    :cond_10b
    move/from16 v21, v3

    .line 1635
    .end local v3    # "second":I
    .local v21, "second":I
    if-nez v8, :cond_11e

    if-nez v19, :cond_11e

    if-nez v21, :cond_11e

    invoke-virtual/range {v22 .. v22}, Landroid/icu/impl/DayPeriodRules;->hasMidnight()Z

    move-result v1

    if-eqz v1, :cond_11e

    .line 1636
    sget-object v0, Landroid/icu/impl/DayPeriodRules$DayPeriod;->MIDNIGHT:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    move-object/from16 v7, v22

    .local v0, "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    goto :goto_135

    .line 1637
    .end local v0    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    :cond_11e
    if-ne v8, v0, :cond_12f

    if-nez v19, :cond_12f

    if-nez v21, :cond_12f

    invoke-virtual/range {v22 .. v22}, Landroid/icu/impl/DayPeriodRules;->hasNoon()Z

    move-result v0

    if-eqz v0, :cond_12f

    .line 1638
    sget-object v0, Landroid/icu/impl/DayPeriodRules$DayPeriod;->NOON:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    move-object/from16 v7, v22

    .restart local v0    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    goto :goto_135

    .line 1640
    .end local v0    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    :cond_12f
    move-object/from16 v7, v22

    .end local v22    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .local v7, "ruleSet":Landroid/icu/impl/DayPeriodRules;
    invoke-virtual {v7, v8}, Landroid/icu/impl/DayPeriodRules;->getDayPeriodForHour(I)Landroid/icu/impl/DayPeriodRules$DayPeriod;

    move-result-object v0

    .line 1648
    .restart local v0    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    :goto_135
    nop

    .line 1649
    const/4 v1, 0x0

    .line 1652
    .local v1, "toAppend":Ljava/lang/String;
    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->AM:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v0, v3, :cond_164

    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->PM:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v0, v3, :cond_164

    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->MIDNIGHT:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v0, v3, :cond_164

    .line 1654
    invoke-virtual {v0}, Landroid/icu/impl/DayPeriodRules$DayPeriod;->ordinal()I

    move-result v3

    .line 1655
    .local v3, "index":I
    const/4 v4, 0x3

    if-gt v13, v4, :cond_151

    .line 1656
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v4, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    aget-object v1, v4, v3

    goto :goto_164

    .line 1657
    :cond_151
    if-eq v13, v2, :cond_15e

    const/4 v4, 0x5

    if-le v13, v4, :cond_157

    goto :goto_15e

    .line 1660
    :cond_157
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v4, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    aget-object v1, v4, v3

    goto :goto_164

    .line 1658
    :cond_15e
    :goto_15e
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v4, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    aget-object v1, v4, v3

    .line 1669
    .end local v3    # "index":I
    :cond_164
    :goto_164
    if-nez v1, :cond_19a

    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->MIDNIGHT:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v0, v3, :cond_16e

    sget-object v3, Landroid/icu/impl/DayPeriodRules$DayPeriod;->NOON:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-ne v0, v3, :cond_19a

    .line 1672
    :cond_16e
    invoke-virtual {v7, v8}, Landroid/icu/impl/DayPeriodRules;->getDayPeriodForHour(I)Landroid/icu/impl/DayPeriodRules$DayPeriod;

    move-result-object v0

    .line 1673
    invoke-virtual {v0}, Landroid/icu/impl/DayPeriodRules$DayPeriod;->ordinal()I

    move-result v3

    .line 1675
    .restart local v3    # "index":I
    const/4 v4, 0x3

    if-gt v13, v4, :cond_182

    .line 1676
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v3

    move-object v6, v0

    move-object v5, v1

    goto :goto_19c

    .line 1677
    :cond_182
    if-eq v13, v2, :cond_191

    const/4 v2, 0x5

    if-le v13, v2, :cond_188

    goto :goto_191

    .line 1680
    :cond_188
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v3

    move-object v6, v0

    move-object v5, v1

    goto :goto_19c

    .line 1678
    :cond_191
    :goto_191
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v3

    move-object v6, v0

    move-object v5, v1

    goto :goto_19c

    .line 1685
    .end local v3    # "index":I
    :cond_19a
    move-object v6, v0

    move-object v5, v1

    .end local v0    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    .end local v1    # "toAppend":Ljava/lang/String;
    .local v5, "toAppend":Ljava/lang/String;
    .local v6, "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    :goto_19c
    sget-object v0, Landroid/icu/impl/DayPeriodRules$DayPeriod;->AM:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v6, v0, :cond_1b4

    sget-object v0, Landroid/icu/impl/DayPeriodRules$DayPeriod;->PM:Landroid/icu/impl/DayPeriodRules$DayPeriod;

    if-eq v6, v0, :cond_1b4

    if-nez v5, :cond_1a7

    goto :goto_1b4

    .line 1695
    :cond_1a7
    invoke-virtual {v11, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1698
    move-object v12, v9

    move/from16 v6, v28

    move/from16 v23, v29

    move-wide/from16 v8, v30

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1691
    :cond_1b4
    :goto_1b4
    const/16 v2, 0x61

    const/16 v22, 0x42

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v23, v5

    .end local v5    # "toAppend":Ljava/lang/String;
    .local v23, "toAppend":Ljava/lang/String;
    move/from16 v5, p5

    move-object/from16 v24, v6

    .end local v6    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    .local v24, "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    move-object/from16 v6, p6

    move-object/from16 v25, v7

    .end local v7    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .local v25, "ruleSet":Landroid/icu/impl/DayPeriodRules;
    move-object/from16 v7, p7

    move/from16 v26, v8

    .end local v8    # "hour":I
    .local v26, "hour":I
    move/from16 v8, v22

    move-object v12, v9

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    .line 1692
    return-void

    .line 1575
    .end local v19    # "minute":I
    .end local v21    # "second":I
    .end local v23    # "toAppend":Ljava/lang/String;
    .end local v24    # "periodType":Landroid/icu/impl/DayPeriodRules$DayPeriod;
    .end local v25    # "ruleSet":Landroid/icu/impl/DayPeriodRules;
    .end local v26    # "hour":I
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v30    # "date":J
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .local v1, "value":I
    .local v3, "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_1d7
    move-object/from16 v12, p9

    move/from16 v28, v1

    move/from16 v29, v3

    move-wide/from16 v30, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .end local v7    # "bufstart":I
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v30    # "date":J
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v33    # "bufstart":I
    const/16 v1, 0xb

    invoke-virtual {v12, v1}, Landroid/icu/util/Calendar;->get(I)I

    move-result v9

    .line 1576
    .local v9, "hour":I
    const/4 v1, 0x0

    .line 1581
    .local v1, "toAppend":Ljava/lang/String;
    if-ne v9, v0, :cond_22f

    iget-boolean v3, v10, Landroid/icu/text/SimpleDateFormat;->hasMinute:Z

    if-eqz v3, :cond_1f6

    .line 1582
    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-nez v0, :cond_22f

    :cond_1f6
    iget-boolean v0, v10, Landroid/icu/text/SimpleDateFormat;->hasSecond:Z

    if-eqz v0, :cond_202

    .line 1583
    const/16 v0, 0xd

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    if-nez v0, :cond_22f

    .line 1587
    :cond_202
    const/16 v0, 0x9

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    .line 1589
    .end local v28    # "value":I
    .local v0, "value":I
    const/4 v3, 0x3

    if-gt v13, v3, :cond_215

    .line 1590
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->abbreviatedDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v0

    move/from16 v28, v0

    move-object v8, v1

    goto :goto_230

    .line 1591
    :cond_215
    if-eq v13, v2, :cond_225

    const/4 v2, 0x5

    if-le v13, v2, :cond_21b

    goto :goto_225

    .line 1594
    :cond_21b
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->narrowDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v0

    move/from16 v28, v0

    move-object v8, v1

    goto :goto_230

    .line 1592
    :cond_225
    :goto_225
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->wideDayPeriods:[Ljava/lang/String;

    aget-object v1, v2, v0

    move/from16 v28, v0

    move-object v8, v1

    goto :goto_230

    .line 1598
    .end local v0    # "value":I
    .restart local v28    # "value":I
    :cond_22f
    move-object v8, v1

    .end local v1    # "toAppend":Ljava/lang/String;
    .local v8, "toAppend":Ljava/lang/String;
    :goto_230
    if-nez v8, :cond_251

    .line 1604
    const/16 v2, 0x61

    const/16 v19, 0x62

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v7, 0x1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v34, v8

    .end local v8    # "toAppend":Ljava/lang/String;
    .local v34, "toAppend":Ljava/lang/String;
    move/from16 v8, v19

    move/from16 v19, v9

    .end local v9    # "hour":I
    .local v19, "hour":I
    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Landroid/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIIILandroid/icu/text/DisplayContext;Ljava/text/FieldPosition;CLandroid/icu/util/Calendar;)V

    goto :goto_25b

    .line 1606
    .end local v19    # "hour":I
    .end local v34    # "toAppend":Ljava/lang/String;
    .restart local v8    # "toAppend":Ljava/lang/String;
    .restart local v9    # "hour":I
    :cond_251
    move-object/from16 v34, v8

    move/from16 v19, v9

    .end local v8    # "toAppend":Ljava/lang/String;
    .end local v9    # "hour":I
    .restart local v19    # "hour":I
    .restart local v34    # "toAppend":Ljava/lang/String;
    move-object/from16 v1, v34

    .end local v34    # "toAppend":Ljava/lang/String;
    .restart local v1    # "toAppend":Ljava/lang/String;
    invoke-virtual {v11, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1609
    nop

    .line 1722
    .end local v1    # "toAppend":Ljava/lang/String;
    .end local v19    # "hour":I
    :goto_25b
    move-object/from16 v0, v20

    move/from16 v1, v28

    move/from16 v23, v29

    move-wide/from16 v8, v30

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1507
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v30    # "date":J
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .local v1, "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v7    # "bufstart":I
    :pswitch_266
    move-object/from16 v12, p9

    move/from16 v28, v1

    move/from16 v29, v3

    move-wide/from16 v30, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .end local v7    # "bufstart":I
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v30    # "date":J
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v33    # "bufstart":I
    const/4 v6, 0x1

    if-ne v13, v6, :cond_286

    .line 1509
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    move-wide/from16 v8, v30

    move-object/from16 v7, v32

    .end local v30    # "date":J
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .local v8, "date":J
    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_2cb

    .line 1510
    .end local v7    # "tz":Landroid/icu/util/TimeZone;
    .end local v8    # "date":J
    .restart local v30    # "date":J
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    :cond_286
    move-wide/from16 v8, v30

    move-object/from16 v7, v32

    .end local v30    # "date":J
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v7    # "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    const/4 v0, 0x2

    if-ne v13, v0, :cond_29a

    .line 1512
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_2cb

    .line 1513
    :cond_29a
    const/4 v0, 0x3

    if-ne v13, v0, :cond_2aa

    .line 1515
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_LOCAL_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_2cb

    .line 1516
    :cond_2aa
    if-ne v13, v2, :cond_2b9

    .line 1518
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_2cb

    .line 1519
    :cond_2b9
    const/4 v0, 0x5

    if-ne v13, v0, :cond_2c9

    .line 1521
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_2cb

    .line 1519
    :cond_2c9
    move-object/from16 v0, v17

    .line 1523
    .end local v17    # "result":Ljava/lang/String;
    .local v0, "result":Ljava/lang/String;
    :goto_2cb
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1524
    move-object/from16 v17, v0

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v1, v28

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1488
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_2db
    move-object/from16 v12, p9

    move/from16 v28, v1

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    const/4 v6, 0x1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-ne v13, v6, :cond_2f5

    .line 1490
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_336

    .line 1491
    :cond_2f5
    const/4 v0, 0x2

    if-ne v13, v0, :cond_305

    .line 1493
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_336

    .line 1494
    :cond_305
    const/4 v0, 0x3

    if-ne v13, v0, :cond_315

    .line 1496
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FIXED:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_336

    .line 1497
    :cond_315
    if-ne v13, v2, :cond_324

    .line 1499
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_336

    .line 1500
    :cond_324
    const/4 v0, 0x5

    if-ne v13, v0, :cond_334

    .line 1502
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_336

    .line 1500
    :cond_334
    move-object/from16 v0, v17

    .line 1504
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    :goto_336
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1505
    move-object/from16 v17, v0

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v1, v28

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1478
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_346
    move-object/from16 v12, p9

    move/from16 v28, v1

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    const/4 v6, 0x1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-ne v13, v6, :cond_360

    .line 1480
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_371

    .line 1481
    :cond_360
    if-ne v13, v2, :cond_36f

    .line 1483
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_371

    .line 1481
    :cond_36f
    move-object/from16 v0, v17

    .line 1485
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    :goto_371
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1486
    move-object/from16 v17, v0

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v1, v28

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1287
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v28    # "value":I
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_381
    move-object/from16 v12, p9

    move/from16 v28, v1

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    const/4 v6, 0x1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v28    # "value":I
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    if-eqz v0, :cond_3ac

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    array-length v0, v0

    move/from16 v5, v28

    .end local v28    # "value":I
    .local v5, "value":I
    if-gt v5, v0, :cond_3ae

    .line 1288
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortYearNames:[Ljava/lang/String;

    add-int/lit8 v1, v5, -0x1

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1289
    move v6, v5

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1287
    .end local v5    # "value":I
    .restart local v28    # "value":I
    :cond_3ac
    move/from16 v5, v28

    .end local v28    # "value":I
    .restart local v5    # "value":I
    :cond_3ae
    move v6, v5

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_8d1

    .line 1461
    .end local v5    # "value":I
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_3b6
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move v5, v1

    move-object v7, v6

    const/4 v6, 0x1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v5    # "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-ne v13, v6, :cond_3cf

    .line 1463
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ZONE_ID_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_402

    .line 1464
    :cond_3cf
    const/4 v0, 0x2

    if-ne v13, v0, :cond_3df

    .line 1466
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ZONE_ID:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_402

    .line 1467
    :cond_3df
    const/4 v0, 0x3

    if-ne v13, v0, :cond_3ef

    .line 1469
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->EXEMPLAR_LOCATION:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    goto :goto_402

    .line 1470
    :cond_3ef
    if-ne v13, v2, :cond_400

    .line 1472
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    .line 1473
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->ZONE_LONG:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v0, v17

    goto :goto_402

    .line 1470
    :cond_400
    move-object/from16 v0, v17

    .line 1475
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    :goto_402
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1476
    move-object/from16 v17, v0

    move v1, v5

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1560
    .end local v0    # "result":Ljava/lang/String;
    .end local v5    # "value":I
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_411
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move v5, v1

    move-object v7, v6

    const/4 v6, 0x1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .restart local v5    # "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x5

    if-lt v13, v0, :cond_42f

    .line 1561
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneNarrowQuarters:[Ljava/lang/String;

    div-int/lit8 v1, v5, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move v6, v5

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1562
    :cond_42f
    if-ne v13, v2, :cond_442

    .line 1563
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneQuarters:[Ljava/lang/String;

    div-int/lit8 v1, v5, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move v6, v5

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1564
    :cond_442
    const/4 v0, 0x3

    if-ne v13, v0, :cond_456

    .line 1565
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortQuarters:[Ljava/lang/String;

    div-int/lit8 v1, v5, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move v6, v5

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1567
    :cond_456
    div-int/lit8 v1, v5, 0x3

    add-int/lit8 v3, v1, 0x1

    const v19, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move/from16 v4, p3

    move v6, v5

    .end local v5    # "value":I
    .local v6, "value":I
    move/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1569
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1549
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_472
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x5

    if-lt v13, v0, :cond_48e

    .line 1550
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->narrowQuarters:[Ljava/lang/String;

    div-int/lit8 v1, v6, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1551
    :cond_48e
    if-ne v13, v2, :cond_4a0

    .line 1552
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->quarters:[Ljava/lang/String;

    div-int/lit8 v1, v6, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1553
    :cond_4a0
    const/4 v0, 0x3

    if-ne v13, v0, :cond_4b3

    .line 1554
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortQuarters:[Ljava/lang/String;

    div-int/lit8 v1, v6, 0x3

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1556
    :cond_4b3
    div-int/lit8 v1, v6, 0x3

    const/4 v0, 0x1

    add-int/lit8 v3, v1, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1558
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1527
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_4cd
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x3

    if-ge v13, v0, :cond_4ee

    .line 1528
    const/4 v4, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1529
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1533
    :cond_4ee
    const/4 v0, 0x7

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .line 1534
    .end local v6    # "value":I
    .restart local v1    # "value":I
    const/4 v0, 0x5

    if-ne v13, v0, :cond_508

    .line 1535
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneNarrowWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1536
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_NARROW:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1537
    :cond_508
    if-ne v13, v2, :cond_51c

    .line 1538
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1539
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_STANDALONE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1540
    :cond_51c
    const/4 v0, 0x6

    if-ne v13, v0, :cond_537

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShorterWeekdays:[Ljava/lang/String;

    if-eqz v0, :cond_537

    .line 1541
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShorterWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1542
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_STANDALONE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1544
    :cond_537
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1545
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_STANDALONE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    .line 1547
    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1449
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_549
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x1

    if-ne v13, v0, :cond_564

    .line 1451
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    .line 1452
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->METAZONE_SHORT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v0, v17

    goto :goto_577

    .line 1453
    :cond_564
    if-ne v13, v2, :cond_575

    .line 1455
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v17

    .line 1456
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->METAZONE_LONG:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v0, v17

    goto :goto_577

    .line 1453
    :cond_575
    move-object/from16 v0, v17

    .line 1458
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    :goto_577
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1459
    move-object/from16 v17, v0

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1436
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_586
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-ge v13, v2, :cond_59c

    .line 1438
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_BASIC_LOCAL_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    goto :goto_5b4

    .line 1439
    .end local v0    # "result":Ljava/lang/String;
    .restart local v17    # "result":Ljava/lang/String;
    :cond_59c
    const/4 v0, 0x5

    if-ne v13, v0, :cond_5aa

    .line 1441
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->ISO_EXTENDED_FULL:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    goto :goto_5b4

    .line 1444
    .end local v0    # "result":Ljava/lang/String;
    .restart local v17    # "result":Ljava/lang/String;
    :cond_5aa
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .line 1446
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    :goto_5b4
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1447
    move-object/from16 v17, v0

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1383
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_5c3
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x3

    if-ge v13, v0, :cond_5e5

    .line 1384
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1385
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1389
    :cond_5e5
    const/4 v0, 0x7

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    .end local v6    # "value":I
    .restart local v1    # "value":I
    goto/16 :goto_69b

    .line 1425
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_5ec
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-ge v13, v2, :cond_606

    .line 1427
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .line 1428
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    sget-object v1, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->METAZONE_SHORT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v20, v1

    .end local v20    # "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    .local v1, "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    goto :goto_614

    .line 1430
    .end local v0    # "result":Ljava/lang/String;
    .end local v1    # "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    .restart local v17    # "result":Ljava/lang/String;
    .restart local v20    # "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    :cond_606
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/SimpleDateFormat;->tzFormat()Landroid/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Landroid/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Landroid/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v7, v8, v9}, Landroid/icu/text/TimeZoneFormat;->format(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .line 1431
    .end local v17    # "result":Ljava/lang/String;
    .restart local v0    # "result":Ljava/lang/String;
    sget-object v1, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->METAZONE_LONG:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v20, v1

    .line 1433
    :goto_614
    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1434
    move-object/from16 v17, v0

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1415
    .end local v0    # "result":Ljava/lang/String;
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .local v1, "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    .restart local v17    # "result":Ljava/lang/String;
    :pswitch_623
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-nez v6, :cond_64d

    .line 1416
    nop

    .line 1417
    const/16 v0, 0xa

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->getLeastMaximum(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v3, v0, 0x1

    .line 1416
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1420
    :cond_64d
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1422
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1408
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_663
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    const/4 v0, 0x5

    if-lt v13, v0, :cond_684

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->ampmsNarrow:[Ljava/lang/String;

    if-nez v0, :cond_676

    goto :goto_684

    .line 1411
    :cond_676
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->ampmsNarrow:[Ljava/lang/String;

    invoke-static {v0, v6, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1413
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1409
    :cond_684
    :goto_684
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->ampms:[Ljava/lang/String;

    invoke-static {v0, v6, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1268
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_692
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .line 1392
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    :goto_69b
    const/4 v0, 0x5

    if-ne v13, v0, :cond_6b0

    .line 1393
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->narrowWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1394
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_NARROW:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1395
    :cond_6b0
    if-ne v13, v2, :cond_6c4

    .line 1396
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->weekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1397
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_FORMAT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1398
    :cond_6c4
    const/4 v0, 0x6

    if-ne v13, v0, :cond_6df

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shorterWeekdays:[Ljava/lang/String;

    if-eqz v0, :cond_6df

    .line 1399
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shorterWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1400
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_FORMAT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1402
    :cond_6df
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortWeekdays:[Ljava/lang/String;

    invoke-static {v0, v1, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1403
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->DAY_FORMAT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    .line 1405
    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1367
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .restart local v6    # "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_6f1
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    const/4 v1, 0x3

    invoke-static {v1, v13}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 1368
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    .line 1369
    const/4 v0, 0x1

    if-ne v13, v0, :cond_712

    .line 1370
    div-int/lit8 v1, v6, 0x64

    .end local v6    # "value":I
    .restart local v1    # "value":I
    goto :goto_719

    .line 1371
    .end local v1    # "value":I
    .restart local v6    # "value":I
    :cond_712
    const/4 v0, 0x2

    if-ne v13, v0, :cond_718

    .line 1372
    div-int/lit8 v1, v6, 0xa

    .end local v6    # "value":I
    .restart local v1    # "value":I
    goto :goto_719

    .line 1371
    .end local v1    # "value":I
    .restart local v6    # "value":I
    :cond_718
    move v1, v6

    .line 1374
    .end local v6    # "value":I
    .restart local v1    # "value":I
    :goto_719
    new-instance v0, Ljava/text/FieldPosition;

    const/4 v2, -0x1

    invoke-direct {v0, v2}, Ljava/text/FieldPosition;-><init>(I)V

    .line 1375
    .local v0, "p":Ljava/text/FieldPosition;
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4, v11, v0}, Landroid/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 1376
    const/4 v2, 0x3

    if-le v13, v2, :cond_736

    .line 1377
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    add-int/lit8 v3, v13, -0x3

    invoke-virtual {v2, v3}, Landroid/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 1378
    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4, v11, v0}, Landroid/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 1381
    .end local v0    # "p":Ljava/text/FieldPosition;
    :cond_736
    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1356
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_73f
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    if-nez v6, :cond_769

    .line 1357
    nop

    .line 1358
    const/16 v0, 0xb

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->getMaximum(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v3, v0, 0x1

    .line 1357
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1361
    :cond_769
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1363
    move-object/from16 v32, v7

    move/from16 v23, v29

    const/4 v7, 0x0

    goto/16 :goto_973

    .line 1312
    .end local v8    # "date":J
    .end local v29    # "patternCharIndex":I
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_77f
    move-object/from16 v12, p9

    move/from16 v29, v3

    move-wide v8, v4

    move/from16 v33, v7

    move-object v7, v6

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .local v6, "value":I
    .local v7, "tz":Landroid/icu/util/TimeZone;
    .restart local v8    # "date":J
    .restart local v29    # "patternCharIndex":I
    .restart local v33    # "bufstart":I
    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hebrew"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b6

    .line 1313
    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Landroid/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v0

    .line 1314
    .local v0, "isLeap":Z
    if-eqz v0, :cond_7a8

    const/4 v1, 0x6

    if-ne v6, v1, :cond_7a8

    const/4 v1, 0x3

    if-lt v13, v1, :cond_7a8

    .line 1315
    const/16 v1, 0xd

    .end local v6    # "value":I
    .restart local v1    # "value":I
    goto :goto_7a9

    .line 1317
    .end local v1    # "value":I
    .restart local v6    # "value":I
    :cond_7a8
    move v1, v6

    .end local v6    # "value":I
    .restart local v1    # "value":I
    :goto_7a9
    if-nez v0, :cond_7b5

    const/4 v3, 0x6

    if-lt v1, v3, :cond_7b5

    const/4 v3, 0x3

    if-ge v13, v3, :cond_7b5

    .line 1318
    add-int/lit8 v1, v1, -0x1

    move v6, v1

    goto :goto_7b6

    .line 1321
    .end local v0    # "isLeap":Z
    :cond_7b5
    move v6, v1

    .end local v1    # "value":I
    .restart local v6    # "value":I
    :cond_7b6
    :goto_7b6
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    if-eqz v0, :cond_7cb

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_7cb

    .line 1322
    const/16 v0, 0x16

    invoke-virtual {v12, v0}, Landroid/icu/util/Calendar;->get(I)I

    move-result v0

    goto :goto_7cc

    :cond_7cb
    const/4 v0, 0x0

    :goto_7cc
    move/from16 v19, v0

    .line 1324
    .local v19, "isLeapMonth":I
    const/16 v21, 0x0

    const/4 v0, 0x5

    if-ne v13, v0, :cond_808

    .line 1325
    move/from16 v5, v29

    const/4 v0, 0x2

    .end local v29    # "patternCharIndex":I
    .local v5, "patternCharIndex":I
    if-ne v5, v0, :cond_7ea

    .line 1326
    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->narrowMonths:[Ljava/lang/String;

    if-eqz v19, :cond_7e4

    iget-object v2, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v2, v2, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    aget-object v21, v2, v0

    :cond_7e4
    move-object/from16 v0, v21

    invoke-static {v1, v6, v11, v0}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    goto :goto_7fc

    .line 1328
    :cond_7ea
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneNarrowMonths:[Ljava/lang/String;

    if-eqz v19, :cond_7f7

    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v2, 0x5

    aget-object v21, v1, v2

    :cond_7f7
    move-object/from16 v1, v21

    invoke-static {v0, v6, v11, v1}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1330
    :goto_7fc
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->MONTH_NARROW:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move/from16 v23, v5

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    const/4 v7, 0x0

    goto/16 :goto_976

    .line 1331
    .end local v5    # "patternCharIndex":I
    .restart local v29    # "patternCharIndex":I
    :cond_808
    move/from16 v5, v29

    .end local v29    # "patternCharIndex":I
    .restart local v5    # "patternCharIndex":I
    if-ne v13, v2, :cond_84e

    .line 1332
    const/4 v0, 0x2

    if-ne v5, v0, :cond_82f

    .line 1333
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->months:[Ljava/lang/String;

    if-eqz v19, :cond_81d

    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v21, v1, v4

    goto :goto_81e

    :cond_81d
    const/4 v4, 0x0

    :goto_81e
    move-object/from16 v1, v21

    invoke-static {v0, v6, v11, v1}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1334
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->MONTH_FORMAT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move/from16 v23, v5

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move v7, v4

    goto/16 :goto_976

    .line 1336
    :cond_82f
    const/4 v4, 0x0

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneMonths:[Ljava/lang/String;

    if-eqz v19, :cond_83d

    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v3, 0x3

    aget-object v21, v1, v3

    :cond_83d
    move-object/from16 v1, v21

    invoke-static {v0, v6, v11, v1}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1337
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->MONTH_STANDALONE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move/from16 v23, v5

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move v7, v4

    goto/16 :goto_976

    .line 1339
    :cond_84e
    const/4 v3, 0x3

    const/4 v4, 0x0

    if-ne v13, v3, :cond_890

    .line 1340
    const/4 v0, 0x2

    if-ne v5, v0, :cond_873

    .line 1341
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->shortMonths:[Ljava/lang/String;

    if-eqz v19, :cond_862

    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v21, v1, v2

    :cond_862
    move-object/from16 v1, v21

    invoke-static {v0, v6, v11, v1}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1342
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->MONTH_FORMAT:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move/from16 v23, v5

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move v7, v4

    goto/16 :goto_976

    .line 1344
    :cond_873
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->standaloneShortMonths:[Ljava/lang/String;

    if-eqz v19, :cond_87f

    iget-object v1, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    aget-object v21, v1, v2

    :cond_87f
    move-object/from16 v1, v21

    invoke-static {v0, v6, v11, v1}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1345
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->MONTH_STANDALONE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move/from16 v23, v5

    move v1, v6

    move-object/from16 v32, v7

    move-object/from16 v0, v20

    move v7, v4

    goto/16 :goto_976

    .line 1348
    :cond_890
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 1349
    .local v2, "monthNumber":Ljava/lang/StringBuffer;
    add-int/lit8 v3, v6, 0x1

    const v22, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v32, v7

    move v7, v4

    .end local v7    # "tz":Landroid/icu/util/TimeZone;
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    move/from16 v4, p3

    move/from16 v23, v5

    .end local v5    # "patternCharIndex":I
    .local v23, "patternCharIndex":I
    move/from16 v5, v22

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1350
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    .line 1351
    .local v1, "monthNumberStrings":[Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v7

    .line 1352
    if-eqz v19, :cond_8bc

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->leapMonthPatterns:[Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v21, v0, v3

    :cond_8bc
    move-object/from16 v0, v21

    invoke-static {v1, v7, v11, v0}, Landroid/icu/text/SimpleDateFormat;->safeAppendWithMonthPattern([Ljava/lang/String;ILjava/lang/StringBuffer;Ljava/lang/String;)V

    .line 1354
    .end local v1    # "monthNumberStrings":[Ljava/lang/String;
    .end local v2    # "monthNumber":Ljava/lang/StringBuffer;
    move v1, v6

    move-object/from16 v0, v20

    goto/16 :goto_976

    .line 1268
    .end local v8    # "date":J
    .end local v19    # "isLeapMonth":I
    .end local v23    # "patternCharIndex":I
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .local v1, "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .local v7, "bufstart":I
    :pswitch_8c6
    move-object/from16 v12, p9

    move/from16 v23, v3

    move-wide v8, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    const/4 v7, 0x0

    move v6, v1

    .line 1294
    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v7    # "bufstart":I
    .local v6, "value":I
    .restart local v8    # "date":J
    .restart local v23    # "patternCharIndex":I
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v33    # "bufstart":I
    :goto_8d1
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-eqz v0, :cond_8f4

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    const-string v1, "hebr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_8e9

    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    const-string v1, "y=hebr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_8f4

    :cond_8e9
    const/16 v0, 0x1388

    if-le v6, v0, :cond_8f4

    const/16 v0, 0x1770

    if-ge v6, v0, :cond_8f4

    .line 1296
    add-int/lit16 v1, v6, -0x1388

    move v6, v1

    .line 1304
    :cond_8f4
    const/4 v0, 0x2

    if-ne v13, v0, :cond_905

    .line 1305
    const/4 v4, 0x2

    const/4 v5, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_973

    .line 1307
    :cond_905
    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1309
    goto/16 :goto_973

    .line 1270
    .end local v8    # "date":J
    .end local v23    # "patternCharIndex":I
    .end local v32    # "tz":Landroid/icu/util/TimeZone;
    .end local v33    # "bufstart":I
    .restart local v1    # "value":I
    .restart local v3    # "patternCharIndex":I
    .restart local v4    # "date":J
    .local v6, "tz":Landroid/icu/util/TimeZone;
    .restart local v7    # "bufstart":I
    :pswitch_916
    move-object/from16 v12, p9

    move/from16 v23, v3

    move-wide v8, v4

    move-object/from16 v32, v6

    move/from16 v33, v7

    const/4 v7, 0x0

    move v6, v1

    .end local v1    # "value":I
    .end local v3    # "patternCharIndex":I
    .end local v4    # "date":J
    .end local v7    # "bufstart":I
    .local v6, "value":I
    .restart local v8    # "date":J
    .restart local v23    # "patternCharIndex":I
    .restart local v32    # "tz":Landroid/icu/util/TimeZone;
    .restart local v33    # "bufstart":I
    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "chinese"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_966

    invoke-virtual/range {p9 .. p9}, Landroid/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dangi"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_93a

    goto :goto_966

    .line 1274
    :cond_93a
    const/4 v0, 0x5

    if-ne v13, v0, :cond_94a

    .line 1275
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->narrowEras:[Ljava/lang/String;

    invoke-static {v0, v6, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1276
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->ERA_NARROW:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move v1, v6

    move-object/from16 v0, v20

    goto :goto_976

    .line 1277
    :cond_94a
    if-ne v13, v2, :cond_959

    .line 1278
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->eraNames:[Ljava/lang/String;

    invoke-static {v0, v6, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1279
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->ERA_WIDE:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    move v1, v6

    move-object/from16 v0, v20

    goto :goto_976

    .line 1281
    :cond_959
    iget-object v0, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v0, v0, Landroid/icu/text/DateFormatSymbols;->eras:[Ljava/lang/String;

    invoke-static {v0, v6, v11}, Landroid/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1282
    sget-object v20, Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;->ERA_ABBREV:Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;

    .line 1285
    move v1, v6

    move-object/from16 v0, v20

    goto :goto_976

    .line 1272
    :cond_966
    :goto_966
    const/4 v4, 0x1

    const/16 v5, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p1

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/SimpleDateFormat;->zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    .line 1722
    :goto_973
    move v1, v6

    move-object/from16 v0, v20

    .end local v6    # "value":I
    .end local v20    # "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    .local v0, "capContextUsageType":Landroid/icu/text/DateFormatSymbols$CapitalizationContextUsage;
    .restart local v1    # "value":I
    :goto_976
    if-nez p5, :cond_9e1

    if-eqz v15, :cond_9e1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    move/from16 v3, v33

    .end local v33    # "bufstart":I
    .local v3, "bufstart":I
    if-le v2, v3, :cond_9e3

    .line 1723
    invoke-virtual {v11, v3}, Ljava/lang/StringBuffer;->codePointAt(I)I

    move-result v2

    invoke-static {v2}, Landroid/icu/lang/UCharacter;->isLowerCase(I)Z

    move-result v2

    if-eqz v2, :cond_9e3

    .line 1724
    const/4 v2, 0x0

    .line 1725
    .local v2, "titlecase":Z
    sget-object v4, Landroid/icu/text/SimpleDateFormat$1;->$SwitchMap$android$icu$text$DisplayContext:[I

    invoke-virtual/range {p6 .. p6}, Landroid/icu/text/DisplayContext;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_a76

    goto :goto_9b7

    .line 1731
    :pswitch_999
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v4, Landroid/icu/text/DateFormatSymbols;->capitalization:Ljava/util/Map;

    if-eqz v4, :cond_9b7

    .line 1732
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v4, v4, Landroid/icu/text/DateFormatSymbols;->capitalization:Ljava/util/Map;

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Z

    .line 1733
    .local v4, "transforms":[Z
    sget-object v5, Landroid/icu/text/DisplayContext;->CAPITALIZATION_FOR_UI_LIST_OR_MENU:Landroid/icu/text/DisplayContext;

    if-ne v15, v5, :cond_9b0

    .line 1734
    aget-boolean v5, v4, v7

    goto :goto_9b3

    :cond_9b0
    const/4 v5, 0x1

    aget-boolean v5, v4, v5

    :goto_9b3
    move v2, v5

    .line 1735
    .end local v4    # "transforms":[Z
    goto :goto_9b7

    .line 1727
    :pswitch_9b5
    const/4 v2, 0x1

    .line 1728
    nop

    .line 1740
    :cond_9b7
    :goto_9b7
    if-eqz v2, :cond_9e3

    .line 1741
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    if-nez v4, :cond_9c5

    .line 1743
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    invoke-static {v4}, Landroid/icu/text/BreakIterator;->getSentenceInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;

    move-result-object v4

    iput-object v4, v10, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    .line 1747
    :cond_9c5
    iget-object v4, v10, Landroid/icu/text/SimpleDateFormat;->capitalizationBrkIter:Landroid/icu/text/BreakIterator;

    invoke-virtual {v4}, Landroid/icu/text/BreakIterator;->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/icu/text/BreakIterator;

    .line 1748
    .local v4, "mutableCapitalizationBrkIter":Landroid/icu/text/BreakIterator;
    invoke-virtual {v11, v3}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1749
    .local v5, "firstField":Ljava/lang/String;
    iget-object v6, v10, Landroid/icu/text/SimpleDateFormat;->locale:Landroid/icu/util/ULocale;

    const/16 v7, 0x300

    invoke-static {v6, v5, v4, v7}, Landroid/icu/lang/UCharacter;->toTitleCase(Landroid/icu/util/ULocale;Ljava/lang/String;Landroid/icu/text/BreakIterator;I)Ljava/lang/String;

    move-result-object v6

    .line 1751
    .local v6, "firstFieldTitleCase":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v11, v3, v7, v6}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9e3

    .line 1722
    .end local v2    # "titlecase":Z
    .end local v3    # "bufstart":I
    .end local v4    # "mutableCapitalizationBrkIter":Landroid/icu/text/BreakIterator;
    .end local v5    # "firstField":Ljava/lang/String;
    .end local v6    # "firstFieldTitleCase":Ljava/lang/String;
    .restart local v33    # "bufstart":I
    :cond_9e1
    move/from16 v3, v33

    .line 1756
    .end local v33    # "bufstart":I
    .restart local v3    # "bufstart":I
    :cond_9e3
    :goto_9e3
    invoke-static/range {p8 .. p8}, Landroid/icu/text/SimpleDateFormat;->getIndexFromChar(C)I

    move-result v2

    .line 1757
    .local v2, "outputCharIndex":I
    invoke-virtual/range {p7 .. p7}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v4

    invoke-virtual/range {p7 .. p7}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v5

    if-ne v4, v5, :cond_a23

    .line 1758
    invoke-virtual/range {p7 .. p7}, Ljava/text/FieldPosition;->getField()I

    move-result v4

    sget-object v5, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

    aget v5, v5, v2

    if-ne v4, v5, :cond_a0a

    .line 1759
    move-object/from16 v4, p7

    invoke-virtual {v4, v14}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1760
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    add-int/2addr v5, v14

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_a25

    .line 1761
    :cond_a0a
    move-object/from16 v4, p7

    invoke-virtual/range {p7 .. p7}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v5

    sget-object v6, Landroid/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Landroid/icu/text/DateFormat$Field;

    aget-object v6, v6, v2

    if-ne v5, v6, :cond_a25

    .line 1763
    invoke-virtual {v4, v14}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1764
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    add-int/2addr v5, v14

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_a25

    .line 1757
    :cond_a23
    move-object/from16 v4, p7

    .line 1767
    :cond_a25
    :goto_a25
    return-void

    :pswitch_data_a26
    .packed-switch 0x0
        :pswitch_916
        :pswitch_8c6
        :pswitch_77f
        :pswitch_7d
        :pswitch_73f
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_6f1
        :pswitch_692
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_663
        :pswitch_623
        :pswitch_7d
        :pswitch_5ec
        :pswitch_8c6
        :pswitch_5c3
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_586
        :pswitch_549
        :pswitch_4cd
        :pswitch_77f
        :pswitch_472
        :pswitch_411
        :pswitch_3b6
        :pswitch_381
        :pswitch_346
        :pswitch_2db
        :pswitch_266
        :pswitch_7d
        :pswitch_1d7
        :pswitch_af
        :pswitch_99
    .end packed-switch

    :pswitch_data_a76
    .packed-switch 0x1
        :pswitch_9b5
        :pswitch_999
        :pswitch_999
    .end packed-switch
.end method

.method protected whitelist test-api subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;)I
    .registers 20
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "ch"    # C
    .param p4, "count"    # I
    .param p5, "obeyCount"    # Z
    .param p6, "allowNegative"    # Z
    .param p7, "ambiguousYear"    # [Z
    .param p8, "cal"    # Landroid/icu/util/Calendar;

    .line 2828
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v10}, Landroid/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;Landroid/icu/text/MessageFormat;Landroid/icu/util/Output;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toLocalizedPattern()Ljava/lang/String;
    .registers 4

    .line 3665
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    iget-object v1, p0, Landroid/icu/text/SimpleDateFormat;->formatData:Landroid/icu/text/DateFormatSymbols;

    iget-object v1, v1, Landroid/icu/text/DateFormatSymbols;->localPatternChars:Ljava/lang/String;

    const-string v2, "GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB"

    invoke-direct {p0, v0, v2, v1}, Landroid/icu/text/SimpleDateFormat;->translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toPattern()Ljava/lang/String;
    .registers 2

    .line 3652
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method protected whitelist test-api zeroPaddingNumber(JII)Ljava/lang/String;
    .registers 6
    .param p1, "value"    # J
    .param p3, "minDigits"    # I
    .param p4, "maxDigits"    # I

    .line 2008
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    invoke-virtual {v0, p3}, Landroid/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 2009
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    invoke-virtual {v0, p4}, Landroid/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    .line 2010
    iget-object v0, p0, Landroid/icu/text/SimpleDateFormat;->numberFormat:Landroid/icu/text/NumberFormat;

    invoke-virtual {v0, p1, p2}, Landroid/icu/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected greylist-max-o zeroPaddingNumber(Landroid/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V
    .registers 10
    .param p1, "nf"    # Landroid/icu/text/NumberFormat;
    .param p2, "buf"    # Ljava/lang/StringBuffer;
    .param p3, "value"    # I
    .param p4, "minDigits"    # I
    .param p5, "maxDigits"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1903
    iget-boolean v0, p0, Landroid/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    if-eqz v0, :cond_a

    if-ltz p3, :cond_a

    .line 1904
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/icu/text/SimpleDateFormat;->fastZeroPaddingNumber(Ljava/lang/StringBuffer;III)V

    goto :goto_1a

    .line 1906
    :cond_a
    invoke-virtual {p1, p4}, Landroid/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 1907
    invoke-virtual {p1, p5}, Landroid/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    .line 1908
    int-to-long v0, p3

    new-instance v2, Ljava/text/FieldPosition;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Ljava/text/FieldPosition;-><init>(I)V

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 1910
    :goto_1a
    return-void
.end method
