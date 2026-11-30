.class final Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;
.super Ljava/lang/Object;
.source "AppSettingsInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/server/pm/AppSettingsInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MyPersistence"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;
    }
.end annotation


# static fields
.field private static final WRITE_SETTINGS_DELAY_MILLIS:J = 0xc8L


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mPersistence:Lcom/motorola/server/pm/AppSettingsPersistence;

.field final synthetic this$0:Lcom/motorola/server/pm/AppSettingsInternal;


# direct methods
.method static bridge synthetic -$$Nest$monUserRemoved(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->onUserRemoved(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwriteSettings(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettings(I)V

    return-void
.end method

.method private constructor <init>(Lcom/motorola/server/pm/AppSettingsInternal;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 346
    iput-object p1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->this$0:Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    new-instance p1, Lcom/motorola/server/pm/AppSettingsPersistence;

    invoke-direct {p1}, Lcom/motorola/server/pm/AppSettingsPersistence;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mPersistence:Lcom/motorola/server/pm/AppSettingsPersistence;

    .line 349
    new-instance p1, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;

    invoke-direct {p1, p0}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;-><init>(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;)V

    iput-object p1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/pm/AppSettingsInternal;Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;-><init>(Lcom/motorola/server/pm/AppSettingsInternal;)V

    return-void
.end method

.method private onUserRemoved(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 390
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 391
    return-void
.end method

.method private writeSettings(I)V
    .registers 9
    .param p1, "userId"    # I

    .line 352
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 353
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 354
    .local v0, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->this$0:Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-static {v1}, Lcom/motorola/server/pm/AppSettingsInternal;->-$$Nest$fgetmAppSettings(Lcom/motorola/server/pm/AppSettingsInternal;)Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 355
    :try_start_11
    iget-object v2, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->this$0:Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-static {v2}, Lcom/motorola/server/pm/AppSettingsInternal;->-$$Nest$fgetmAppSettings(Lcom/motorola/server/pm/AppSettingsInternal;)Ljava/util/Map;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 356
    .local v2, "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v2, :cond_52

    .line 357
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_52

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 358
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 359
    .local v5, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-interface {v5, v6}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 360
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    nop

    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v5    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_2b

    .line 363
    .end local v2    # "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :catchall_50
    move-exception v2

    goto :goto_59

    :cond_52
    monitor-exit v1
    :try_end_53
    .catchall {:try_start_11 .. :try_end_53} :catchall_50

    .line 364
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mPersistence:Lcom/motorola/server/pm/AppSettingsPersistence;

    invoke-virtual {v1, v0, p1}, Lcom/motorola/server/pm/AppSettingsPersistence;->writeForUser(Ljava/util/Map;I)V

    .line 365
    return-void

    .line 363
    :goto_59
    :try_start_59
    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_50

    throw v2
.end method


# virtual methods
.method public readSettingsForUserSync([I)Ljava/util/Map;
    .registers 8
    .param p1, "userIds"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation

    .line 377
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 378
    .local v0, "appSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p1

    if-ge v1, v2, :cond_3a

    .line 379
    iget-object v2, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mPersistence:Lcom/motorola/server/pm/AppSettingsPersistence;

    aget v3, p1, v1

    invoke-virtual {v2, v3}, Lcom/motorola/server/pm/AppSettingsPersistence;->readForUser(I)Ljava/util/Map;

    move-result-object v2

    .line 380
    .local v2, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-nez v2, :cond_2e

    .line 381
    invoke-static {}, Lcom/motorola/server/pm/AppSettingsInternal;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "appSettingsForUser is null: userId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v5, p1, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    goto :goto_37

    .line 384
    :cond_2e
    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    .end local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :goto_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_3a
    nop

    .line 386
    .end local v1    # "i":I
    return-object v0
.end method

.method public writeSettingsForUserAsync(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 368
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 369
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 370
    .local v0, "message":Landroid/os/Message;
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 371
    invoke-static {}, Lcom/motorola/server/pm/AppSettingsInternal;->-$$Nest$sfgetDEBUG()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 372
    invoke-static {}, Lcom/motorola/server/pm/AppSettingsInternal;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "writeSettingsForUserAsync delay = 200"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_21
    return-void
.end method
