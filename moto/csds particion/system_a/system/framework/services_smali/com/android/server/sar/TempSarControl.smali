.class public Lcom/android/server/sar/TempSarControl;
.super Ljava/lang/Object;
.source "TempSarControl.java"


# static fields
.field private static final GET_TEMP_DELAY:I = 0x7d0

.field private static final TAG:Ljava/lang/String; = "TempSarControl"

.field private static final TEMP_PATH:Ljava/lang/String; = "/sys/class/thermal/thermal_zone11/temp"

.field private static final TEMP_TABLE:I = 0xa

.field private static mGetTempCount:I

.field private static sInstance:Lcom/android/server/sar/TempSarControl;


# instance fields
.field private final DEBUG:Z

.field private mAllCountTemps:[I

.field private mContext:Landroid/content/Context;

.field mGetTempRunnable:Ljava/lang/Runnable;

.field private mHandler:Landroid/os/Handler;

.field private mIsReduceTempRf:Z

.field private mIsRestoreTempRf:Z

.field private final mTestHighTemp:Ljava/lang/String;

.field private final mTestLowTemp:Ljava/lang/String;

.field private final mTestMaxCount:Ljava/lang/String;

.field private final mTestTemp:Ljava/lang/String;

.field private modemSarUtils:Lcom/android/server/sar/ModemSarUtils;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/sar/TempSarControl;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/TempSarControl;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetAvgTempAndReduceRf(Lcom/android/server/sar/TempSarControl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/TempSarControl;->getAvgTempAndReduceRf()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTempMaxCount(Lcom/android/server/sar/TempSarControl;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/TempSarControl;->getTempMaxCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadTemp(Lcom/android/server/sar/TempSarControl;Ljava/lang/String;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/TempSarControl;->readTemp(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetmGetTempCount()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputmGetTempCount(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    const/4 v0, 0x0

    sput v0, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string/jumbo v0, "persist.jcf.ft.temp.test"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mTestTemp:Ljava/lang/String;

    .line 36
    const-string/jumbo v0, "persist.jcf.ft.temp.high"

    const-string v1, "59"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mTestHighTemp:Ljava/lang/String;

    .line 37
    const-string/jumbo v0, "persist.jcf.ft.temp.low"

    const-string v1, "52"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mTestLowTemp:Ljava/lang/String;

    .line 38
    const-string/jumbo v0, "persist.jcf.ft.temp.count"

    const-string v1, "15"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mTestMaxCount:Ljava/lang/String;

    .line 39
    const-string/jumbo v0, "persist.jcf.ft.sar.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/sar/TempSarControl;->DEBUG:Z

    .line 76
    new-instance v0, Lcom/android/server/sar/TempSarControl$1;

    invoke-direct {v0, p0}, Lcom/android/server/sar/TempSarControl$1;-><init>(Lcom/android/server/sar/TempSarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mGetTempRunnable:Ljava/lang/Runnable;

    .line 49
    iput-object p1, p0, Lcom/android/server/sar/TempSarControl;->mContext:Landroid/content/Context;

    .line 50
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "TempSarControl"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 51
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 52
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/sar/TempSarControl;->mHandler:Landroid/os/Handler;

    .line 53
    iget-object v1, p0, Lcom/android/server/sar/TempSarControl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sar/TempSarControl;->modemSarUtils:Lcom/android/server/sar/ModemSarUtils;

    .line 54
    return-void
.end method

.method private convertStringToInt(Ljava/lang/String;)I
    .registers 5
    .param p1, "str"    # Ljava/lang/String;

    .line 145
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 146
    const-string v0, "[0-9]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 147
    .local v0, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 148
    .local v1, "isNum":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 149
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1a
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_1a} :catch_1b

    return v2

    .line 152
    .end local v0    # "pattern":Ljava/util/regex/Pattern;
    .end local v1    # "isNum":Ljava/util/regex/Matcher;
    :catch_1b
    move-exception v0

    goto :goto_1e

    .line 154
    :cond_1d
    goto :goto_22

    .line 152
    :goto_1e
    nop

    .line 153
    .local v0, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 155
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_22
    const/4 v0, 0x0

    return v0
.end method

.method private getAvgTempAndReduceRf()V
    .registers 7

    .line 92
    const/4 v0, 0x0

    .line 93
    .local v0, "result":F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    array-length v2, v2

    if-ge v1, v2, :cond_10

    .line 94
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    aget v2, v2, v1

    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 93
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    nop

    .line 96
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    array-length v1, v1

    int-to-float v1, v1

    div-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 97
    .local v1, "avgTemp":I
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mTestTemp:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 98
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mTestTemp:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/sar/TempSarControl;->convertStringToInt(Ljava/lang/String;)I

    move-result v1

    .line 100
    :cond_29
    iget-boolean v2, p0, Lcom/android/server/sar/TempSarControl;->DEBUG:Z

    if-eqz v2, :cond_65

    .line 101
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAvgTempAndReduceRf mIsReduceTempRf "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", mIsRestoreTempRf "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/TempSarControl;->mIsRestoreTempRf:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", avgTemp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Arr:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    .line 102
    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 101
    const-string v3, "TempSarControl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :cond_65
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mTestHighTemp:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/sar/TempSarControl;->convertStringToInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_7f

    .line 105
    iget-boolean v2, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    if-nez v2, :cond_98

    .line 106
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->modemSarUtils:Lcom/android/server/sar/ModemSarUtils;

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Lcom/android/server/sar/ModemSarUtils;->setTable(I)V

    .line 107
    iput-boolean v4, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    .line 108
    iput-boolean v3, p0, Lcom/android/server/sar/TempSarControl;->mIsRestoreTempRf:Z

    goto :goto_98

    .line 110
    :cond_7f
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mTestLowTemp:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/sar/TempSarControl;->convertStringToInt(Ljava/lang/String;)I

    move-result v2

    if-gt v1, v2, :cond_98

    .line 111
    iget-boolean v2, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    if-eqz v2, :cond_98

    iget-boolean v2, p0, Lcom/android/server/sar/TempSarControl;->mIsRestoreTempRf:Z

    if-nez v2, :cond_98

    .line 112
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->modemSarUtils:Lcom/android/server/sar/ModemSarUtils;

    invoke-virtual {v2}, Lcom/android/server/sar/ModemSarUtils;->restoreRf()V

    .line 113
    iput-boolean v4, p0, Lcom/android/server/sar/TempSarControl;->mIsRestoreTempRf:Z

    .line 114
    iput-boolean v3, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    .line 117
    :cond_98
    :goto_98
    iget-object v2, p0, Lcom/android/server/sar/TempSarControl;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/sar/TempSarControl;->mGetTempRunnable:Ljava/lang/Runnable;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 118
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/server/sar/TempSarControl;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 42
    sget-object v0, Lcom/android/server/sar/TempSarControl;->sInstance:Lcom/android/server/sar/TempSarControl;

    if-nez v0, :cond_b

    .line 43
    new-instance v0, Lcom/android/server/sar/TempSarControl;

    invoke-direct {v0, p0}, Lcom/android/server/sar/TempSarControl;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/server/sar/TempSarControl;->sInstance:Lcom/android/server/sar/TempSarControl;

    .line 45
    :cond_b
    sget-object v0, Lcom/android/server/sar/TempSarControl;->sInstance:Lcom/android/server/sar/TempSarControl;

    return-object v0
.end method

.method private getTempMaxCount()I
    .registers 2

    .line 140
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl;->mTestMaxCount:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/sar/TempSarControl;->convertStringToInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private readTemp(Ljava/lang/String;)I
    .registers 9
    .param p1, "path"    # Ljava/lang/String;

    .line 57
    const-string v0, "TempSarControl"

    const/4 v1, 0x0

    .line 59
    .local v1, "temp":I
    :try_start_3
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x80

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 60
    .local v2, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 61
    .local v3, "tempStr":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_59

    .line 62
    invoke-direct {p0, v3}, Lcom/android/server/sar/TempSarControl;->convertStringToInt(Ljava/lang/String;)I

    move-result v4

    .line 63
    .local v4, "tempInt":I
    div-int/lit16 v5, v4, 0x3e8

    int-to-float v5, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    move v1, v5

    .line 64
    iget-object v5, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    sget v6, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    aput v1, v5, v6

    .line 65
    iget-boolean v5, p0, Lcom/android/server/sar/TempSarControl;->DEBUG:Z

    if-eqz v5, :cond_59

    .line 66
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "readTemp tempStr:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", temp "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", count "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v6, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_59

    .line 70
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "tempStr":Ljava/lang/String;
    .end local v4    # "tempInt":I
    :catch_57
    move-exception v2

    goto :goto_5d

    .line 69
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "tempStr":Ljava/lang/String;
    :cond_59
    :goto_59
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_5c} :catch_57

    .line 72
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "tempStr":Ljava/lang/String;
    goto :goto_73

    .line 70
    :goto_5d
    nop

    .line 71
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readTemp "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_73
    return v1
.end method


# virtual methods
.method public startTempSar()V
    .registers 5

    .line 121
    iget-boolean v0, p0, Lcom/android/server/sar/TempSarControl;->DEBUG:Z

    if-eqz v0, :cond_c

    .line 122
    const-string v0, "TempSarControl"

    const-string/jumbo v1, "startTempSar "

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :cond_c
    const/4 v0, 0x0

    sput v0, Lcom/android/server/sar/TempSarControl;->mGetTempCount:I

    .line 125
    iput-boolean v0, p0, Lcom/android/server/sar/TempSarControl;->mIsReduceTempRf:Z

    .line 126
    iput-boolean v0, p0, Lcom/android/server/sar/TempSarControl;->mIsRestoreTempRf:Z

    .line 127
    invoke-direct {p0}, Lcom/android/server/sar/TempSarControl;->getTempMaxCount()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/sar/TempSarControl;->mAllCountTemps:[I

    .line 128
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/sar/TempSarControl;->mGetTempRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    return-void
.end method

.method public stopTempSar()V
    .registers 3

    .line 132
    iget-boolean v0, p0, Lcom/android/server/sar/TempSarControl;->DEBUG:Z

    if-eqz v0, :cond_c

    .line 133
    const-string v0, "TempSarControl"

    const-string/jumbo v1, "stopTempSar "

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_c
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/sar/TempSarControl;->mGetTempRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 136
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl;->modemSarUtils:Lcom/android/server/sar/ModemSarUtils;

    invoke-virtual {v0}, Lcom/android/server/sar/ModemSarUtils;->restoreRf()V

    .line 137
    return-void
.end method
