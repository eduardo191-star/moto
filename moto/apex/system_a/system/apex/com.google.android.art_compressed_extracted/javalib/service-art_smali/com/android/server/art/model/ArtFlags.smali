.class public Lcom/android/server/art/model/ArtFlags;
.super Ljava/lang/Object;
.source "ArtFlags.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/ArtFlags$BatchDexoptPass;,
        Lcom/android/server/art/model/ArtFlags$ScheduleStatus;,
        Lcom/android/server/art/model/ArtFlags$PriorityClassApi;,
        Lcom/android/server/art/model/ArtFlags$DexoptFlags;,
        Lcom/android/server/art/model/ArtFlags$GetStatusFlags;
    }
.end annotation


# static fields
.field public static final BATCH_DEXOPT_PASSES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLAG_FORCE:I = 0x10

.field public static final FLAG_FORCE_COMPILER_FILTER:I = 0x200

.field public static final FLAG_FORCE_MERGE_PROFILE:I = 0x100

.field public static final FLAG_FOR_PRIMARY_DEX:I = 0x1

.field public static final FLAG_FOR_SECONDARY_DEX:I = 0x2

.field public static final FLAG_FOR_SINGLE_SPLIT:I = 0x20

.field public static final FLAG_IGNORE_PROFILE:I = 0x80

.field public static final FLAG_SHOULD_DOWNGRADE:I = 0x8

.field public static final FLAG_SHOULD_INCLUDE_DEPENDENCIES:I = 0x4

.field public static final FLAG_SKIP_IF_STORAGE_LOW:I = 0x40

.field public static final PASS_DOWNGRADE:I = 0x0

.field public static final PASS_MAIN:I = 0x1

.field public static final PASS_SUPPLEMENTARY:I = 0x2

.field public static final PRIORITY_BACKGROUND:I = 0x28

.field public static final PRIORITY_BOOT:I = 0x64

.field public static final PRIORITY_INTERACTIVE:I = 0x3c

.field public static final PRIORITY_INTERACTIVE_FAST:I = 0x50

.field public static final PRIORITY_NONE:I = -0x1

.field public static final SCHEDULE_DISABLED_BY_SYSPROP:I = 0x2

.field public static final SCHEDULE_JOB_SCHEDULER_FAILURE:I = 0x1

.field public static final SCHEDULE_SUCCESS:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x0

    .line 293
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/model/ArtFlags;->BATCH_DEXOPT_PASSES:Ljava/util/List;

    return-void
.end method

.method public static defaultDexoptFlags(Ljava/lang/String;)I
    .registers 2

    .line 160
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_84

    goto/16 :goto_81

    :sswitch_9
    const-string v0, "install-bulk-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_4f

    :sswitch_12
    const-string v0, "install-fast"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_4f

    :sswitch_1b
    const-string v0, "install-bulk"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_4f

    :sswitch_24
    const-string v0, "install"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_4f

    :sswitch_2d
    const-string v0, "install-bulk-secondary-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_4f

    :sswitch_36
    const-string v0, "cmdline"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    goto :goto_81

    :sswitch_3c
    const-string v0, "inactive"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    const/16 p0, 0xb

    return p0

    :sswitch_47
    const-string v0, "install-bulk-secondary"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    :goto_4f
    const/4 p0, 0x1

    return p0

    :sswitch_51
    const-string v0, "first-boot"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_6b

    :sswitch_5a
    const-string v0, "boot-after-ota"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_6b

    :sswitch_63
    const-string v0, "boot-after-mainline-update"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    :goto_6b
    const/4 p0, 0x5

    return p0

    :sswitch_6d
    const-string v0, "ab-ota"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    goto :goto_7e

    :sswitch_76
    const-string v0, "bg-dexopt"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_81

    :goto_7e
    const/16 p0, 0x47

    return p0

    :cond_81
    :goto_81
    const/4 p0, 0x7

    return p0

    nop

    :sswitch_data_84
    .sparse-switch
        -0x754fea3c -> :sswitch_76
        -0x54fec890 -> :sswitch_6d
        -0x47de9523 -> :sswitch_63
        -0x23098d70 -> :sswitch_5a
        -0xc5e4811 -> :sswitch_51
        0x10534eb -> :sswitch_47
        0x1785c6b -> :sswitch_3c
        0x34bd042e -> :sswitch_36
        0x5ce564b1 -> :sswitch_2d
        0x74ae259b -> :sswitch_24
        0x76889604 -> :sswitch_1b
        0x768a1d4e -> :sswitch_12
        0x778489f8 -> :sswitch_9
    .end sparse-switch
.end method

.method public static defaultGetStatusFlags()I
    .registers 1

    .line 0
    const/4 v0, 0x3

    return v0
.end method
