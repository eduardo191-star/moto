.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;
.super Ljava/lang/Object;
.source "RestrictedIntentsMapper.java"


# instance fields
.field private final WIFI_CALLING_CUSTOM_CARRIER_SCREEN:Ljava/lang/String;

.field private final WIFI_CALLING_CUSTOM_CARRIER_SCREEN_SLOT1:Ljava/lang/String;

.field private final WIFI_CALLING_DEFAULT_CONFIG_SCREEN:Ljava/lang/String;

.field private final intentActionSet:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, "com.motorola.settings.OVERRIDE_AOSP_WIFI_CALLING_SETTINGS"

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->WIFI_CALLING_CUSTOM_CARRIER_SCREEN:Ljava/lang/String;

    .line 24
    const-string v1, "com.motorola.settings.OVERRIDE_AOSP_WIFI_CALLING_SETTINGS_SLOT1"

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->WIFI_CALLING_CUSTOM_CARRIER_SCREEN_SLOT1:Ljava/lang/String;

    .line 27
    const-string v2, "android.settings.WIFI_CALLING_SETTINGS"

    iput-object v2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->WIFI_CALLING_DEFAULT_CONFIG_SCREEN:Ljava/lang/String;

    .line 33
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->intentActionSet:Ljava/util/Set;

    .line 34
    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 35
    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public isIntentRestricted(Landroid/content/Intent;)Z
    .registers 2

    .line 40
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->intentActionSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
