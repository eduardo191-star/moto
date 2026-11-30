.class public final Lcom/journey/system/SystemLagEvent;
.super Ljava/lang/Object;
.source "SystemLagEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/journey/system/SystemLagEvent$H;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SystemLagEvent"

.field static blacklist boot_completed:Z = false

.field static final blacklist cpu_online_file_name:Ljava/lang/String; = "/sys/devices/system/cpu/online"

.field static blacklist mContext:Landroid/content/Context; = null

.field static blacklist mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker; = null

.field static blacklist mSlowCount:I = 0x0

.field static blacklist mThreadHandler:Lcom/journey/system/SystemLagEvent$H; = null

.field static final blacklist scaling_cur_freq_name:Ljava/lang/String; = "/cpufreq/scaling_cur_freq"

.field static final blacklist scaling_file_name:Ljava/lang/String; = "/sys/devices/system/cpu/cpu"

.field static final blacklist scaling_max_freq_name:Ljava/lang/String; = "/cpufreq/scaling_max_freq"

.field static final blacklist scaling_min_freq_name:Ljava/lang/String; = "/cpufreq/scaling_min_freq"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    const/4 v0, 0x0

    sput v0, Lcom/journey/system/SystemLagEvent;->mSlowCount:I

    .line 44
    sput-boolean v0, Lcom/journey/system/SystemLagEvent;->boot_completed:Z

    .line 56
    invoke-static {}, Landroid/app/ActivityThread;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 57
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v0

    sput-object v0, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    goto :goto_24

    .line 59
    :cond_16
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    .line 61
    :goto_24
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist dataSmartEvent(Ljava/lang/String;I)V
    .registers 8
    .param p0, "reason"    # Ljava/lang/String;
    .param p1, "skippedFrames"    # I

    .line 237
    const-string v3, ""

    const-wide/16 v4, 0x0

    const-string v0, ""

    move-object v1, p0

    move v2, p1

    invoke-static/range {v0 .. v5}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)V

    .line 238
    return-void
.end method

