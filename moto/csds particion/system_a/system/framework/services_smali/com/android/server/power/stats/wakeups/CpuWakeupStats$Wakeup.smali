.class final Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
.super Ljava/lang/Object;
.source "CpuWakeupStats.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Wakeup"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;
    }
.end annotation


# static fields
.field private static final ABORT_REASON_PREFIX:Ljava/lang/String; = "Abort"

.field private static final PARSER_TAG:Ljava/lang/String; = "CpuWakeupStats.Wakeup"

.field static final TYPE_ABNORMAL:I = 0x2

.field static final TYPE_IRQ:I = 0x1

.field private static final sIrqPattern:Ljava/util/regex/Pattern;


# instance fields
.field mDevices:[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

.field mElapsedMillis:J

.field mResponsibleSubsystems:Landroid/util/SparseBooleanArray;

.field mType:I

.field mUptimeMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 541
    const-string v0, "^(\\-?\\d+)\\s+(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->sIrqPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(I[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;JJLandroid/util/SparseBooleanArray;)V
    .registers 8
    .param p1, "type"    # I
    .param p2, "devices"    # [Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;
    .param p3, "elapsedMillis"    # J
    .param p5, "uptimeMillis"    # J
    .param p7, "responsibleSubsystems"    # Landroid/util/SparseBooleanArray;

    .line 562
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 563
    iput p1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mType:I

    .line 564
    iput-object p2, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mDevices:[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    .line 565
    iput-wide p3, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    .line 566
    iput-wide p5, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mUptimeMillis:J

    .line 567
    iput-object p7, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mResponsibleSubsystems:Landroid/util/SparseBooleanArray;

    .line 568
    return-void
.end method

.method static parseWakeup(Ljava/lang/String;JJLcom/android/server/power/stats/wakeups/IrqDeviceMap;)Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .registers 25
    .param p0, "rawReason"    # Ljava/lang/String;
    .param p1, "elapsedMillis"    # J
    .param p3, "uptimeMillis"    # J
    .param p5, "deviceMap"    # Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

    .line 572
    const-string v0, ":"

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 573
    .local v2, "components":[Ljava/lang/String;
    invoke-static {v2}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_de

    const/4 v4, 0x0

    aget-object v0, v2, v4

    const-string v5, "Abort"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    move-object/from16 v4, p5

    goto/16 :goto_e0

    .line 578
    :cond_1d
    const/4 v0, 0x1

    .line 579
    .local v0, "type":I
    const/4 v5, 0x0

    .line 580
    .local v5, "parsedDeviceCount":I
    array-length v6, v2

    new-array v6, v6, [Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    .line 581
    .local v6, "parsedDevices":[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;
    new-instance v7, Landroid/util/SparseBooleanArray;

    invoke-direct {v7}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 583
    .local v7, "responsibleSubsystems":Landroid/util/SparseBooleanArray;
    array-length v8, v2

    move v9, v4

    move v15, v5

    move v5, v0

    .end local v0    # "type":I
    .local v5, "type":I
    .local v15, "parsedDeviceCount":I
    :goto_2b
    const/4 v0, -0x1

    const/4 v10, 0x1

    if-ge v9, v8, :cond_b2

    aget-object v11, v2, v9

    .line 584
    .local v11, "component":Ljava/lang/String;
    sget-object v12, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->sIrqPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    .line 585
    .local v12, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->find()Z

    move-result v13

    if-eqz v13, :cond_ab

    .line 589
    :try_start_41
    invoke-virtual {v12, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    .line 590
    .local v13, "line":I
    const/4 v14, 0x2

    invoke-virtual {v12, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14
    :try_end_4e
    .catch Ljava/lang/NumberFormatException; {:try_start_41 .. :try_end_4e} :catch_91

    .line 591
    .local v14, "device":Ljava/lang/String;
    if-gez v13, :cond_51

    .line 593
    const/4 v5, 0x2

    .line 599
    :cond_51
    nop

    .line 600
    add-int/lit8 v16, v15, 0x1

    .end local v15    # "parsedDeviceCount":I
    .local v16, "parsedDeviceCount":I
    new-instance v4, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    invoke-direct {v4, v13, v14}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;-><init>(ILjava/lang/String;)V

    aput-object v4, v6, v15

    .line 602
    move-object/from16 v4, p5

    invoke-virtual {v4, v14}, Lcom/android/server/power/stats/wakeups/IrqDeviceMap;->getSubsystemsForDevice(Ljava/lang/String;)Ljava/util/List;

    move-result-object v15

    .line 603
    .local v15, "rawSubsystems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/16 v17, 0x0

    .line 604
    .local v17, "anyKnownSubsystem":Z
    if-eqz v15, :cond_87

    .line 605
    const/16 v18, 0x0

    move/from16 v3, v18

    .local v3, "i":I
    :goto_69
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v10

    if-ge v3, v10, :cond_87

    .line 606
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->stringToKnownSubsystem(Ljava/lang/String;)I

    move-result v10

    .line 607
    .local v10, "subsystem":I
    if-eq v10, v0, :cond_82

    .line 610
    const/4 v0, 0x1

    invoke-virtual {v7, v10, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 611
    const/4 v0, 0x1

    move/from16 v17, v0

    .line 605
    .end local v10    # "subsystem":I
    :cond_82
    add-int/lit8 v3, v3, 0x1

    const/4 v0, -0x1

    const/4 v10, 0x1

    goto :goto_69

    .line 615
    .end local v3    # "i":I
    :cond_87
    if-nez v17, :cond_8e

    .line 616
    const/4 v0, -0x1

    const/4 v3, 0x1

    invoke-virtual {v7, v0, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 583
    .end local v11    # "component":Ljava/lang/String;
    .end local v12    # "matcher":Ljava/util/regex/Matcher;
    .end local v13    # "line":I
    .end local v14    # "device":Ljava/lang/String;
    .end local v15    # "rawSubsystems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v17    # "anyKnownSubsystem":Z
    :cond_8e
    move/from16 v15, v16

    goto :goto_ad

    .line 595
    .end local v16    # "parsedDeviceCount":I
    .restart local v11    # "component":Ljava/lang/String;
    .restart local v12    # "matcher":Ljava/util/regex/Matcher;
    .local v15, "parsedDeviceCount":I
    :catch_91
    move-exception v0

    move-object/from16 v4, p5

    .line 596
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Exception while parsing device names from part: "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v10, "CpuWakeupStats.Wakeup"

    invoke-static {v10, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 598
    goto :goto_ad

    .line 585
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_ab
    move-object/from16 v4, p5

    .line 583
    .end local v11    # "component":Ljava/lang/String;
    .end local v12    # "matcher":Ljava/util/regex/Matcher;
    :goto_ad
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    goto/16 :goto_2b

    .line 620
    :cond_b2
    move-object/from16 v4, p5

    if-nez v15, :cond_b8

    .line 621
    const/4 v3, 0x0

    return-object v3

    .line 623
    :cond_b8
    const/4 v3, 0x0

    invoke-virtual {v7}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_c9

    const/4 v0, -0x1

    const/4 v8, 0x0

    invoke-virtual {v7, v0, v8}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 626
    return-object v3

    .line 628
    :cond_c9
    new-instance v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    invoke-static {v6, v15}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, [Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    move-object v8, v0

    move v9, v5

    move-wide/from16 v11, p1

    move-wide/from16 v13, p3

    move v3, v15

    .end local v15    # "parsedDeviceCount":I
    .local v3, "parsedDeviceCount":I
    move-object v15, v7

    invoke-direct/range {v8 .. v15}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;-><init>(I[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;JJLandroid/util/SparseBooleanArray;)V

    return-object v0

    .line 573
    .end local v3    # "parsedDeviceCount":I
    .end local v5    # "type":I
    .end local v6    # "parsedDevices":[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;
    .end local v7    # "responsibleSubsystems":Landroid/util/SparseBooleanArray;
    :cond_de
    move-object/from16 v4, p5

    .line 575
    :goto_e0
    const/4 v3, 0x0

    return-object v3
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 634
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wakeup{mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mElapsedMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mUptimeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mUptimeMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDevices="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mDevices:[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    .line 638
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mResponsibleSubsystems="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mResponsibleSubsystems:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 634
    return-object v0
.end method
