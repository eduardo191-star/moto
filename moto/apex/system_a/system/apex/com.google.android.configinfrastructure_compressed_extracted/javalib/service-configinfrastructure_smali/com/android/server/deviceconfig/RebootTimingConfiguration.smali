.class public Lcom/android/server/deviceconfig/RebootTimingConfiguration;
.super Ljava/lang/Object;
.source "RebootTimingConfiguration.java"


# static fields
.field private static final DEFAULT_REBOOT_WINDOW_HOURS:Landroid/util/Pair;


# instance fields
.field private final mRebootFrequencyDays:I

.field private final mRebootWindowStartEndHour:Ljava/util/Optional;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x3

    .line 49
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->DEFAULT_REBOOT_WINDOW_HOURS:Landroid/util/Pair;

    return-void
.end method

.method constructor <init>(III)V
    .registers 4

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    invoke-static {p1, p2}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->getRebootWindowStartEndHour(II)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootWindowStartEndHour:Ljava/util/Optional;

    .line 82
    iput p3, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootFrequencyDays:I

    return-void
.end method

.method private static getRebootWindowStartEndHour(II)Ljava/util/Optional;
    .registers 3

    const/4 v0, -0x1

    if-ne p0, v0, :cond_a

    if-ne p1, v0, :cond_a

    .line 135
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 137
    :cond_a
    invoke-static {p0}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->isHourValid(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 138
    invoke-static {p1}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->isHourValid(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    if-ne p0, p1, :cond_19

    goto :goto_2a

    .line 142
    :cond_19
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 140
    :cond_2a
    :goto_2a
    sget-object p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->DEFAULT_REBOOT_WINDOW_HOURS:Landroid/util/Pair;

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static isHourValid(I)Z
    .registers 2

    .line 0
    if-ltz p0, :cond_8

    const/16 v0, 0x17

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getRebootFrequencyDays()I
    .registers 1

    .line 103
    iget p0, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootFrequencyDays:I

    return p0
.end method

.method public getRebootWindowStartEndHour()Ljava/util/Optional;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootWindowStartEndHour:Ljava/util/Optional;

    return-object p0
.end method

.method public isHourWithinRebootHourWindow(I)Z
    .registers 6

    .line 111
    invoke-static {p1}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->isHourValid(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 114
    :cond_8
    iget-object v0, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootWindowStartEndHour:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    return v2

    .line 117
    :cond_12
    iget-object p0, p0, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->mRebootWindowStartEndHour:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    .line 118
    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v3, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v0, v3, :cond_42

    .line 120
    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lt p1, v0, :cond_41

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ge p1, p0, :cond_41

    return v2

    :cond_41
    return v1

    .line 123
    :cond_42
    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge p1, v0, :cond_58

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ge p1, p0, :cond_57

    goto :goto_58

    :cond_57
    return v1

    :cond_58
    :goto_58
    return v2
.end method
