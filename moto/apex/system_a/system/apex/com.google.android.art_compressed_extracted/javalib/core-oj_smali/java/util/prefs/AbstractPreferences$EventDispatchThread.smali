.class Ljava/util/prefs/AbstractPreferences$EventDispatchThread;
.super Ljava/lang/Thread;
.source "AbstractPreferences.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/prefs/AbstractPreferences;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EventDispatchThread"
.end annotation


# direct methods
.method private constructor greylist-max-o <init>()V
    .registers 1

    .line 1503
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/util/prefs/AbstractPreferences-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/util/prefs/AbstractPreferences$EventDispatchThread;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 7

    .line 1507
    nop

    :goto_1
    const/4 v0, 0x0

    .line 1508
    .local v0, "event":Ljava/util/EventObject;
    invoke-static {}, Ljava/util/prefs/AbstractPreferences;->-$$Nest$sfgeteventQueue()Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 1510
    :goto_7
    :try_start_7
    invoke-static {}, Ljava/util/prefs/AbstractPreferences;->-$$Nest$sfgeteventQueue()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1511
    invoke-static {}, Ljava/util/prefs/AbstractPreferences;->-$$Nest$sfgeteventQueue()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    goto :goto_7

    .line 1517
    :catchall_19
    move-exception v2

    goto :goto_73

    .line 1513
    :catch_1b
    move-exception v2

    goto :goto_70

    .line 1512
    :cond_1d
    invoke-static {}, Ljava/util/prefs/AbstractPreferences;->-$$Nest$sfgeteventQueue()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EventObject;
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_28} :catch_1b
    .catchall {:try_start_7 .. :try_end_28} :catchall_19

    move-object v0, v2

    .line 1516
    nop

    .line 1517
    :try_start_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_19

    .line 1520
    invoke-virtual {v0}, Ljava/util/EventObject;->getSource()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/prefs/AbstractPreferences;

    .line 1521
    .local v1, "src":Ljava/util/prefs/AbstractPreferences;
    instance-of v2, v0, Ljava/util/prefs/PreferenceChangeEvent;

    if-eqz v2, :cond_4a

    .line 1522
    move-object v2, v0

    check-cast v2, Ljava/util/prefs/PreferenceChangeEvent;

    .line 1523
    .local v2, "pce":Ljava/util/prefs/PreferenceChangeEvent;
    invoke-virtual {v1}, Ljava/util/prefs/AbstractPreferences;->prefListeners()[Ljava/util/prefs/PreferenceChangeListener;

    move-result-object v3

    .line 1524
    .local v3, "listeners":[Ljava/util/prefs/PreferenceChangeListener;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3d
    array-length v5, v3

    if-ge v4, v5, :cond_48

    .line 1525
    aget-object v5, v3, v4

    invoke-interface {v5, v2}, Ljava/util/prefs/PreferenceChangeListener;->preferenceChange(Ljava/util/prefs/PreferenceChangeEvent;)V

    .line 1524
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    :cond_48
    nop

    .line 1526
    .end local v2    # "pce":Ljava/util/prefs/PreferenceChangeEvent;
    .end local v3    # "listeners":[Ljava/util/prefs/PreferenceChangeListener;
    .end local v4    # "i":I
    goto :goto_6f

    .line 1527
    :cond_4a
    move-object v2, v0

    check-cast v2, Ljava/util/prefs/NodeChangeEvent;

    .line 1528
    .local v2, "nce":Ljava/util/prefs/NodeChangeEvent;
    invoke-virtual {v1}, Ljava/util/prefs/AbstractPreferences;->nodeListeners()[Ljava/util/prefs/NodeChangeListener;

    move-result-object v3

    .line 1529
    .local v3, "listeners":[Ljava/util/prefs/NodeChangeListener;
    instance-of v4, v2, Ljava/util/prefs/AbstractPreferences$NodeAddedEvent;

    if-eqz v4, :cond_63

    .line 1530
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_56
    array-length v5, v3

    if-ge v4, v5, :cond_61

    .line 1531
    aget-object v5, v3, v4

    invoke-interface {v5, v2}, Ljava/util/prefs/NodeChangeListener;->childAdded(Ljava/util/prefs/NodeChangeEvent;)V

    .line 1530
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    :cond_61
    nop

    .end local v4    # "i":I
    goto :goto_6f

    .line 1534
    :cond_63
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_64
    array-length v5, v3

    if-ge v4, v5, :cond_6f

    .line 1535
    aget-object v5, v3, v4

    invoke-interface {v5, v2}, Ljava/util/prefs/NodeChangeListener;->childRemoved(Ljava/util/prefs/NodeChangeEvent;)V

    .line 1534
    add-int/lit8 v4, v4, 0x1

    goto :goto_64

    .line 1538
    .end local v0    # "event":Ljava/util/EventObject;
    .end local v1    # "src":Ljava/util/prefs/AbstractPreferences;
    .end local v2    # "nce":Ljava/util/prefs/NodeChangeEvent;
    .end local v3    # "listeners":[Ljava/util/prefs/NodeChangeListener;
    .end local v4    # "i":I
    :cond_6f
    :goto_6f
    goto :goto_1

    .line 1513
    .restart local v0    # "event":Ljava/util/EventObject;
    :goto_70
    nop

    .line 1515
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_71
    monitor-exit v1

    return-void

    .line 1517
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_19

    throw v2
.end method
