.class Lcom/motorola/server/security/WiFiBlocklistController$4;
.super Landroid/database/ContentObserver;
.source "WiFiBlocklistController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/os/Handler;)V
    .registers 3

    .line 345
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$4;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 347
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Vault Settings toggle changed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$4;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$monBlocklistToggleVaultChange(Lcom/motorola/server/security/WiFiBlocklistController;)V

    return-void
.end method
