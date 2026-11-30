.class Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$2;
.super Landroid/database/ContentObserver;
.source "SettingsAccessControlPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 57
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$2;->this$0:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 60
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :cond_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$2;->this$0:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->-$$Nest$mhideSafetyCenter(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;)V

    return-void
.end method
