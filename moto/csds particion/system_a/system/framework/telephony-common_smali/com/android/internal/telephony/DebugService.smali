.class public Lcom/android/internal/telephony/DebugService;
.super Ljava/lang/Object;
.source "DebugService.java"


# static fields
.field private static blacklist TAG:Ljava/lang/String; = "DebugService"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-string p0, "DebugService:"

    invoke-static {p0}, Lcom/android/internal/telephony/DebugService;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 4

    .line 73
    sget-object v0, Lcom/android/internal/telephony/DebugService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DebugService "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    if-eqz p3, :cond_80

    .line 46
    array-length p0, p3

    if-lez p0, :cond_80

    const/4 p0, 0x0

    .line 47
    aget-object v0, p3, p0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x4

    sparse-switch v1, :sswitch_data_8a

    goto :goto_45

    :sswitch_14
    const-string p0, "--clearatoms"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    move p0, v5

    goto :goto_46

    :sswitch_1e
    const-string p0, "--metricsproto"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    move p0, v4

    goto :goto_46

    :sswitch_28
    const-string p0, "--saveatoms"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    move p0, v3

    goto :goto_46

    :sswitch_32
    const-string p0, "--metricsprototext"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    move p0, v2

    goto :goto_46

    :sswitch_3c
    const-string v1, "--metrics"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    goto :goto_46

    :cond_45
    :goto_45
    const/4 p0, -0x1

    :goto_46
    if-eqz p0, :cond_73

    if-eq p0, v4, :cond_73

    if-eq p0, v2, :cond_73

    if-eq p0, v3, :cond_62

    if-eq p0, v5, :cond_51

    goto :goto_80

    .line 61
    :cond_51
    sget-boolean p0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz p0, :cond_61

    .line 62
    const-string p0, "Clearing atoms.."

    invoke-static {p0}, Lcom/android/internal/telephony/DebugService;->log(Ljava/lang/String;)V

    .line 63
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->clearAtomsStorage()V

    :cond_61
    return-void

    .line 55
    :cond_62
    sget-boolean p0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz p0, :cond_72

    .line 56
    const-string p0, "Saving atoms.."

    invoke-static {p0}, Lcom/android/internal/telephony/DebugService;->log(Ljava/lang/String;)V

    .line 57
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->flushAtomsStorage()V

    :cond_72
    return-void

    .line 51
    :cond_73
    const-string p0, "Collecting telephony metrics.."

    invoke-static {p0}, Lcom/android/internal/telephony/DebugService;->log(Ljava/lang/String;)V

    .line 52
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    .line 68
    :cond_80
    :goto_80
    const-string p0, "Dump telephony."

    invoke-static {p0}, Lcom/android/internal/telephony/DebugService;->log(Ljava/lang/String;)V

    .line 69
    invoke-static {p1, p2, p3}, Lcom/android/internal/telephony/PhoneFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    nop

    :sswitch_data_8a
    .sparse-switch
        -0x746ad8dd -> :sswitch_3c
        0x1ea00b52 -> :sswitch_32
        0x28324445 -> :sswitch_28
        0x38a4a0a5 -> :sswitch_1e
        0x5adc00b5 -> :sswitch_14
    .end sparse-switch
.end method
