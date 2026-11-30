.class Lcom/motorola/datacollection/DataCollectionRegistry$Record;
.super Ljava/lang/Object;
.source "DataCollectionRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/datacollection/DataCollectionRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Record"
.end annotation


# instance fields
.field blacklist binder:Landroid/os/IBinder;

.field blacklist callback:Lcom/motorola/datacollection/IDataCollectionListener;

.field blacklist dw:Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/motorola/datacollection/DataCollectionRegistry$Record-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/motorola/datacollection/DataCollectionRegistry$Record;-><init>()V

    return-void
.end method
