.class public abstract Lcom/android/safetycenter/SafetySources;
.super Ljava/lang/Object;
.source "SafetySources.java"


# direct methods
.method static isDefaultEntryDisabled(Landroid/safetycenter/config/SafetySource;)Z
    .registers 5

    .line 99
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_29

    const/4 v3, 0x2

    if-eq v0, v3, :cond_22

    const/4 p0, 0x3

    if-eq v0, p0, :cond_29

    .line 108
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected safety source type: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetySources"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 105
    :cond_22
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getInitialDisplayState()I

    move-result p0

    if-ne p0, v2, :cond_29

    return v2

    :cond_29
    return v1
.end method

.method static isDefaultEntryHidden(Landroid/safetycenter/config/SafetySource;)Z
    .registers 5

    .line 84
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_29

    const/4 v3, 0x2

    if-eq v0, v3, :cond_22

    const/4 p0, 0x3

    if-eq v0, p0, :cond_29

    .line 93
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected safety source type: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetySources"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 90
    :cond_22
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getInitialDisplayState()I

    move-result p0

    if-ne p0, v3, :cond_29

    return v2

    :cond_29
    return v1
.end method

.method public static isExternal(Landroid/safetycenter/config/SafetySource;)Z
    .registers 4

    .line 39
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_23

    const/4 v2, 0x2

    if-eq p0, v2, :cond_22

    const/4 v2, 0x3

    if-eq p0, v2, :cond_22

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected safety source type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SafetySources"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_22
    return v1

    :cond_23
    return v0
.end method

.method public static isLoggable(Landroid/safetycenter/config/SafetySource;)Z
    .registers 2

    .line 120
    invoke-static {p0}, Lcom/android/safetycenter/SafetySources;->isExternal(Landroid/safetycenter/config/SafetySource;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 121
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->isLoggingAllowed()Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x1

    return p0
.end method

.method private static supportsAllProfiles(Landroid/safetycenter/config/SafetySource;)Z
    .registers 4

    .line 70
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getProfile()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_22

    const/4 v1, 0x1

    if-eq p0, v1, :cond_22

    const/4 v2, 0x2

    if-eq p0, v2, :cond_21

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected safety source profile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SafetySources"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_21
    return v1

    :cond_22
    return v0
.end method

.method public static supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 65
    :cond_4
    invoke-static {p0}, Lcom/android/safetycenter/SafetySources;->supportsAllProfiles(Landroid/safetycenter/config/SafetySource;)Z

    move-result p0

    return p0
.end method
