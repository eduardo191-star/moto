.class public Lcom/mediatek/cpuloading/CpuLoadingObserver;
.super Ljava/lang/Object;
.source "CpuLoadingObserver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;,
        Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;
    }
.end annotation


# static fields
.field private static final blacklist BACKGROUND_CPUS_PATH:Ljava/lang/String; = "/dev/cpuset/background/cpus"

.field private static final blacklist CORE_CPUS:Ljava/lang/String; = "/proc/cpu_loading/core_cpus"

.field private static final blacklist CORE_CPUS_THRESHOLD:Ljava/lang/String; = "/proc/cpu_loading/core_cpus_overThrhld"

.field private static final blacklist CPUS_PATH:Ljava/lang/String; = "/dev/cpuset/cpus"

.field private static final blacklist CPU_POLICY_PATH_PREFIX:Ljava/lang/String; = "sys/devices/system/cpu/cpufreq/policy"

.field private static blacklist DEFAULT_SPECIFY_THRESHOLD:I = 0x0

.field private static blacklist DEFAULT_THRESHOLD:I = 0x0

.field private static blacklist DEFAULT_WINDOW:I = 0x0

.field private static blacklist MAX_CORE_COUNT:I = 0x0

.field private static final blacklist OVER_THRESHOLD:Ljava/lang/String; = "/proc/cpu_loading/overThrhld"

.field private static final blacklist POLLING_ON_OFF:Ljava/lang/String; = "/proc/cpu_loading/onoff"

.field private static final blacklist POLLING_TIME_SECOND:Ljava/lang/String; = "/proc/cpu_loading/poltime_secs"

.field private static final blacklist RELATED_CPUS:Ljava/lang/String; = "/related_cpus"

.field private static final blacklist SPECIFY_32BIT_CPUS_PATH:Ljava/lang/String; = "sys/devices/system/cpu/aarch32_el0"

.field private static final blacklist SPECIFY_CPUS:Ljava/lang/String; = "/proc/cpu_loading/specify_cpus"

.field private static final blacklist SPECIFY_OVER_THRESHOLD:Ljava/lang/String; = "/proc/cpu_loading/specify_overThrhld"

.field private static blacklist SPECIFY_RELEASE_TARGET:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "CpuLoadingObserver"

.field private static final blacklist UEVENT_PATH:Ljava/lang/String; = "DEVPATH=/devices/virtual/misc/cpu_loading"

.field private static blacklist mDuraSpeedObj:Ljava/lang/Object;

.field private static final blacklist mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final blacklist mObservers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist mUEventObserver:Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;


# instance fields
.field private blacklist mCoreCpus:Ljava/lang/String;

.field private blacklist mSpecifyCpus:Ljava/lang/String;

.field private blacklist mSpecifyThreshold:I

.field private final blacklist mTag:Ljava/lang/String;

.field private blacklist mThreshold:I

