.class public abstract Lcom/motorola/datacollection/DataCollectionListener;
.super Ljava/lang/Object;
.source "DataCollectionListener.java"


# static fields
.field private static final blacklist LISTEN_EVENT_LOG:I = 0x1

.field private static final blacklist LISTEN_OLD_EVENT_LOG:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "DataCollectionListener"


# instance fields
.field public blacklist callback:Lcom/motorola/datacollection/IDataCollectionListener;

.field blacklist mHandler:Landroid/os/Handler;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/motorola/datacollection/DataCollectionListener$1;

    invoke-direct {v0, p0}, Lcom/motorola/datacollection/DataCollectionListener$1;-><init>(Lcom/motorola/datacollection/DataCollectionListener;)V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener;->callback:Lcom/motorola/datacollection/IDataCollectionListener;

    .line 47
    new-instance v0, Lcom/motorola/datacollection/DataCollectionListener$2;

    invoke-direct {v0, p0}, Lcom/motorola/datacollection/DataCollectionListener$2;-><init>(Lcom/motorola/datacollection/DataCollectionListener;)V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public abstract blacklist onEventLog(Ljava/lang/String;)V
.end method

.method public abstract blacklist onOldLogs(Ljava/lang/String;)V
.end method
