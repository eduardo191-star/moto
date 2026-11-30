.class public Landroid/app/servertransaction/WindowStateResizeItem;
.super Landroid/app/servertransaction/WindowStateTransactionItem;
.source "WindowStateResizeItem.java"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/servertransaction/WindowStateResizeItem;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "WindowStateResizeItem"


# instance fields
.field private blacklist mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

.field private blacklist mAlwaysConsumeSystemBars:Z

.field private blacklist mConfiguration:Landroid/util/MergedConfiguration;

.field private blacklist mDisplayId:I

.field private blacklist mDragResizing:Z

.field private blacklist mForceLayout:Z

.field private blacklist mFrames:Landroid/window/ClientWindowFrames;

.field private blacklist mInsetsState:Landroid/view/InsetsState;

.field private blacklist mReportDraw:Z

.field private blacklist mSyncSeqId:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 157
    new-instance v0, Landroid/app/servertransaction/WindowStateResizeItem$1;

    invoke-direct {v0}, Landroid/app/servertransaction/WindowStateResizeItem$1;-><init>()V

    sput-object v0, Landroid/app/servertransaction/WindowStateResizeItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Landroid/app/servertransaction/WindowStateTransactionItem;-><init>()V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 144
    invoke-direct {p0, p1}, Landroid/app/servertransaction/WindowStateTransactionItem;-><init>(Landroid/os/Parcel;)V

    .line 145
    sget-object v0, Landroid/window/ClientWindowFrames;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/ClientWindowFrames;

    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    .line 147
    sget-object v0, Landroid/util/MergedConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/MergedConfiguration;

    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    .line 148
    sget-object v0, Landroid/view/InsetsState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/InsetsState;

    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    .line 154
    sget-object v0, Landroid/window/ActivityWindowInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/ActivityWindowInfo;

    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    .line 155
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/app/servertransaction/WindowStateResizeItem-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/app/servertransaction/WindowStateResizeItem;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static blacklist obtain(Landroid/view/IWindow;Landroid/window/ClientWindowFrames;ZLandroid/util/MergedConfiguration;Landroid/view/InsetsState;ZZIIZLandroid/window/ActivityWindowInfo;)Landroid/app/servertransaction/WindowStateResizeItem;
    .registers 14
    .param p0, "window"    # Landroid/view/IWindow;
    .param p1, "frames"    # Landroid/window/ClientWindowFrames;
    .param p2, "reportDraw"    # Z
    .param p3, "configuration"    # Landroid/util/MergedConfiguration;
    .param p4, "insetsState"    # Landroid/view/InsetsState;
    .param p5, "forceLayout"    # Z
    .param p6, "alwaysConsumeSystemBars"    # Z
    .param p7, "displayId"    # I
    .param p8, "syncSeqId"    # I
    .param p9, "dragResizing"    # Z
    .param p10, "activityWindowInfo"    # Landroid/window/ActivityWindowInfo;

    .line 86
    nop

    .line 87
    const-class v0, Landroid/app/servertransaction/WindowStateResizeItem;

    invoke-static {v0}, Landroid/app/servertransaction/ObjectPool;->obtain(Ljava/lang/Class;)Landroid/app/servertransaction/ObjectPoolItem;

    move-result-object v0

    check-cast v0, Landroid/app/servertransaction/WindowStateResizeItem;

    .line 88
    .local v0, "instance":Landroid/app/servertransaction/WindowStateResizeItem;
    if-nez v0, :cond_11

    .line 89
    new-instance v1, Landroid/app/servertransaction/WindowStateResizeItem;

    invoke-direct {v1}, Landroid/app/servertransaction/WindowStateResizeItem;-><init>()V

    move-object v0, v1

    .line 91
    :cond_11
    invoke-virtual {v0, p0}, Landroid/app/servertransaction/WindowStateResizeItem;->setWindow(Landroid/view/IWindow;)V

    .line 92
    new-instance v1, Landroid/window/ClientWindowFrames;

    invoke-direct {v1, p1}, Landroid/window/ClientWindowFrames;-><init>(Landroid/window/ClientWindowFrames;)V

    iput-object v1, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    .line 93
    iput-boolean p2, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    .line 94
    new-instance v1, Landroid/util/MergedConfiguration;

    invoke-direct {v1, p3}, Landroid/util/MergedConfiguration;-><init>(Landroid/util/MergedConfiguration;)V

    iput-object v1, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    .line 95
    new-instance v1, Landroid/view/InsetsState;

    const/4 v2, 0x1

    invoke-direct {v1, p4, v2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;Z)V

    iput-object v1, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    .line 96
    iput-boolean p5, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    .line 97
    iput-boolean p6, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    .line 98
    iput p7, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    .line 99
    iput p8, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    .line 100
    iput-boolean p9, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    .line 101
    if-eqz p10, :cond_3e

    .line 102
    new-instance v1, Landroid/window/ActivityWindowInfo;

    invoke-direct {v1, p10}, Landroid/window/ActivityWindowInfo;-><init>(Landroid/window/ActivityWindowInfo;)V

    goto :goto_3f

    .line 103
    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    iput-object v1, v0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    .line 105
    return-object v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 169
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 170
    return v0

    .line 172
    :cond_4
    invoke-super {p0, p1}, Landroid/app/servertransaction/WindowStateTransactionItem;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    .line 173
    return v2

    .line 175
    :cond_c
    move-object v1, p1

    check-cast v1, Landroid/app/servertransaction/WindowStateResizeItem;

    .line 176
    .local v1, "other":Landroid/app/servertransaction/WindowStateResizeItem;
    iget-object v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    iget-object v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    iget-boolean v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    iget-boolean v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    if-ne v3, v4, :cond_5c

    iget-object v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    iget-object v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    .line 178
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    iget-object v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    iget-object v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    .line 179
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    iget-boolean v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    iget-boolean v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    if-ne v3, v4, :cond_5c

    iget-boolean v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    iget-boolean v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    if-ne v3, v4, :cond_5c

    iget v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    iget v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    if-ne v3, v4, :cond_5c

    iget v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    iget v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    if-ne v3, v4, :cond_5c

    iget-boolean v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    iget-boolean v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    if-ne v3, v4, :cond_5c

    iget-object v3, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    iget-object v4, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    .line 185
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    goto :goto_5d

    :cond_5c
    move v0, v2

    .line 176
    :goto_5d
    return v0
