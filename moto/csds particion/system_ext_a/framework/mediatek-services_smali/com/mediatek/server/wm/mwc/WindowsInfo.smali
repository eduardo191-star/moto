.class Lcom/mediatek/server/wm/mwc/WindowsInfo;
.super Ljava/lang/Object;
.source "WindowsInfo.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MwcAppList"


# instance fields
.field private mMultiWindowVisibility:Z

.field private final mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

.field private final mPackageName:Ljava/lang/String;

.field private final mPid:I

.field private final mWindowsName:Ljava/lang/String;

.field private visibilityClients:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/IBinder;",
            "Lcom/mediatek/server/wm/mwc/WindowInfo;",
            ">;"
        }
    .end annotation
.end field

.field private visibilityMultiWindowClients:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/IBinder;",
            "Lcom/mediatek/server/wm/mwc/WindowInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;ILcom/mediatek/server/wm/mwc/MwcAppList;)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "mwcAppList"    # Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    .line 66
    iput-object p1, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPackageName:Ljava/lang/String;

    .line 67
    iput p2, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    .line 68
    iput-object p3, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mWindowsName:Ljava/lang/String;

    .line 70
    return-void
.end method

.method private changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V
    .registers 5
    .param p1, "windowInfo"    # Lcom/mediatek/server/wm/mwc/WindowInfo;
    .param p2, "visibility"    # Z

    .line 285
    if-eqz p2, :cond_c

    .line 286
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getClient()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 288
    :cond_c
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getClient()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    :goto_15
    return-void
.end method

