.class final Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;
.super Ljava/lang/Object;
.source "AppHibernationService.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/apphibernation/AppHibernationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StatsPullAtomCallbackImpl"
.end annotation


# static fields
.field private static final MEGABYTE_IN_BYTES:I = 0xf4240


# instance fields
.field final synthetic this$0:Lcom/android/server/apphibernation/AppHibernationService;


# direct methods
.method private constructor <init>(Lcom/android/server/apphibernation/AppHibernationService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1084
    iput-object p1, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/apphibernation/AppHibernationService;Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;-><init>(Lcom/android/server/apphibernation/AppHibernationService;)V

    return-void
.end method


# virtual methods
.method public onPullAtom(ILjava/util/List;)I
    .registers 12
    .param p1, "atomTag"    # I
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)I"
        }
    .end annotation

    .line 1090
    .local p2, "data":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    invoke-static {}, Lcom/android/server/apphibernation/AppHibernationService;->isAppHibernationEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    const/16 v0, 0x277b

    if-eq p1, v0, :cond_f

    const/16 v0, 0x277d

    if-ne p1, v0, :cond_10

    .line 1093
    :cond_f
    return v1

    .line 1096
    :cond_10
    packed-switch p1, :pswitch_data_92

    .line 1131
    :pswitch_13
    const/4 v0, 0x1

    return v0

    .line 1113
    :pswitch_15
    const/4 v0, 0x0

    .line 1114
    .local v0, "hibernatedAppCount":I
    const-wide/16 v2, 0x0

    .line 1115
    .local v2, "storage_saved_byte":J
    iget-object v4, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    invoke-static {v4}, Lcom/android/server/apphibernation/AppHibernationService;->-$$Nest$fgetmLock(Lcom/android/server/apphibernation/AppHibernationService;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 1116
    :try_start_1f
    iget-object v5, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    invoke-static {v5}, Lcom/android/server/apphibernation/AppHibernationService;->-$$Nest$fgetmGlobalHibernationStates(Lcom/android/server/apphibernation/AppHibernationService;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_46

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/apphibernation/GlobalLevelState;

    .line 1117
    .local v6, "state":Lcom/android/server/apphibernation/GlobalLevelState;
    iget-boolean v7, v6, Lcom/android/server/apphibernation/GlobalLevelState;->hibernated:Z

    if-eqz v7, :cond_45

    .line 1118
    add-int/lit8 v0, v0, 0x1

    .line 1119
    iget-wide v7, v6, Lcom/android/server/apphibernation/GlobalLevelState;->savedByte:J

    add-long/2addr v2, v7

    goto :goto_45

    .line 1122
    .end local v6    # "state":Lcom/android/server/apphibernation/GlobalLevelState;
    :catchall_43
    move-exception v1

    goto :goto_54

    .line 1121
    :cond_45
    :goto_45
    goto :goto_2d

    .line 1122
    :cond_46
    monitor-exit v4
    :try_end_47
    .catchall {:try_start_1f .. :try_end_47} :catchall_43

    .line 1123
    const-wide/32 v4, 0xf4240

    div-long v4, v2, v4

    .line 1124
    invoke-static {p1, v0, v4, v5}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIJ)Landroid/util/StatsEvent;

    move-result-object v4

    .line 1123
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1129
    goto :goto_91

    .line 1122
    :goto_54
    :try_start_54
    monitor-exit v4
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_43

    throw v1

    .line 1098
    .end local v0    # "hibernatedAppCount":I
    .end local v2    # "storage_saved_byte":J
    :pswitch_56
    iget-object v0, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    invoke-static {v0}, Lcom/android/server/apphibernation/AppHibernationService;->-$$Nest$fgetmUserManager(Lcom/android/server/apphibernation/AppHibernationService;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserManager;->getAliveUsers()Ljava/util/List;

    move-result-object v0

    .line 1099
    .local v0, "userInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 1100
    .local v2, "numUsers":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_65
    if-ge v3, v2, :cond_8f

    .line 1101
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/UserInfo;

    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    .line 1102
    .local v4, "userId":I
    iget-object v5, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    invoke-static {v5}, Lcom/android/server/apphibernation/AppHibernationService;->-$$Nest$fgetmUserManager(Lcom/android/server/apphibernation/AppHibernationService;)Landroid/os/UserManager;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(I)Z

    move-result v5

    if-eqz v5, :cond_8c

    .line 1103
    iget-object v5, p0, Lcom/android/server/apphibernation/AppHibernationService$StatsPullAtomCallbackImpl;->this$0:Lcom/android/server/apphibernation/AppHibernationService;

    .line 1106
    invoke-virtual {v5, v4}, Lcom/android/server/apphibernation/AppHibernationService;->getHibernatingPackagesForUser(I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 1104
    invoke-static {p1, v5, v4}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(III)Landroid/util/StatsEvent;

    move-result-object v5

    .line 1103
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1100
    .end local v4    # "userId":I
    :cond_8c
    add-int/lit8 v3, v3, 0x1

    goto :goto_65

    :cond_8f
    nop

    .line 1111
    .end local v3    # "i":I
    nop

    .line 1133
    .end local v0    # "userInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v2    # "numUsers":I
    :goto_91
    return v1

    :pswitch_data_92
    .packed-switch 0x277b
        :pswitch_56
        :pswitch_13
        :pswitch_15
    .end packed-switch
.end method
