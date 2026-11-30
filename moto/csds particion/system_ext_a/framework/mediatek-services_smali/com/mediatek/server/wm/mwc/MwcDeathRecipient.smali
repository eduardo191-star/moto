.class Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;
.super Ljava/lang/Object;
.source "MwcDeathRecipient.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

.field private final mWindowInfo:Lcom/mediatek/server/wm/mwc/WindowInfo;


# direct methods
.method public constructor <init>(Lcom/mediatek/server/wm/mwc/WindowInfo;Lcom/mediatek/server/wm/mwc/MwcAppList;)V
    .registers 3
    .param p1, "windowInfo"    # Lcom/mediatek/server/wm/mwc/WindowInfo;
    .param p2, "mwcAppList"    # Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->mWindowInfo:Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 49
    iput-object p2, p0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 50
    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 2

    .line 54
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v0, p0}, Lcom/mediatek/server/wm/mwc/MwcAppList;->windowBinderDead(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V

    .line 55
    return-void
.end method

.method public getWindowInfo()Lcom/mediatek/server/wm/mwc/WindowInfo;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->mWindowInfo:Lcom/mediatek/server/wm/mwc/WindowInfo;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MwcDeathRecipient{windowInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->mWindowInfo:Lcom/mediatek/server/wm/mwc/WindowInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
