.class public Lcom/motorola/android/ims/enterprise/MotoDevicePolicyDelegate;
.super Ljava/lang/Object;
.source "MotoDevicePolicyDelegate.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MotoDevicePolicyDelegate-ImsManager"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getMotoDPMInstance(Landroid/content/Context;)Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 24
    if-nez p0, :cond_b

    .line 25
    const-string v0, "MotoDevicePolicyDelegate-ImsManager"

    const-string v1, "Context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    const/4 v0, 0x0

    return-object v0

    .line 29
    :cond_b
    const-class v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    return-object v0
.end method

.method public static blacklist isWifiCallingControlRestricted(Landroid/content/Context;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    .line 38
    invoke-static {p0}, Lcom/motorola/android/ims/enterprise/MotoDevicePolicyDelegate;->getMotoDPMInstance(Landroid/content/Context;)Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    move-result-object v0

    .line 40
    .local v0, "motoDPM":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    const-string v1, "MotoDevicePolicyDelegate-ImsManager"

    if-nez v0, :cond_f

    .line 41
    const-string v2, "MotoDevicePolicyManager not found"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    const/4 v1, 0x0

    return v1

    .line 45
    :cond_f
    const-string v2, "wifi_calling_control"

    invoke-virtual {v0, v2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v2

    .line 48
    .local v2, "hasUserRestriction":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isWifiCallingControlRestricted: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/motorola/android/ims/enterprise/MotoDevicePolicyDelegate;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    return v2
.end method

.method static blacklist logd(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;

    .line 53
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_7

    .line 54
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    :cond_7
    return-void
.end method