.method public static blacklist dataSmartEvent(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)V
    .registers 10
    .param p0, "dumpsysInfo"    # Ljava/lang/String;
    .param p1, "reason"    # Ljava/lang/String;
    .param p2, "skippedFrames"    # I
    .param p3, "type"    # Ljava/lang/String;
    .param p4, "timeout"    # J

    .line 245
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v0

    if-eqz v0, :cond_87

    sget-object v0, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_87

    .line 246
    new-instance v0, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v1, 0x2fcd8c8b

    invoke-direct {v0, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 247
    .local v0, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v1, "dumpsysInfo"

    invoke-virtual {v0, v1, p0}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 248
    const-string v1, "operationInfo"

    invoke-virtual {v0, v1, p1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "pid"

    invoke-virtual {v0, v3, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "packageName"

    invoke-virtual {v0, v2, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 251
    if-eqz p2, :cond_5b

    .line 252
    const-string v1, "skippedFrames"

    invoke-virtual {v0, v1, p2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 254
    :cond_5b
    const-string v1, "Slow operation"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 255
    const-string v1, "SlowOperation"

    invoke-virtual {v0, v1, p4, p5}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 257
    :cond_68
    const-string v1, "Slow delivery"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_75

    .line 258
    const-string v1, "SlowDelivery"

    invoke-virtual {v0, v1, p4, p5}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 260
    :cond_75
    const-string v1, "Slow dispatch"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_82

    .line 261
    const-string v1, "SlowDispatch"

    invoke-virtual {v0, v1, p4, p5}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 263
    :cond_82
    sget-object v1, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 265
    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_87
    return-void
.end method

.method public static blacklist dataSmartEvent(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 10
    .param p0, "reason"    # Ljava/lang/String;
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 241
    const-string v0, ""

    const/4 v2, 0x0

    move-object v1, p0

    move-object v3, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)V

    .line 242
    return-void
.end method

.method public static blacklist getMemoryInfo()Ljava/lang/String;
    .registers 7

    .line 137
    :try_start_0
    new-instance v0, Ljava/io/FileReader;

    const-string v1, "/proc/meminfo"

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 138
    .local v0, "fr":Ljava/io/FileReader;
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_c
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_c} :catch_3c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_37

    .line 139
    .local v1, "br":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 140
    .local v2, "result":Ljava/lang/String;
    const-string v3, ""

    move-object v4, v3

    .line 141
    .local v4, "line":Ljava/lang/String;
    :goto_10
    :try_start_10
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    if-eqz v5, :cond_30

    .line 142
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    goto :goto_10

    .line 144
    :cond_30
    const-string v5, "null"

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3
    :try_end_36
    .catch Ljava/io/FileNotFoundException; {:try_start_10 .. :try_end_36} :catch_3c
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_36} :catch_37

    return-object v3

    .line 147
    .end local v0    # "fr":Ljava/io/FileReader;
    .end local v1    # "br":Ljava/io/BufferedReader;
    .end local v2    # "result":Ljava/lang/String;
    .end local v4    # "line":Ljava/lang/String;
    :catch_37
    move-exception v0

    .line 148
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_41

    .line 145
    .end local v0    # "e":Ljava/io/IOException;
    :catch_3c
    move-exception v0

    .line 146
    .local v0, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 149
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    nop

    .line 150
    :goto_41
    const/4 v0, 0x0

    return-object v0
.end method

.method static blacklist pirntCpuInfo()Ljava/lang/String;
    .registers 12

    .line 159
    const-string v0, "-1"

    const-string v1, "/sys/devices/system/cpu/cpu"

    new-instance v2, Ljava/io/StringWriter;

    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V

    .line 160
    .local v2, "sw":Ljava/io/StringWriter;
    new-instance v3, Lcom/android/internal/util/FastPrintWriter;

    const/16 v4, 0x80

    const/4 v5, 0x0

    invoke-direct {v3, v2, v5, v4}, Lcom/android/internal/util/FastPrintWriter;-><init>(Ljava/io/Writer;ZI)V

    .line 162
    .local v3, "pw":Ljava/io/PrintWriter;
    :try_start_11
    const-string v4, "/sys/devices/system/cpu/online"

    const-string v6, "0-3"

    invoke-static {v4, v6}, Lcom/journey/system/SystemLagEvent;->readFileLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 163
    .local v4, "cpu_num":Ljava/lang/String;
    const/4 v6, 0x2

    const/4 v7, 0x3

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int/2addr v6, v5

    .line 164
    .local v6, "max_cpu":I
    const-string v5, "CPU Max: "

    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 165
    add-int/lit8 v5, v6, 0x1

    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->println(I)V

    .line 167
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_40
    if-gt v5, v6, :cond_101

    .line 168
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/cpufreq/scaling_cur_freq"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v0}, Lcom/journey/system/SystemLagEvent;->readFileLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 169
    .local v7, "scaling_cur_freq":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/cpufreq/scaling_min_freq"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lcom/journey/system/SystemLagEvent;->readFileLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 170
    .local v8, "scaling_min_freq":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/cpufreq/scaling_max_freq"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v0}, Lcom/journey/system/SystemLagEvent;->readFileLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 171
    .local v9, "scaling_max_freq":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " cpu"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 172
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " Mhz("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "~"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_fd
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_fd} :catch_102

    .line 167
    .end local v7    # "scaling_cur_freq":I
    .end local v8    # "scaling_min_freq":I
    .end local v9    # "scaling_max_freq":I
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_40

    .line 176
    .end local v4    # "cpu_num":Ljava/lang/String;
    .end local v5    # "i":I
    .end local v6    # "max_cpu":I
    :cond_101
    goto :goto_10a

    .line 174
    :catch_102
    move-exception v0

    .line 175
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "SystemLagEvent"

    const-string v4, "Failed to pirntCpuInfo:"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10a
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 178
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist readFileLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "default_content"    # Ljava/lang/String;

    .line 182
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 183
    .local v0, "file":Ljava/io/File;
    move-object v1, p1

    .line 184
    .local v1, "content":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_d

    .line 185
    return-object v1

    .line 188
    :cond_d
    :try_start_d
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 189
    .local v2, "in":Ljava/io/FileInputStream;
    new-instance v3, Ljava/io/DataInputStream;

    invoke-direct {v3, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 190
    .local v3, "din":Ljava/io/DataInputStream;
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_1b} :catch_1f
    .catchall {:try_start_d .. :try_end_1b} :catchall_1d

    move-object v1, v4

    .line 193
    .end local v2    # "in":Ljava/io/FileInputStream;
    .end local v3    # "din":Ljava/io/DataInputStream;
    :goto_1c
    return-object v1

    :catchall_1d
    move-exception v2

    return-object v1

    .line 191
    :catch_1f
    move-exception v2

    goto :goto_1c
.end method

.method public static blacklist reportSystemPerformance(Ljava/lang/String;I)V
    .registers 5
    .param p0, "reason"    # Ljava/lang/String;
    .param p1, "skippedFrames"    # I

    .line 198
    const-string v0, ""

    const-wide/16 v1, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/journey/system/SystemLagEvent;->reportSystemPerformance(Ljava/lang/String;ILjava/lang/String;J)V

    .line 199
    return-void
.end method

.method public static blacklist reportSystemPerformance(Ljava/lang/String;ILjava/lang/String;J)V
    .registers 9
    .param p0, "reason"    # Ljava/lang/String;
    .param p1, "skippedFrames"    # I
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "timeout"    # J

    .line 206
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v0

    if-eqz v0, :cond_6b

    sget-object v0, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_6b

    .line 207
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mThreadHandler:Lcom/journey/system/SystemLagEvent$H;

    if-nez v0, :cond_23

    .line 208
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SystemPerformanceMonitor"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 209
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 210
    new-instance v1, Lcom/journey/system/SystemLagEvent$H;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/journey/system/SystemLagEvent$H;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/journey/system/SystemLagEvent;->mThreadHandler:Lcom/journey/system/SystemLagEvent$H;

    .line 212
    .end local v0    # "handlerThread":Landroid/os/HandlerThread;
    :cond_23
    sget-boolean v0, Lcom/journey/system/SystemLagEvent;->boot_completed:Z

    if-nez v0, :cond_3a

    .line 213
    const-string v0, "sys.boot_completed"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 214
    const/4 v0, 0x1

    sput-boolean v0, Lcom/journey/system/SystemLagEvent;->boot_completed:Z

    goto :goto_3a

    .line 216
    :cond_39
    return-void

    .line 220
    :cond_3a
    :goto_3a
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mThreadHandler:Lcom/journey/system/SystemLagEvent$H;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/journey/system/SystemLagEvent$H;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_6b

    .line 221
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 223
    .local v0, "msg":Landroid/os/Message;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 224
    .local v2, "bundle":Landroid/os/Bundle;
    const-string v3, "reason"

    invoke-virtual {v2, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    const-string v3, "skippedFrames"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 226
    const-string v3, "type"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const-string v3, "timeout"

    invoke-virtual {v2, v3, p3, p4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 228
    invoke-virtual {v0, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 230
    iput v1, v0, Landroid/os/Message;->what:I

    .line 231
    sget-object v1, Lcom/journey/system/SystemLagEvent;->mThreadHandler:Lcom/journey/system/SystemLagEvent$H;

    invoke-virtual {v1, v0}, Lcom/journey/system/SystemLagEvent$H;->sendMessage(Landroid/os/Message;)Z

    .line 234
    .end local v0    # "msg":Landroid/os/Message;
    .end local v2    # "bundle":Landroid/os/Bundle;
    :cond_6b
    return-void
.end method

.method public static blacklist reportSystemPerformance(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5
    .param p0, "reason"    # Ljava/lang/String;
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .line 202
    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2, p3}, Lcom/journey/system/SystemLagEvent;->reportSystemPerformance(Ljava/lang/String;ILjava/lang/String;J)V

    .line 203
    return-void
.end method