.end method

.method public blacklist execute(Landroid/app/ClientTransactionHandler;Landroid/view/IWindow;Landroid/app/servertransaction/PendingTransactionActions;)V
    .registers 19
    .param p1, "client"    # Landroid/app/ClientTransactionHandler;
    .param p2, "window"    # Landroid/view/IWindow;
    .param p3, "pendingActions"    # Landroid/app/servertransaction/PendingTransactionActions;

    .line 61
    move-object v1, p0

    .line 62
    iget-boolean v0, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    if-eqz v0, :cond_9

    const-string/jumbo v0, "windowResizedReport"

    goto :goto_c

    :cond_9
    const-string/jumbo v0, "windowResized"

    .line 61
    :goto_c
    const-wide/16 v2, 0x20

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 64
    :try_start_11
    iget-object v5, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    iget-boolean v6, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    iget-object v7, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    iget-object v8, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    iget-boolean v9, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    iget-boolean v10, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    iget v11, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    iget v12, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    iget-boolean v13, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    iget-object v14, v1, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    move-object/from16 v4, p2

    invoke-interface/range {v4 .. v14}, Landroid/view/IWindow;->resized(Landroid/window/ClientWindowFrames;ZLandroid/util/MergedConfiguration;Landroid/view/InsetsState;ZZIIZLandroid/window/ActivityWindowInfo;)V
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_2a} :catch_2b

    .line 72
    goto :goto_33

    .line 67
    :catch_2b
    move-exception v0

    .line 71
    .local v0, "e":Landroid/os/RemoteException;
    const-string v4, "WindowStateResizeItem"

    const-string v5, "The original window no longer exists in the new process"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_33
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 74
    return-void
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 190
    const/16 v0, 0x11

    .line 191
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    invoke-super {p0}, Landroid/app/servertransaction/WindowStateTransactionItem;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 192
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    .line 193
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    add-int/2addr v1, v2

    .line 194
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    .line 195
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 196
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    add-int/2addr v0, v2

    .line 197
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    add-int/2addr v1, v2

    .line 198
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    add-int/2addr v0, v2

    .line 199
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    add-int/2addr v1, v2

    .line 200
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    add-int/2addr v0, v2

    .line 201
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 202
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public blacklist recycle()V
    .registers 4

    .line 110
    invoke-super {p0}, Landroid/app/servertransaction/WindowStateTransactionItem;->recycle()V

    .line 111
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    .line 112
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    .line 113
    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    .line 114
    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    .line 115
    iput-boolean v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    .line 116
    iput-boolean v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    .line 117
    const/4 v2, -0x1

    iput v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    .line 118
    iput v2, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    .line 119
    iput-boolean v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    .line 120
    iput-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    .line 121
    invoke-static {p0}, Landroid/app/servertransaction/ObjectPool;->recycle(Landroid/app/servertransaction/ObjectPoolItem;)V

    .line 122
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WindowStateResizeItem{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-super {p0}, Landroid/app/servertransaction/WindowStateTransactionItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reportDrawn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", configuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activityWindowInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 129
    invoke-super {p0, p1, p2}, Landroid/app/servertransaction/WindowStateTransactionItem;->writeToParcel(Landroid/os/Parcel;I)V

    .line 130
    iget-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mFrames:Landroid/window/ClientWindowFrames;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 131
    iget-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mReportDraw:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 132
    iget-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mConfiguration:Landroid/util/MergedConfiguration;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 133
    iget-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mInsetsState:Landroid/view/InsetsState;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 134
    iget-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mForceLayout:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 135
    iget-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mAlwaysConsumeSystemBars:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 136
    iget v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDisplayId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 137
    iget v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mSyncSeqId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 138
    iget-boolean v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mDragResizing:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 139
    iget-object v0, p0, Landroid/app/servertransaction/WindowStateResizeItem;->mActivityWindowInfo:Landroid/window/ActivityWindowInfo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 140
    return-void
.end method
