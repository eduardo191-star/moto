.class final Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;
.super Ljava/lang/Object;
.source "AtomicFileDatastore.java"

# interfaces
.implements Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/adservices/shared/storage/AtomicFileDatastore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BatchUpdaterImpl"
.end annotation


# instance fields
.field private mChanged:Z

.field private final mUpdatedCachedData:Ljava/util/Map;


# direct methods
.method static bridge synthetic -$$Nest$fgetmUpdatedCachedData(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    return-object p0
.end method

.method constructor <init>(Ljava/util/Map;)V
    .registers 3

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    return-void
.end method

.method private putIfNewInternal(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V
    .registers 5

    .line 882
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->-$$Nest$smcheckValidKey(Ljava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 886
    invoke-static {v0, p3}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->-$$Nest$smcheckValueType(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    return-void

    .line 889
    :cond_f
    iget-object p3, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 890
    iput-boolean p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mChanged:Z

    return-void
.end method

.method private putInternal(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 873
    invoke-static {p1}, Lcom/android/adservices/shared/storage/AtomicFileDatastore;->-$$Nest$smcheckValidKey(Ljava/lang/String;)V

    .line 874
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 875
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 876
    iget-object v0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mUpdatedCachedData:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 877
    iput-boolean p1, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mChanged:Z

    :cond_17
    return-void
.end method


# virtual methods
.method isChanged()Z
    .registers 1

    .line 869
    iget-boolean p0, p0, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->mChanged:Z

    return p0
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .registers 3

    .line 840
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->putInternal(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public putBooleanIfNew(Ljava/lang/String;Z)V
    .registers 4

    .line 855
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-class v0, Ljava/lang/Boolean;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdaterImpl;->putIfNewInternal(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method