.field private blacklist mWindow:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetSPECIFY_RELEASE_TARGET()I
    .registers 1

    sget v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->SPECIFY_RELEASE_TARGET:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmDuraSpeedObj()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mDuraSpeedObj:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmObservers()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 86
    const/16 v0, 0x55

    sput v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_THRESHOLD:I

    .line 87
    const/16 v1, 0xa

    sput v1, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_WINDOW:I

    .line 88
    sput v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_SPECIFY_THRESHOLD:I

    .line 89
    const/16 v0, 0xf

    sput v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->SPECIFY_RELEASE_TARGET:I

    .line 90
    const/16 v0, 0x10

    sput v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->MAX_CORE_COUNT:I

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    .line 104
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 106
    new-instance v0, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;-><init>(Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver-IA;)V

    sput-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mUEventObserver:Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    sget v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_THRESHOLD:I

    iput v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mThreshold:I

    .line 92
    sget v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_WINDOW:I

    iput v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mWindow:I

    .line 93
    sget v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_SPECIFY_THRESHOLD:I

    iput v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyThreshold:I

    .line 94
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyCpus:Ljava/lang/String;

    .line 95
    iput-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mCoreCpus:Ljava/lang/String;

    .line 117
    invoke-direct {p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readSpecifyCpus()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyCpus:Ljava/lang/String;

    .line 118
    invoke-direct {p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readCoreCpus()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mCoreCpus:Ljava/lang/String;

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mTag:Ljava/lang/String;

    .line 122
    return-void
.end method

.method private blacklist readCoreCpus()Ljava/lang/String;
    .registers 12

    .line 200
    const-string v0, ""

    .line 201
    .local v0, "coreCpus":Ljava/lang/String;
    const/4 v1, 0x0

    .line 203
    .local v1, "cpuCount":I
    const-string v2, "/dev/cpuset/cpus"

    invoke-direct {p0, v2}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 204
    .local v2, "cpusValue":Ljava/lang/String;
    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2a

    .line 205
    const-string v4, "-"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 206
    .local v4, "arr":[Ljava/lang/String;
    array-length v6, v4

    const/4 v7, 0x2

    if-ne v6, v7, :cond_2a

    .line 207
    aget-object v6, v4, v5

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 211
    .end local v4    # "arr":[Ljava/lang/String;
    :cond_2a
    const/4 v4, 0x0

    .line 212
    .local v4, "startCpuNumber":I
    const/4 v6, 0x0

    .line 213
    .local v6, "endCpuNumber":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2d
    sget v8, Lcom/mediatek/cpuloading/CpuLoadingObserver;->MAX_CORE_COUNT:I

    if-ge v7, v8, :cond_95

    if-ge v4, v1, :cond_95

    .line 214
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sys/devices/system/cpu/cpufreq/policy"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/related_cpus"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 215
    .local v8, "coreXCpus":Ljava/lang/String;
    invoke-virtual {v8, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_57

    .line 216
    goto :goto_93

    .line 218
    :cond_57
    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 219
    .local v9, "arr":[Ljava/lang/String;
    array-length v10, v9

    if-lez v10, :cond_70

    .line 220
    array-length v10, v9

    sub-int/2addr v10, v5

    aget-object v10, v9, v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 223
    :cond_70
    if-lez v7, :cond_77

    if-ge v6, v1, :cond_95

    if-ne v6, v4, :cond_77

    .line 224
    goto :goto_95

    .line 226
    :cond_77
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 227
    add-int/lit8 v4, v6, 0x1

    .line 228
    move v7, v6

    .line 213
    .end local v8    # "coreXCpus":Ljava/lang/String;
    .end local v9    # "arr":[Ljava/lang/String;
    :goto_93
    add-int/2addr v7, v5

    goto :goto_2d

    .line 230
    .end local v7    # "i":I
    :cond_95
    :goto_95
    return-object v0
.end method

.method private blacklist readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 13
    .param p1, "filePath"    # Ljava/lang/String;

    .line 290
    const-string v0, ""

    if-nez p1, :cond_5

    .line 291
    return-object v0

    .line 294
    :cond_5
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 295
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_29

    .line 296
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file is not exist, path:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CpuLoadingObserver"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    return-object v0

    .line 299
    :cond_29
    const/4 v2, 0x0

    .line 302
    .local v2, "in":Ljava/io/FileInputStream;
    :try_start_2a
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v2, v3

    .line 303
    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 304
    .local v3, "input":Ljava/io/InputStreamReader;
    new-instance v4, Ljava/io/StringWriter;

    invoke-direct {v4}, Ljava/io/StringWriter;-><init>()V

    .line 305
    .local v4, "output":Ljava/io/StringWriter;
    const/16 v5, 0x400

    new-array v5, v5, [C

    .line 306
    .local v5, "buffer":[C
    const-wide/16 v6, 0x0

    .line 307
    .local v6, "count":J
    const/4 v8, 0x0

    .line 308
    .local v8, "n":I
    :goto_43
    invoke-virtual {v3, v5}, Ljava/io/InputStreamReader;->read([C)I

    move-result v9

    move v8, v9

    const/4 v10, -0x1

    if-eq v10, v9, :cond_52

    .line 309
    const/4 v9, 0x0

    invoke-virtual {v4, v5, v9, v8}, Ljava/io/StringWriter;->write([CII)V

    .line 310
    int-to-long v9, v8

    add-long/2addr v6, v9

    goto :goto_43

    .line 312
    :cond_52
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_56} :catch_62
    .catchall {:try_start_2a .. :try_end_56} :catchall_60

    .line 316
    nop

    .line 318
    :try_start_57
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5a} :catch_5b

    .line 321
    goto :goto_5f

    .line 319
    :catch_5b
    move-exception v9

    .line 320
    .local v9, "ioe":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->printStackTrace()V

    .line 312
    .end local v9    # "ioe":Ljava/io/IOException;
    :goto_5f
    return-object v0

    .line 316
    .end local v3    # "input":Ljava/io/InputStreamReader;
    .end local v4    # "output":Ljava/io/StringWriter;
    .end local v5    # "buffer":[C
    .end local v6    # "count":J
    .end local v8    # "n":I
    :catchall_60
    move-exception v0

    goto :goto_72

    .line 313
    :catch_62
    move-exception v3

    .line 314
    .local v3, "e":Ljava/io/IOException;
    :try_start_63
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_60

    .line 316
    .end local v3    # "e":Ljava/io/IOException;
    if-eqz v2, :cond_71

    .line 318
    :try_start_68
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6b} :catch_6c

    .line 321
    :goto_6b
    goto :goto_71

    .line 319
    :catch_6c
    move-exception v3

    .line 320
    .local v3, "ioe":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .end local v3    # "ioe":Ljava/io/IOException;
    goto :goto_6b

    .line 324
    :cond_71
    :goto_71
    return-object v0

    .line 316
    :goto_72
    if-eqz v2, :cond_7c

    .line 318
    :try_start_74
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_77} :catch_78

    .line 321
    goto :goto_7c

    .line 319
    :catch_78
    move-exception v3

    .line 320
    .restart local v3    # "ioe":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 323
    .end local v3    # "ioe":Ljava/io/IOException;
    :cond_7c
    :goto_7c
    throw v0
.end method

.method private blacklist readSpecifyCpus()Ljava/lang/String;
    .registers 5

    .line 183
    const-string v0, "sys/devices/system/cpu/aarch32_el0"

    invoke-direct {p0, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    .local v0, "specifyCpus":Ljava/lang/String;
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 185
    const-string v2, "/dev/cpuset/background/cpus"

    invoke-direct {p0, v2}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 188
    :cond_14
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_44

    .line 189
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 190
    .local v1, "arr":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_43

    .line 191
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 193
    :cond_43
    return-object v0

    .line 196
    .end local v1    # "arr":[Ljava/lang/String;
    :cond_44
    return-object v1
.end method

.method private blacklist writeFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "filePath"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 254
    if-nez p1, :cond_3

    .line 255
    return-void

    .line 258
    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 259
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_27

    .line 261
    iget-object v1, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file is not exist, path:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    return-void

    .line 266
    :cond_27
    const/4 v1, 0x0

    .line 268
    .local v1, "out":Ljava/io/FileOutputStream;
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskReads()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v2

    .line 269
    .local v2, "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    .line 272
    :try_start_2f
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v1, v3

    .line 273
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 274
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_3f} :catch_48
    .catchall {:try_start_2f .. :try_end_3f} :catchall_46

    .line 278
    nop

    .line 280
    :try_start_40
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_43} :catch_44

    goto :goto_51

    .line 281
    :catch_44
    move-exception v3

    goto :goto_53

    .line 278
    :catchall_46
    move-exception v3

    goto :goto_5b

    .line 275
    :catch_48
    move-exception v3

    .line 276
    .local v3, "e":Ljava/io/IOException;
    :try_start_49
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_46

    .line 278
    .end local v3    # "e":Ljava/io/IOException;
    if-eqz v1, :cond_56

    .line 280
    :try_start_4e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_51} :catch_52

    .line 283
    :goto_51
    goto :goto_56

    .line 281
    :catch_52
    move-exception v3

    .line 282
    .local v3, "ioe":Ljava/io/IOException;
    :goto_53
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 285
    .end local v3    # "ioe":Ljava/io/IOException;
    :cond_56
    :goto_56
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 286
    nop

    .line 287
    return-void

    .line 278
    :goto_5b
    if-eqz v1, :cond_65

    .line 280
    :try_start_5d
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_61

    .line 283
    goto :goto_65

    .line 281
    :catch_61
    move-exception v4

    .line 282
    .local v4, "ioe":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 285
    .end local v4    # "ioe":Ljava/io/IOException;
    :cond_65
    :goto_65
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 286
    throw v3
.end method


# virtual methods
.method public blacklist setObserver(Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;)V
    .registers 3
    .param p1, "observer"    # Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;

    .line 133
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->setObserver(Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;Z)V

    .line 135
    return-void
.end method

.method public blacklist setObserver(Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;Z)V
    .registers 6
    .param p1, "observer"    # Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;
    .param p2, "duraSpeed"    # Z

    .line 139
    iget-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setObserver "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " duraSpeed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    if-nez p1, :cond_25

    .line 141
    return-void

    .line 144
    :cond_25
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    monitor-enter v0

    .line 145
    if-eqz p2, :cond_2c

    .line 146
    :try_start_2a
    sput-object p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mDuraSpeedObj:Ljava/lang/Object;

    .line 148
    :cond_2c
    sget-object v1, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    monitor-exit v0

    .line 150
    return-void

    .line 149
    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2a .. :try_end_35} :catchall_33

    throw v1
.end method

.method public blacklist startObserving()V
    .registers 4

    .line 158
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 159
    iget-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mTag:Ljava/lang/String;

    const-string v1, "Cpu loading observe has started!"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    return-void

    .line 163
    :cond_10
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 164
    const-string v0, "/proc/cpu_loading/onoff"

    const-string v1, "1"

    invoke-direct {p0, v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    iget v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mThreshold:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/proc/cpu_loading/overThrhld"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    iget v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mWindow:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/proc/cpu_loading/poltime_secs"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyCpus:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 169
    const-string v0, "/proc/cpu_loading/specify_cpus"

    iget-object v2, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyCpus:Ljava/lang/String;

    invoke-direct {p0, v0, v2}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyThreshold:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/proc/cpu_loading/specify_overThrhld"

    invoke-direct {p0, v2, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    :cond_4f
    iget-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mCoreCpus:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mSpecifyCpus:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    iget-object v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mCoreCpus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    .line 174
    const-string v0, "/proc/cpu_loading/core_cpus"

    iget-object v1, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mCoreCpus:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    sget v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->DEFAULT_SPECIFY_THRESHOLD:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/proc/cpu_loading/core_cpus_overThrhld"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :cond_73
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mUEventObserver:Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;

    const-string v1, "DEVPATH=/devices/virtual/misc/cpu_loading"

    invoke-virtual {v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;->startObserving(Ljava/lang/String;)V

    .line 180
    return-void
.end method

.method public blacklist stopObserving()V
    .registers 3

    .line 238
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    monitor-enter v0

    .line 239
    :try_start_3
    sget-object v1, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mDuraSpeedObj:Ljava/lang/Object;

    if-ne p0, v1, :cond_a

    .line 240
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mDuraSpeedObj:Ljava/lang/Object;

    .line 242
    :cond_a
    sget-object v1, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_33

    .line 245
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_32

    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObservers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 246
    const-string v0, "/proc/cpu_loading/onoff"

    const-string v1, "0"

    invoke-direct {p0, v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mUEventObserver:Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;

    invoke-virtual {v0}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;->stopObserving()V

    .line 248
    sget-object v0, Lcom/mediatek/cpuloading/CpuLoadingObserver;->mObserverStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 251
    :cond_32
    return-void

    .line 243
    :catchall_33
    move-exception v1

    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v1
.end method