.method private notifyWindowsChange()V
    .registers 5

    .line 245
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 246
    .local v0, "hasMultiWindowVisibility":Z
    :goto_b
    iget-boolean v1, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMultiWindowVisibility:Z

    const-string v2, "MwcAppList"

    if-eq v1, v0, :cond_41

    .line 247
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_37

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyWindowsChange: notify window["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_37
    iput-boolean v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMultiWindowVisibility:Z

    .line 252
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-boolean v2, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMultiWindowVisibility:Z

    invoke-virtual {v1, p0, v2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->notifyWindowsMultiStatusChange(Lcom/mediatek/server/wm/mwc/WindowsInfo;Z)V

    goto :goto_4a

    .line 254
    :cond_41
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_4a

    .line 255
    const-string v1, "notifyWindowsChange: multi window visibility same, ignore!"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_4a
    :goto_4a
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getWindowsName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "      VisibilityWindowSize: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getVisibilityWindowSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 295
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "        "

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 296
    .local v1, "window":Lcom/mediatek/server/wm/mwc/WindowInfo;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 297
    .end local v1    # "window":Lcom/mediatek/server/wm/mwc/WindowInfo;
    goto :goto_3e

    .line 298
    :cond_61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "      VisibilityMultiWindowSize: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getVisibilityMultiWindowSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_85
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 300
    .restart local v1    # "window":Lcom/mediatek/server/wm/mwc/WindowInfo;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    .end local v1    # "window":Lcom/mediatek/server/wm/mwc/WindowInfo;
    goto :goto_85

    .line 302
    :cond_a6
    return-void
.end method

.method public existVisibilityWindowByMode(I)Z
    .registers 5
    .param p1, "windowMode"    # I

    .line 276
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 277
    .local v1, "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    invoke-virtual {v1}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowMode()I

    move-result v2

    if-ne v2, p1, :cond_1e

    .line 278
    const/4 v0, 0x1

    return v0

    .line 280
    .end local v1    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    :cond_1e
    goto :goto_a

    .line 281
    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPid()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    return v0
.end method

.method public getVisibilityMultiWindowSize()I
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public getVisibilityWindowSize()I
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public getWindowsName()Ljava/lang/String;
    .registers 2

    .line 266
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mWindowsName:Ljava/lang/String;

    return-object v0
.end method

.method public updateWindow(Ljava/lang/String;Ljava/lang/String;IIIILandroid/os/IBinder;I)V
    .registers 35
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "activityId"    # I
    .param p4, "uid"    # I
    .param p5, "windowMode"    # I
    .param p6, "windowType"    # I
    .param p7, "client"    # Landroid/os/IBinder;
    .param p8, "viewVisibility"    # I

    .line 105
    move-object/from16 v0, p0

    move/from16 v12, p5

    move/from16 v13, p6

    move-object/from16 v14, p7

    move/from16 v15, p8

    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    invoke-virtual {v1, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 106
    .local v11, "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v1}, Lcom/mediatek/server/wm/mwc/MwcAppList;->hasFloatWindow()Z

    move-result v16

    .line 107
    .local v16, "hasFloatWindow":Z
    invoke-static/range {p5 .. p6}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isFloatWindow(II)Z

    move-result v17

    .line 108
    .local v17, "isFloatWindow":Z
    const/4 v10, 0x1

    const/4 v9, 0x0

    if-nez v15, :cond_23

    move v1, v10

    goto :goto_24

    :cond_23
    move v1, v9

    :goto_24
    move v8, v1

    .line 109
    .local v8, "visibility":Z
    const/16 v18, 0x0

    .line 111
    .local v18, "isNewWindow":Z
    const-string v7, "MwcAppList"

    if-nez v11, :cond_5f

    .line 112
    if-nez v8, :cond_37

    .line 113
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_36

    .line 114
    const-string v1, "updateWindow: add window fail due to window not visibility"

    invoke-static {v7, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :cond_36
    return-void

    .line 118
    :cond_37
    new-instance v19, Lcom/mediatek/server/wm/mwc/WindowInfo;

    iget v5, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    iget-object v6, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    move-object/from16 v1, v19

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v20, v6

    move/from16 v6, p4

    move-object v14, v7

    move/from16 v7, p5

    move/from16 v21, v8

    .end local v8    # "visibility":Z
    .local v21, "visibility":Z
    move/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move-object v0, v11

    .end local v11    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    .local v0, "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    move-object/from16 v11, v20

    invoke-direct/range {v1 .. v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;ILcom/mediatek/server/wm/mwc/MwcAppList;)V

    move-object/from16 v11, v19

    .line 120
    .end local v0    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    .restart local v11    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    const/16 v18, 0x1

    goto :goto_74

    .line 122
    .end local v21    # "visibility":Z
    .restart local v8    # "visibility":Z
    :cond_5f
    move-object v14, v7

    move/from16 v21, v8

    move-object v0, v11

    .end local v8    # "visibility":Z
    .end local v11    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    .restart local v0    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    .restart local v21    # "visibility":Z
    invoke-virtual {v0, v12, v13, v15}, Lcom/mediatek/server/wm/mwc/WindowInfo;->isSameWith(III)Z

    move-result v1

    if-eqz v1, :cond_73

    .line 123
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_72

    .line 124
    const-string v1, "updateWindow: do not update due to window not change"

    invoke-static {v14, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :cond_72
    return-void

    .line 122
    :cond_73
    move-object v11, v0

    .line 131
    .end local v0    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    .restart local v11    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    :goto_74
    if-eqz v18, :cond_c3

    .line 132
    invoke-static/range {p5 .. p6}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isFloatWindow(II)Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 133
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v0, :cond_9a

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateWindow: new window, ams state to resume: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 135
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 134
    invoke-static {v14, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :cond_9a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v2, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    iget v3, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    const/4 v8, 0x1

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    .line 139
    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v1, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/server/am/AmsExtImpl;->notifyFloatWindow(Z)V

    move/from16 v1, v21

    const/4 v3, 0x0

    goto/16 :goto_1c6

    .line 132
    :cond_bb
    const/4 v2, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    const/4 v3, 0x0

    goto/16 :goto_1c6

    .line 142
    :cond_c3
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowMode()I

    move-result v1

    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowType()I

    move-result v3

    invoke-static {v1, v3}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isFloatWindow(II)Z

    move-result v1

    if-eqz v1, :cond_181

    .line 143
    invoke-static/range {p5 .. p6}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isFloatWindow(II)Z

    move-result v1

    if-nez v1, :cond_116

    .line 144
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_f8

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateWindow: window changed to not float, ams state to pause: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 146
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 145
    invoke-static {v14, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_f8
    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v3, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    iget v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    const/4 v9, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    .line 150
    iget-object v1, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v1, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/mediatek/server/am/AmsExtImpl;->notifyFloatWindow(Z)V

    move/from16 v1, v21

    goto/16 :goto_1c6

    .line 152
    :cond_116
    const/4 v3, 0x0

    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getViewVisibility()I

    move-result v1

    if-nez v1, :cond_11f

    move v10, v2

    goto :goto_120

    :cond_11f
    move v10, v3

    :goto_120
    move/from16 v1, v21

    .end local v21    # "visibility":Z
    .local v1, "visibility":Z
    if-eq v1, v10, :cond_1c6

    .line 153
    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_15d

    .line 154
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWindow: visibility change to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "ams state to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 155
    if-eqz v1, :cond_142

    const-string v5, "resume"

    goto :goto_144

    :cond_142
    const-string v5, "pause"

    :goto_144
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 156
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 154
    invoke-static {v14, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_15d
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v4, v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    iget v5, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    .line 160
    if-eqz v1, :cond_168

    move/from16 v25, v2

    goto :goto_16a

    .line 161
    :cond_168
    move/from16 v25, v3

    .line 158
    :goto_16a
    move-object/from16 v19, v4

    move/from16 v20, v5

    move-object/from16 v21, p2

    move-object/from16 v22, p1

    move/from16 v23, p3

    move/from16 v24, p4

    invoke-virtual/range {v19 .. v25}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    .line 162
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v4, v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    invoke-virtual {v4, v1}, Lcom/mediatek/server/am/AmsExtImpl;->notifyFloatWindow(Z)V

    goto :goto_1c6

    .line 166
    .end local v1    # "visibility":Z
    .restart local v21    # "visibility":Z
    :cond_181
    move/from16 v1, v21

    const/4 v3, 0x0

    .end local v21    # "visibility":Z
    .restart local v1    # "visibility":Z
    invoke-static/range {p5 .. p6}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isFloatWindow(II)Z

    move-result v4

    if-eqz v4, :cond_1c6

    .line 167
    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_1a8

    .line 168
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWindow: window changed to float, ams state to resume: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 169
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 168
    invoke-static {v14, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_1a8
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v4, v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    iget v5, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPid:I

    const/16 v25, 0x1

    move-object/from16 v19, v4

    move/from16 v20, v5

    move-object/from16 v21, p2

    move-object/from16 v22, p1

    move/from16 v23, p3

    move/from16 v24, p4

    invoke-virtual/range {v19 .. v25}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    .line 173
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v4, v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    invoke-virtual {v4, v2}, Lcom/mediatek/server/am/AmsExtImpl;->notifyFloatWindow(Z)V

    .line 179
    :cond_1c6
    :goto_1c6
    if-eqz v1, :cond_217

    .line 180
    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_1e6

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWindow: add window "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :cond_1e6
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    move-object/from16 v5, p7

    invoke-virtual {v4, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->binderLinkToDeath()V

    .line 185
    if-eqz v17, :cond_1f8

    .line 186
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v4, v5}, Lcom/mediatek/server/wm/mwc/MwcAppList;->addFloatWindow(Landroid/os/IBinder;)V

    goto :goto_1fd

    .line 188
    :cond_1f8
    iget-object v4, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v4, v5}, Lcom/mediatek/server/wm/mwc/MwcAppList;->reduceFloatWindow(Landroid/os/IBinder;)V

    .line 190
    :goto_1fd
    invoke-virtual {v11, v15}, Lcom/mediatek/server/wm/mwc/WindowInfo;->setViewVisibility(I)V

    .line 191
    invoke-virtual {v11, v12}, Lcom/mediatek/server/wm/mwc/WindowInfo;->setWindowMode(I)V

    .line 192
    invoke-virtual {v11, v13}, Lcom/mediatek/server/wm/mwc/WindowInfo;->setWindowType(I)V

    .line 193
    if-nez v16, :cond_213

    invoke-static/range {p5 .. p6}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isMultiWindow(II)Z

    move-result v4

    if-eqz v4, :cond_20f

    goto :goto_213

    .line 196
    :cond_20f
    invoke-direct {v0, v11, v3}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V

    goto :goto_24a

    .line 194
    :cond_213
    :goto_213
    invoke-direct {v0, v11, v2}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V

    goto :goto_24a

    .line 199
    :cond_217
    move-object/from16 v5, p7

    move-object v2, v14

    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_238

    .line 200
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateWindow: remove window-"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    :cond_238
    iget-object v2, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    invoke-virtual {v11}, Lcom/mediatek/server/wm/mwc/WindowInfo;->binderUnlinkToDeath()V

    .line 204
    if-eqz v17, :cond_247

    .line 205
    iget-object v2, v0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v2, v5}, Lcom/mediatek/server/wm/mwc/MwcAppList;->reduceFloatWindow(Landroid/os/IBinder;)V

    .line 207
    :cond_247
    invoke-direct {v0, v11, v3}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V

    .line 209
    :goto_24a
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->notifyWindowsChange()V

    .line 210
    return-void
.end method

.method public updateWindowForFloatWindow()V
    .registers 7

    .line 216
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mMwcAppList:Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/MwcAppList;->hasFloatWindow()Z

    move-result v0

    .line 217
    .local v0, "hasFloatWindow":Z
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityClients:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "MwcAppList"

    if-eqz v2, :cond_78

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/server/wm/mwc/WindowInfo;

    .line 218
    .local v2, "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowMode()I

    move-result v4

    .line 219
    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowType()I

    move-result v5

    .line 218
    invoke-static {v4, v5}, Lcom/mediatek/server/wm/mwc/MwcAppList;->isMultiWindow(II)Z

    move-result v4

    if-nez v4, :cond_77

    .line 220
    if-eqz v0, :cond_4d

    .line 221
    const/4 v4, 0x1

    invoke-direct {p0, v2, v4}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V

    .line 222
    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_77

    .line 223
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWindowForFloat multi window: enter, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_77

    .line 225
    :cond_4d
    iget-object v4, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getClient()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_77

    .line 226
    const/4 v4, 0x0

    invoke-direct {p0, v2, v4}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->changeMultiWindowClient(Lcom/mediatek/server/wm/mwc/WindowInfo;Z)V

    .line 227
    sget-boolean v4, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v4, :cond_77

    .line 228
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWindowForFloat multi window: exit, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    .end local v2    # "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    :cond_77
    :goto_77
    goto :goto_10

    .line 233
    :cond_78
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_a4

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateWindowForFloat multi window["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/WindowsInfo;->visibilityMultiWindowClients:Ljava/util/HashMap;

    .line 235
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 234
    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_a4
    invoke-direct {p0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->notifyWindowsChange()V

    .line 238
    return-void
.end method
