.class public Lcom/mediatek/internal/telephony/ServiceStateTrackerExt;
.super Ljava/lang/Object;
.source "ServiceStateTrackerExt.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;


# static fields
.field static final blacklist TAG:Ljava/lang/String; = "SSTExt"


# instance fields
.field protected blacklist mContext:Landroid/content/Context;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/mediatek/internal/telephony/ServiceStateTrackerExt;->mContext:Landroid/content/Context;

    .line 54
    return-void
.end method


# virtual methods
.method public blacklist allowSpnDisplayed()Z
    .registers 2

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 61
    const-string v0, "SSTExt"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    return-void
.end method

.method public blacklist modifyRsrpThresholdsForRsrpBoost(Landroid/os/PersistableBundle;II)Z
    .registers 5
    .param p1, "config"    # Landroid/os/PersistableBundle;
    .param p2, "cellIdentityType"    # I
    .param p3, "rsrpBoost"    # I

    .line 70
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onUpdateSpnDisplay(Ljava/lang/String;Landroid/telephony/ServiceState;I)Ljava/lang/String;
    .registers 4
    .param p1, "plmn"    # Ljava/lang/String;
    .param p2, "ss"    # Landroid/telephony/ServiceState;
    .param p3, "phoneId"    # I

    .line 57
    return-object p1
.end method
