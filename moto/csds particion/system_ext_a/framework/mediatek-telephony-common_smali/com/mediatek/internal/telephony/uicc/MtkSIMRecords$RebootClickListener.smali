.class Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;
.super Ljava/lang/Object;
.source "MtkSIMRecords.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RebootClickListener"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1354
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V

    return-void
.end method


# virtual methods
.method public whitelist onClick(Landroid/content/DialogInterface;I)V
    .registers 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 1357
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    const-string v1, "[RSU-SIMLOCK] Unlock Phone onClick"

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V

    .line 1358
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->access$200(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1359
    .local v0, "pm":Landroid/os/PowerManager;
    const-string v1, "Unlock state changed"

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 1360
    return-void
.end method
