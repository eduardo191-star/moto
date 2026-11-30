.class public final Lcom/journey/system/JourneyDebugFeature;
.super Ljava/lang/Object;
.source "JourneyDebugFeature.java"


# static fields
.field public static final blacklist CARRIER_ID:Ljava/lang/String;

.field public static final blacklist DEBUG:Z

.field public static final blacklist DEBUG_AM_PROC_START:Z

.field public static final blacklist DEBUG_CARRIER:Z

.field public static final blacklist IS_DEBUG_BUILD:Z

.field public static final blacklist IS_ROOT_MODE:Z

.field private static final blacklist TAG:Ljava/lang/String; = "JourneyDebugFeature"

.field private static blacklist myUid:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 22
    invoke-static {}, Lcom/journey/system/JourneyDebugFeature;->isDebugBuild()Z

    move-result v0

    sput-boolean v0, Lcom/journey/system/JourneyDebugFeature;->IS_DEBUG_BUILD:Z

    .line 25
    invoke-static {}, Lcom/journey/system/JourneyDebugFeature;->isRootMode()Z

    move-result v0

    sput-boolean v0, Lcom/journey/system/JourneyDebugFeature;->IS_ROOT_MODE:Z

    .line 26
    const-string v0, "persist.jdf.carrier.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/journey/system/JourneyDebugFeature;->getBooleanDebugDefault(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/journey/system/JourneyDebugFeature;->DEBUG_CARRIER:Z

    .line 27
    const-string v0, "persist.jdf.carrier"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/journey/system/JourneyDebugFeature;->CARRIER_ID:Ljava/lang/String;

    .line 33
    sget-boolean v0, Landroid/os/Build;->IS_USER:Z

    if-eqz v0, :cond_25

    sget-boolean v0, Lcom/journey/system/JourneyDebugFeature;->IS_DEBUG_BUILD:Z

    if-eqz v0, :cond_26

    :cond_25
    const/4 v1, 0x1

    :cond_26
    sput-boolean v1, Lcom/journey/system/JourneyDebugFeature;->DEBUG:Z

    .line 36
    sget-boolean v0, Lcom/journey/system/JourneyDebugFeature;->DEBUG:Z

    sput-boolean v0, Lcom/journey/system/JourneyDebugFeature;->DEBUG_AM_PROC_START:Z

    .line 70
    const/4 v0, -0x1

    sput v0, Lcom/journey/system/JourneyDebugFeature;->myUid:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final blacklist DEBUG_BY_CLASS_NAME(Ljava/lang/Class;)Z
    .registers 2
    .param p0, "c"    # Ljava/lang/Class;

    .line 55
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/journey/system/JourneyDebugFeature;->DEBUG_BY_TAG_NAME(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static final blacklist DEBUG_BY_CLASS_NAME(Ljava/lang/Class;Ljava/lang/String;)Z
    .registers 3
    .param p0, "c"    # Ljava/lang/Class;
    .param p1, "suffix"    # Ljava/lang/String;

    .line 67
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/journey/system/JourneyDebugFeature;->DEBUG_BY_TAG_NAME(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static final blacklist DEBUG_BY_TAG_NAME(Ljava/lang/String;)Z
    .registers 5
    .param p0, "tag"    # Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.jdf.tag."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".debug"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    .local v0, "prop_name":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/journey/system/JourneyDebugFeature;->getBooleanDebugDefault(Ljava/lang/String;Z)Z

    move-result v1

    .line 50
    .local v1, "enable":Z
    if-eqz v1, :cond_3e

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DEBUG_BY_TAG_NAME with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is enabled."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "JourneyDebugFeature"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    :cond_3e
    return v1
.end method

.method public static final blacklist DEBUG_BY_TAG_NAME(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "suffix"    # Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.jdf.tag."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    .local v0, "prop_name":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/journey/system/JourneyDebugFeature;->getBooleanDebugDefault(Ljava/lang/String;Z)Z

    move-result v1

    .line 61
    .local v1, "enable":Z
    if-eqz v1, :cond_42

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DEBUG_BY_TAG_NAME with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is enabled."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "JourneyDebugFeature"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :cond_42
    return v1
.end method

.method public static blacklist getBooleanAlways(Ljava/lang/String;Z)Z
    .registers 3
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 140
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist getBooleanDebugDefault(Ljava/lang/String;Z)Z
    .registers 3
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 132
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist getBooleanDebugOnly(Ljava/lang/String;Z)Z
    .registers 3
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 122
    sget-boolean v0, Lcom/journey/system/JourneyDebugFeature;->IS_DEBUG_BUILD:Z

    if-eqz v0, :cond_9

    .line 123
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    .line 125
    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist getBooleanUserOnly(Ljava/lang/String;Z)Z
    .registers 3
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 116
    sget-boolean v0, Landroid/os/Build;->IS_USER:Z

    if-eqz v0, :cond_9

    .line 117
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    .line 119
    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist getIntDebugDefault(Ljava/lang/String;I)I
    .registers 3
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # I

    .line 136
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static blacklist isCustomerVersion()Z
    .registers 2

    .line 107
    const-string v0, "ro.boot.journey.customer"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static blacklist isDebugBuild()Z
    .registers 2

    .line 99
    const-string v0, "ro.boot.journey.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static blacklist isFactoryVersion()Z
    .registers 2

    .line 103
    const-string v0, "ro.boot.journey.factory"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static blacklist isFusedDevice()Z
    .registers 2

    .line 111
    const-string v0, "ro.boot.secboot.enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist isMainLooper()Z
    .registers 2

    .line 78
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public static blacklist isMyUid(I)Z
    .registers 4
    .param p0, "uid"    # I

    .line 72
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 73
    :cond_4
    sget v1, Lcom/journey/system/JourneyDebugFeature;->myUid:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    sput v1, Lcom/journey/system/JourneyDebugFeature;->myUid:I

    .line 74
    :cond_f
    const/4 v1, 0x1

    if-eq p0, v1, :cond_16

    sget v2, Lcom/journey/system/JourneyDebugFeature;->myUid:I

    if-ne p0, v2, :cond_17

    :cond_16
    move v0, v1

    :cond_17
    return v0
.end method

.method private static blacklist isRootMode()Z
    .registers 2

    .line 95
    const-string v0, "ro.boot.journey.root"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist isSystemService()Z
    .registers 1

    .line 86
    invoke-static {}, Landroid/app/ActivityThread;->isSystem()Z

    move-result v0

    return v0
.end method

.method public static blacklist isSystemUid()Z
    .registers 2

    .line 82
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public static blacklist isSystemUnlocked()Z
    .registers 2

    .line 90
    const-string v0, "ro.boot.flash.locked"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method
