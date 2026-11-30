.class public Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;
.super Ljava/lang/Object;
.source "AppStateHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;
    }
.end annotation


# instance fields
.field private mAppState:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

.field private mPackageName:Ljava/lang/String;

.field private mUid:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getPackageName(Landroid/content/Intent;)Ljava/lang/String;
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 33
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 34
    .local v0, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    .line 35
    .local v1, "name":Ljava/lang/String;
    :goto_c
    return-object v1
.end method

.method private getUid(Landroid/content/Intent;)I
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 29
    const-string v0, "android.intent.extra.UID"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method


# virtual methods
.method public getPackageName()Ljava/lang/String;
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getState()I
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mAppState:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->getValue()I

    move-result v0

    return v0
.end method

.method public getUid()I
    .registers 2

    .line 43
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mUid:I

    return v0
.end method

.method public updateInfo(Landroid/content/Intent;)Z
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 12
    if-nez p1, :cond_4

    .line 13
    const/4 v0, 0x0

    return v0

    .line 15
    :cond_4
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 16
    sget-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REMOVED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mAppState:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    goto :goto_36

    .line 17
    :cond_15
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 18
    sget-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->ADDED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mAppState:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    goto :goto_36

    .line 19
    :cond_26
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 20
    sget-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REPLACE:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mAppState:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    .line 22
    :cond_36
    :goto_36
    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->getUid(Landroid/content/Intent;)I

    move-result v0

    iput v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mUid:I

    .line 23
    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->getPackageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->mPackageName:Ljava/lang/String;

    .line 25
    const/4 v0, 0x1

    return v0
.end method
