.class Lcom/mediatek/server/wm/mwc/WindowInfo;
.super Ljava/lang/Object;
.source "WindowInfo.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MwcAppList"


# instance fields
.field private final mActivityId:I

.field private final mActivityName:Ljava/lang/String;

.field private final mClient:Landroid/os/IBinder;

.field private final mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

.field private mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

.field private final mPackageName:Ljava/lang/String;

.field private final mPid:I

.field private final mUid:I

.field private mViewVisibility:I

.field private mWindowMode:I

.field private final mWindowName:Ljava/lang/String;

.field private mWindowType:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;ILcom/mediatek/server/wm/mwc/MwcAppList;)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "activityId"    # I
    .param p4, "pid"    # I
    .param p5, "uid"    # I
    .param p6, "windowMode"    # I
    .param p7, "windowType"    # I
    .param p8, "client"    # Landroid/os/IBinder;
    .param p9, "viewVisibility"    # I
    .param p10, "mwcAppList"    # Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mPackageName:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mActivityName:Ljava/lang/String;

    .line 69
    iput p3, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mActivityId:I

    .line 70
    iput p4, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mPid:I

    .line 71
    iput p5, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mUid:I

    .line 72
    iput p6, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowMode:I

    .line 73
    iput p7, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowType:I

    .line 74
    iput p9, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mViewVisibility:I

    .line 75
    iput-object p8, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mClient:Landroid/os/IBinder;

    .line 76
    iput-object p10, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowName:Ljava/lang/String;

    .line 78
    return-void
.end method


# virtual methods
.method public binderLinkToDeath()V
    .registers 5

    .line 141
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    if-nez v0, :cond_71

    .line 142
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    const-string v1, "MwcAppList"

    if-eqz v0, :cond_22

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "binderLinkToDeath "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :cond_22
    new-instance v0, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-direct {v0, p0, v2}, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;-><init>(Lcom/mediatek/server/wm/mwc/WindowInfo;Lcom/mediatek/server/wm/mwc/MwcAppList;)V

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 147
    :try_start_2b
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mClient:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_33
    .catch Ljava/util/NoSuchElementException; {:try_start_2b .. :try_end_33} :catch_34
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    .line 155
    goto :goto_71

    .line 148
    :catch_34
    move-exception v0

    .line 149
    .local v0, "e":Ljava/lang/Exception;
    sget-boolean v2, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    const-string v3, "binderLinkToDeath error! this="

    if-eqz v2, :cond_50

    .line 150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6e

    .line 152
    :cond_50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :goto_6e
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 157
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_71
    :goto_71
    return-void
.end method

.method public binderUnlinkToDeath()V
    .registers 5

    .line 120
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    if-eqz v0, :cond_68

    .line 121
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    const-string v1, "MwcAppList"

    if-eqz v0, :cond_22

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "binderUnlinkToDeath "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_22
    :try_start_22
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mClient:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_2a
    .catch Ljava/util/NoSuchElementException; {:try_start_22 .. :try_end_2a} :catch_2b

    .line 132
    goto :goto_65

    .line 126
    :catch_2b
    move-exception v0

    .line 127
    .local v0, "e":Ljava/util/NoSuchElementException;
    sget-boolean v2, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    const-string v3, "binderUnlinkToDeath error! this="

    if-eqz v2, :cond_47

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_65

    .line 130
    :cond_47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    .end local v0    # "e":Ljava/util/NoSuchElementException;
    :goto_65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mMwcDeathRecipient:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 135
    :cond_68
    return-void
.end method

.method public getActivityId()I
    .registers 2

    .line 168
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mActivityId:I

    return v0
.end method

.method public getActivityName()Ljava/lang/String;
    .registers 2

    .line 164
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public getClient()Landroid/os/IBinder;
    .registers 2

    .line 172
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mClient:Landroid/os/IBinder;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPid()I
    .registers 2

    .line 85
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mPid:I

    return v0
.end method

.method public getUid()I
    .registers 2

    .line 89
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mUid:I

    return v0
.end method

.method public getViewVisibility()I
    .registers 2

    .line 109
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mViewVisibility:I

    return v0
.end method

.method public getWindowMode()I
    .registers 2

    .line 93
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowMode:I

    return v0
.end method

.method public getWindowName()Ljava/lang/String;
    .registers 2

    .line 160
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowName:Ljava/lang/String;

    return-object v0
.end method

.method public getWindowType()I
    .registers 2

    .line 101
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowType:I

    return v0
.end method

.method public isSameWith(III)Z
    .registers 5
    .param p1, "windowMode"    # I
    .param p2, "windowType"    # I
    .param p3, "viewVisibility"    # I

    .line 187
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowMode:I

    if-ne v0, p1, :cond_e

    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowType:I

    if-ne v0, p2, :cond_e

    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mViewVisibility:I

    if-ne v0, p3, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public setViewVisibility(I)V
    .registers 2
    .param p1, "viewVisibility"    # I

    .line 113
    iput p1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mViewVisibility:I

    .line 114
    return-void
.end method

.method public setWindowMode(I)V
    .registers 2
    .param p1, "windowMode"    # I

    .line 97
    iput p1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowMode:I

    .line 98
    return-void
.end method

.method public setWindowType(I)V
    .registers 2
    .param p1, "windowType"    # I

    .line 105
    iput p1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowType:I

    .line 106
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WindowInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mWindowType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", viewVisibility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mViewVisibility:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", client="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/WindowInfo;->mClient:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
