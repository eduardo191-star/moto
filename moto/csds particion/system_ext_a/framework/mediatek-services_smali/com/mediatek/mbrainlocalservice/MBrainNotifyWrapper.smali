.class public Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;
.super Ljava/lang/Object;
.source "MBrainNotifyWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;
    }
.end annotation


# static fields
.field private static lock:Ljava/lang/Object;

.field private static mListener:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

.field private static sInstance:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 4
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->sInstance:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 5
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->lock:Ljava/lang/Object;

    .line 6
    sput-object v0, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->mListener:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static getInstance()Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;
    .registers 2

    .line 9
    sget-object v0, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 10
    :try_start_3
    sget-object v1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->sInstance:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    if-nez v1, :cond_e

    .line 11
    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    invoke-direct {v1}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;-><init>()V

    sput-object v1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->sInstance:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 13
    :cond_e
    sget-object v1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->sInstance:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    monitor-exit v0

    return-object v1

    .line 14
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method


# virtual methods
.method public activityChange(ZILjava/lang/String;I)V
    .registers 6
    .param p1, "isOnTop"    # Z
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "pid"    # I

    .line 22
    sget-object v0, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->mListener:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

    if-eqz v0, :cond_9

    .line 23
    sget-object v0, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->mListener:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;->notifyAMSChange(ZILjava/lang/String;I)V

    .line 25
    :cond_9
    return-void
.end method

.method public setAmsResumeListener(Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

    .line 28
    if-eqz p1, :cond_4

    .line 29
    sput-object p1, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->mListener:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;

    .line 31
    :cond_4
    return-void
.end method
