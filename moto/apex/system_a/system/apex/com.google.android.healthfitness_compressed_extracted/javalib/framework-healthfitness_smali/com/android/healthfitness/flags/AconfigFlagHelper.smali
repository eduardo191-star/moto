.class public final Lcom/android/healthfitness/flags/AconfigFlagHelper;
.super Ljava/lang/Object;
.source "AconfigFlagHelper.java"


# static fields
.field private static final blacklist sDatabaseVersionSupplier:Lcom/android/healthfitness/flags/DatabaseVersionSupplier;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 40
    new-instance v0, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;

    .line 41
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->getDbVersionToDbFlagMap()Ljava/util/SortedMap;

    move-result-object v1

    const/16 v2, 0x14

    invoke-direct {v0, v2, v1}, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;-><init>(ILjava/util/SortedMap;)V

    sput-object v0, Lcom/android/healthfitness/flags/AconfigFlagHelper;->sDatabaseVersionSupplier:Lcom/android/healthfitness/flags/DatabaseVersionSupplier;

    .line 40
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getDbVersion()I
    .registers 1

    .line 50
    sget-object v0, Lcom/android/healthfitness/flags/AconfigFlagHelper;->sDatabaseVersionSupplier:Lcom/android/healthfitness/flags/DatabaseVersionSupplier;

    invoke-virtual {v0}, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;->get()I

    move-result v0

    return v0
.end method

.method public static blacklist getDbVersionToDbFlagMap()Ljava/util/SortedMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/BooleanSupplier;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 108
    .local v0, "map":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Integer;Ljava/util/function/BooleanSupplier;>;"
    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    const/16 v1, 0x16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    const/16 v1, 0x19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/healthfitness/flags/AconfigFlagHelper$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    return-object v0
.end method

.method public static blacklist isActivityIntensityEnabled()Z
    .registers 1

    .line 118
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->activityIntensity()Z

    move-result v0

    return v0
.end method

.method public static blacklist isAlcoholConsumptionEnabled()Z
    .registers 1

    .line 143
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->alcoholConsumption()Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x17

    invoke-static {v0}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDbFlagEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist isCloudBackupRestoreEnabled()Z
    .registers 1

    .line 123
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->cloudBackupAndRestore()Z

    move-result v0

    return v0
.end method

.method public static blacklist isCyclePhasesEnabled()Z
    .registers 1

    .line 160
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->cyclePhasesFlag()Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x19

    invoke-static {v0}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDbFlagEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static blacklist isDbFlagEnabled(I)Z
    .registers 2
    .param p0, "dbVersion"    # I

    .line 85
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->getDbVersion()I

    move-result v0

    if-lt v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static blacklist isDeviceDataProvidersEnabled()Z
    .registers 1

    .line 148
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 149
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersDb()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 150
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->developmentDatabaseRw()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 148
    :goto_15
    return v0
.end method

.method public static blacklist isExerciseSegmentImprovementsEnabled()Z
    .registers 1

    .line 133
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v0

    return v0
.end method

.method public static blacklist isNicotineIntakeEnabled()Z
    .registers 1

    .line 128
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->smoking()Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x15

    invoke-static {v0}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDbFlagEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist isPhrChangeLogsEnabled()Z
    .registers 1

    .line 138
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->phrChangeLogs()Z

    move-result v0

    return v0
.end method

.method public static blacklist isSymptomsEnabled()Z
    .registers 1

    .line 155
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->symptoms()Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x16

    invoke-static {v0}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDbFlagEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method
