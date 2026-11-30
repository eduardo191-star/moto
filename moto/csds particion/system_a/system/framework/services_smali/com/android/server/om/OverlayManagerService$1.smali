.class Lcom/android/server/om/OverlayManagerService$1;
.super Landroid/content/om/IOverlayManager$Stub;
.source "OverlayManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/om/OverlayManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/om/OverlayManagerService;


# direct methods
.method public static synthetic $r8$lambda$brKP91vTER4zoSOxWJ1OnJjU4jQ(Lcom/android/server/om/OverlayManagerService;Landroid/content/pm/UserPackage;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$mupdateTargetPackagesLocked(Lcom/android/server/om/OverlayManagerService;Landroid/content/pm/UserPackage;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/om/OverlayManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/om/OverlayManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 593
    iput-object p1, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-direct {p0}, Landroid/content/om/IOverlayManager$Stub;-><init>()V

    return-void
.end method

.method private enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V
    .registers 8
    .param p1, "overlay"    # Landroid/content/om/OverlayIdentifier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "methodName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "realUserId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 1137
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v0}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlayInfo(Landroid/content/om/OverlayIdentifier;I)Landroid/content/om/OverlayInfo;

    move-result-object v0

    .line 1139
    .local v0, "overlayInfo":Landroid/content/om/OverlayInfo;
    if-eqz v0, :cond_1a

    .line 1144
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1145
    .local v1, "callingUid":I
    iget-object v2, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v2}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmActorEnforcer(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayActorEnforcer;

    move-result-object v2

    invoke-virtual {v2, v0, p2, v1, p3}, Lcom/android/server/om/OverlayActorEnforcer;->enforceActor(Landroid/content/om/OverlayInfo;Ljava/lang/String;II)V

    .line 1146
    return-void

    .line 1140
    .end local v1    # "callingUid":I
    :cond_1a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to retrieve overlay information for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private enforceDumpPermission(Ljava/lang/String;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1132
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1133
    return-void
.end method

.method private executeAllRequests(Landroid/content/om/OverlayManagerTransaction;)V
    .registers 7
    .param p1, "transaction"    # Landroid/content/om/OverlayManagerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
        }
    .end annotation

    .line 1000
    if-eqz p1, :cond_3f

    .line 1004
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v0}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1006
    const/4 v1, 0x0

    .line 1007
    .local v1, "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    :try_start_a
    invoke-virtual {p1}, Landroid/content/om/OverlayManagerTransaction;->getRequests()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/om/OverlayManagerTransaction$Request;>;"
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 1008
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/om/OverlayManagerTransaction$Request;

    .line 1009
    .local v3, "request":Landroid/content/om/OverlayManagerTransaction$Request;
    nop

    .line 1010
    invoke-direct {p0, v3}, Lcom/android/server/om/OverlayManagerService$1;->executeRequest(Landroid/content/om/OverlayManagerTransaction$Request;)Ljava/util/Set;

    move-result-object v4

    .line 1009
    invoke-static {v1, v4}, Lcom/android/internal/util/CollectionUtils;->addAll(Ljava/util/Set;Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v4

    move-object v1, v4

    .line 1011
    .end local v3    # "request":Landroid/content/om/OverlayManagerTransaction$Request;
    goto :goto_e

    .line 1022
    .end local v1    # "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/om/OverlayManagerTransaction$Request;>;"
    :catchall_25
    move-exception v1

    goto :goto_3d

    .line 1007
    .restart local v1    # "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    .restart local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/om/OverlayManagerTransaction$Request;>;"
    :cond_27
    nop

    .line 1016
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/om/OverlayManagerTransaction$Request;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_2c
    .catchall {:try_start_a .. :try_end_2c} :catchall_25

    .line 1018
    .local v2, "ident":J
    :try_start_2c
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4, v1}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$mupdateTargetPackagesLocked(Lcom/android/server/om/OverlayManagerService;Ljava/util/Set;)V
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_37

    .line 1020
    :try_start_31
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1021
    nop

    .line 1022
    .end local v1    # "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    .end local v2    # "ident":J
    monitor-exit v0

    .line 1023
    return-void

    .line 1020
    .restart local v1    # "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    .restart local v2    # "ident":J
    :catchall_37
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1021
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    throw v4

    .line 1022
    .end local v1    # "affectedPackagesToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    .end local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_31 .. :try_end_3e} :catchall_25

    throw v1

    .line 1001
    :cond_3f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null transaction"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private executeRequest(Landroid/content/om/OverlayManagerTransaction$Request;)Ljava/util/Set;
    .registers 10
    .param p1, "request"    # Landroid/content/om/OverlayManagerTransaction$Request;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/om/OverlayManagerTransaction$Request;",
            ")",
            "Ljava/util/Set<",
            "Landroid/content/pm/UserPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
        }
    .end annotation

    .line 923
    const-string v0, "Transaction contains a null request"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 924
    iget-object v0, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    const-string v1, "Transaction overlay identifier must be non-null"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 927
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 929
    .local v0, "callingUid":I
    iget v1, p1, Landroid/content/om/OverlayManagerTransaction$Request;->type:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    iget v1, p1, Landroid/content/om/OverlayManagerTransaction$Request;->type:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1b

    :cond_1a
    goto :goto_2f

    .line 957
    :cond_1b
    iget v1, p1, Landroid/content/om/OverlayManagerTransaction$Request;->userId:I

    invoke-virtual {p1}, Landroid/content/om/OverlayManagerTransaction$Request;->typeToString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v1

    .line 958
    .local v1, "realUserId":I
    iget-object v2, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    invoke-virtual {p1}, Landroid/content/om/OverlayManagerTransaction$Request;->typeToString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3, v1}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    goto :goto_72

    .line 931
    .end local v1    # "realUserId":I
    :goto_2f
    iget v1, p1, Landroid/content/om/OverlayManagerTransaction$Request;->userId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_120

    .line 940
    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_106

    .line 945
    const/4 v1, -0x1

    .line 949
    .restart local v1    # "realUserId":I
    iget-object v2, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    invoke-virtual {v2}, Landroid/content/om/OverlayIdentifier;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 950
    .local v2, "pkgName":Ljava/lang/String;
    if-eqz v0, :cond_51

    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmPackageManager(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerService$PackageManagerHelperImpl;

    move-result-object v3

    .line 951
    invoke-virtual {v3, v0}, Lcom/android/server/om/OverlayManagerService$PackageManagerHelperImpl;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v3

    .line 950
    invoke-static {v3, v2}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_52

    :cond_51
    goto :goto_71

    .line 952
    :cond_52
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UID "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " does own packagename "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 955
    .end local v2    # "pkgName":Ljava/lang/String;
    :goto_71
    nop

    .line 961
    :goto_72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 963
    .local v2, "ident":J
    :try_start_76
    iget v4, p1, Landroid/content/om/OverlayManagerTransaction$Request;->type:I

    packed-switch v4, :pswitch_data_140

    .line 988
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "unsupported request: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "callingUid":I
    .end local v1    # "realUserId":I
    .end local v2    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "request":Landroid/content/om/OverlayManagerTransaction$Request;
    throw v4

    .line 991
    .restart local v0    # "callingUid":I
    .restart local v1    # "realUserId":I
    .restart local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "request":Landroid/content/om/OverlayManagerTransaction$Request;
    :catchall_93
    move-exception v4

    goto :goto_102

    .line 985
    :pswitch_95
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v4

    iget-object v5, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    invoke-virtual {v4, v5}, Lcom/android/server/om/OverlayManagerServiceImpl;->unregisterFabricatedOverlay(Landroid/content/om/OverlayIdentifier;)Ljava/util/Set;

    move-result-object v4
    :try_end_a1
    .catchall {:try_start_76 .. :try_end_a1} :catchall_93

    .line 991
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 985
    return-object v4

    .line 976
    :pswitch_a5
    :try_start_a5
    iget-object v4, p1, Landroid/content/om/OverlayManagerTransaction$Request;->extras:Landroid/os/Bundle;

    const-string v5, "fabricated_overlay"

    const-class v6, Landroid/os/FabricatedOverlayInternal;

    .line 977
    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/FabricatedOverlayInternal;

    .line 980
    .local v4, "fabricated":Landroid/os/FabricatedOverlayInternal;
    const-string/jumbo v5, "no fabricated overlay attached to request"

    invoke-static {v4, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 982
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->registerFabricatedOverlay(Landroid/os/FabricatedOverlayInternal;)Ljava/util/Set;

    move-result-object v5
    :try_end_c1
    .catchall {:try_start_a5 .. :try_end_c1} :catchall_93

    .line 991
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 982
    return-object v5

    .line 973
    .end local v4    # "fabricated":Landroid/os/FabricatedOverlayInternal;
    :pswitch_c5
    :try_start_c5
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v4

    iget-object v5, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v1}, Lcom/android/server/om/OverlayManagerServiceImpl;->setEnabled(Landroid/content/om/OverlayIdentifier;ZI)Ljava/util/Set;

    move-result-object v4
    :try_end_d2
    .catchall {:try_start_c5 .. :try_end_d2} :catchall_93

    .line 991
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 973
    return-object v4

    .line 965
    :pswitch_d6
    const/4 v4, 0x0

    .line 966
    .local v4, "result":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    :try_start_d7
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v5

    iget-object v6, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    .line 967
    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7, v1}, Lcom/android/server/om/OverlayManagerServiceImpl;->setEnabled(Landroid/content/om/OverlayIdentifier;ZI)Ljava/util/Set;

    move-result-object v5

    .line 966
    invoke-static {v4, v5}, Lcom/android/internal/util/CollectionUtils;->addAll(Ljava/util/Set;Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v5

    move-object v4, v5

    .line 968
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v5

    iget-object v6, p1, Landroid/content/om/OverlayManagerTransaction$Request;->overlay:Landroid/content/om/OverlayIdentifier;

    .line 969
    invoke-virtual {v5, v6, v1}, Lcom/android/server/om/OverlayManagerServiceImpl;->setHighestPriority(Landroid/content/om/OverlayIdentifier;I)Ljava/util/Set;

    move-result-object v5

    .line 968
    invoke-static {v4, v5}, Lcom/android/internal/util/CollectionUtils;->addAll(Ljava/util/Set;Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v5

    move-object v4, v5

    .line 970
    invoke-static {v4}, Lcom/android/internal/util/CollectionUtils;->emptyIfNull(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5
    :try_end_fe
    .catchall {:try_start_d7 .. :try_end_fe} :catchall_93

    .line 991
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 970
    return-object v5

    .line 991
    .end local v4    # "result":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/UserPackage;>;"
    :goto_102
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 992
    throw v4

    .line 941
    .end local v1    # "realUserId":I
    .end local v2    # "ident":J
    :cond_106
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v3, "202768292"

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x534e4554

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 942
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Non-root shell cannot fabricate overlays"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 932
    :cond_120
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/om/OverlayManagerTransaction$Request;->typeToString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " unsupported for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/content/om/OverlayManagerTransaction$Request;->userId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_data_140
    .packed-switch 0x0
        :pswitch_d6
        :pswitch_c5
        :pswitch_a5
        :pswitch_95
    .end packed-switch
.end method

.method private handleIncomingUser(ILjava/lang/String;)I
    .registers 10
    .param p1, "userId"    # I
    .param p2, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1121
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 1122
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1121
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    move v2, p1

    move-object v5, p2

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public commit(Landroid/content/om/OverlayManagerTransaction;)V
    .registers 11
    .param p1, "transaction"    # Landroid/content/om/OverlayManagerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 901
    const-wide/32 v0, 0x4000000

    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OMS#commit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_20

    .line 903
    :try_start_17
    invoke-direct {p0, p1}, Lcom/android/server/om/OverlayManagerService$1;->executeAllRequests(Landroid/content/om/OverlayManagerTransaction;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1a} :catch_22
    .catchall {:try_start_17 .. :try_end_1a} :catchall_20

    .line 914
    nop

    .line 916
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 917
    nop

    .line 918
    return-void

    .line 916
    :catchall_20
    move-exception v2

    goto :goto_84

    .line 904
    :catch_22
    move-exception v2

    .line 905
    .local v2, "e":Ljava/lang/Exception;
    :try_start_23
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_20

    .line 907
    .local v3, "ident":J
    :try_start_27
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$mrestoreSettings(Lcom/android/server/om/OverlayManagerService;)V
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_7e

    .line 909
    :try_start_2c
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 910
    nop

    .line 911
    const-string v5, "OverlayManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "commit failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 912
    new-instance v5, Ljava/lang/SecurityException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "commit failed"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 913
    sget-boolean v7, Landroid/os/Build;->IS_DEBUGGABLE:Z

    nop

    if-eqz v7, :cond_71

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ": "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_73

    :cond_71
    const-string v7, ""

    :goto_73
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    throw v5

    .line 909
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    :catchall_7e
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 910
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    throw v5
    :try_end_84
    .catchall {:try_start_2c .. :try_end_84} :catchall_20

    .line 916
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "transaction":Landroid/content/om/OverlayManagerTransaction;
    :goto_84
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 917
    throw v2
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 12
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1036
    new-instance v0, Lcom/android/server/om/DumpState;

    invoke-direct {v0}, Lcom/android/server/om/DumpState;-><init>()V

    .line 1037
    .local v0, "dumpState":Lcom/android/server/om/DumpState;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/android/server/om/DumpState;->setUserId(I)V

    .line 1039
    const/4 v2, 0x0

    .line 1040
    .local v2, "opti":I
    :goto_a
    array-length v3, p3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge v2, v3, :cond_b7

    .line 1041
    aget-object v3, p3, v2

    .line 1042
    .local v3, "opt":Ljava/lang/String;
    if-eqz v3, :cond_b7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_b7

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2d

    if-eq v6, v7, :cond_23

    .line 1043
    goto/16 :goto_b7

    .line 1045
    :cond_23
    add-int/lit8 v2, v2, 0x1

    .line 1047
    const-string v4, "-a"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    goto/16 :goto_b5

    .line 1049
    :cond_2f
    const-string v4, "-h"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 1050
    const-string v1, "dump [-h] [--verbose] [--user USER_ID] [[FIELD] PACKAGE]"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1051
    const-string v1, "  Print debugging information about the overlay manager."

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1052
    const-string v1, "  With optional parameter PACKAGE, limit output to the specified"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1053
    const-string v1, "  package. With optional parameter FIELD, limit output to"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1054
    const-string v1, "  the value of that SettingsItem field. Field names are"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1055
    const-string v1, "  case insensitive and out.println the m prefix can be omitted,"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1056
    const-string v1, "  so the following are equivalent: mState, mstate, State, state."

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1057
    return-void

    .line 1058
    :cond_5b
    const-string v4, "--user"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_90

    .line 1059
    array-length v4, p3

    if-lt v2, v4, :cond_6c

    .line 1060
    const-string v1, "Error: user missing argument"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1061
    return-void

    .line 1064
    :cond_6c
    :try_start_6c
    aget-object v4, p3, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/android/server/om/DumpState;->setUserId(I)V
    :try_end_75
    .catch Ljava/lang/NumberFormatException; {:try_start_6c .. :try_end_75} :catch_78

    .line 1065
    add-int/lit8 v2, v2, 0x1

    .line 1069
    goto :goto_b5

    .line 1066
    :catch_78
    move-exception v1

    .line 1067
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: user argument is not a number: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, p3, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1068
    return-void

    .line 1070
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_90
    const-string v4, "--verbose"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9c

    .line 1071
    invoke-virtual {v0, v5}, Lcom/android/server/om/DumpState;->setVerbose(Z)V

    goto :goto_b5

    .line 1073
    :cond_9c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown argument: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "; use -h for help"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1075
    .end local v3    # "opt":Ljava/lang/String;
    :goto_b5
    goto/16 :goto_a

    .line 1076
    :cond_b7
    :goto_b7
    array-length v3, p3

    if-ge v2, v3, :cond_13f

    .line 1077
    aget-object v3, p3, v2

    .line 1078
    .local v3, "arg":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    .line 1079
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_17a

    :cond_c5
    goto/16 :goto_134

    :sswitch_c7
    const-string v4, "basecodepath"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x4

    goto :goto_134

    :sswitch_d1
    const-string/jumbo v5, "packagename"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c5

    move v1, v4

    goto :goto_134

    :sswitch_dc
    const-string/jumbo v4, "isenabled"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x6

    goto :goto_134

    :sswitch_e7
    const-string/jumbo v4, "state"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x5

    goto :goto_134

    :sswitch_f2
    const-string v4, "category"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/16 v1, 0x9

    goto :goto_134

    :sswitch_fd
    const-string/jumbo v4, "ismutable"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x7

    goto :goto_134

    :sswitch_108
    const-string/jumbo v4, "userid"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    move v1, v5

    goto :goto_134

    :sswitch_113
    const-string/jumbo v4, "priority"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/16 v1, 0x8

    goto :goto_134

    :sswitch_11f
    const-string/jumbo v4, "targetpackagename"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x2

    goto :goto_134

    :sswitch_12a
    const-string/jumbo v4, "targetoverlayablename"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    const/4 v1, 0x3

    :goto_134
    packed-switch v1, :pswitch_data_1a4

    .line 1093
    invoke-virtual {v0, v3}, Lcom/android/server/om/DumpState;->setOverlyIdentifier(Ljava/lang/String;)V

    goto :goto_13f

    .line 1090
    :pswitch_13b
    invoke-virtual {v0, v3}, Lcom/android/server/om/DumpState;->setField(Ljava/lang/String;)V

    .line 1091
    nop

    .line 1097
    .end local v3    # "arg":Ljava/lang/String;
    :cond_13f
    :goto_13f
    invoke-virtual {v0}, Lcom/android/server/om/DumpState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_14f

    array-length v1, p3

    if-ge v2, v1, :cond_14f

    .line 1098
    aget-object v1, p3, v2

    invoke-virtual {v0, v1}, Lcom/android/server/om/DumpState;->setOverlyIdentifier(Ljava/lang/String;)V

    .line 1099
    add-int/lit8 v2, v2, 0x1

    .line 1102
    :cond_14f
    const-string v1, "dump"

    invoke-direct {p0, v1}, Lcom/android/server/om/OverlayManagerService$1;->enforceDumpPermission(Ljava/lang/String;)V

    .line 1103
    iget-object v1, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v1}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1104
    :try_start_15b
    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v3

    invoke-virtual {v3, p2, v0}, Lcom/android/server/om/OverlayManagerServiceImpl;->dump(Ljava/io/PrintWriter;Lcom/android/server/om/DumpState;)V

    .line 1105
    invoke-virtual {v0}, Lcom/android/server/om/DumpState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_176

    .line 1106
    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmPackageManager(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerService$PackageManagerHelperImpl;

    move-result-object v3

    invoke-virtual {v3, p2, v0}, Lcom/android/server/om/OverlayManagerService$PackageManagerHelperImpl;->dump(Ljava/io/PrintWriter;Lcom/android/server/om/DumpState;)V

    goto :goto_176

    .line 1108
    :catchall_174
    move-exception v3

    goto :goto_178

    :cond_176
    :goto_176
    monitor-exit v1

    .line 1109
    return-void

    .line 1108
    :goto_178
    monitor-exit v1
    :try_end_179
    .catchall {:try_start_15b .. :try_end_179} :catchall_174

    throw v3

    :sswitch_data_17a
    .sparse-switch
        -0x685a1e7c -> :sswitch_12a
        -0x4a674a60 -> :sswitch_11f
        -0x4577865c -> :sswitch_113
        -0x31d4cdda -> :sswitch_108
        -0x3188d944 -> :sswitch_fd
        0x302bcfe -> :sswitch_f2
        0x68ac491 -> :sswitch_e7
        0x1a483ad7 -> :sswitch_dc
        0x36391bd1 -> :sswitch_d1
        0x64f6f963 -> :sswitch_c7
    .end sparse-switch

    :pswitch_data_1a4
    .packed-switch 0x0
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
        :pswitch_13b
    .end packed-switch
.end method

.method public getAllOverlays(I)Ljava/util/Map;
    .registers 7
    .param p1, "userIdArg"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/om/OverlayInfo;",
            ">;>;"
        }
    .end annotation

    .line 597
    const-wide/32 v0, 0x4000000

    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OMS#getAllOverlays "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 598
    const-string v2, "getAllOverlays"

    invoke-direct {p0, p1, v2}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v2

    .line 600
    .local v2, "realUserId":I
    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_36

    .line 601
    :try_start_24
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlaysForUser(I)Ljava/util/Map;

    move-result-object v4

    monitor-exit v3
    :try_end_2f
    .catchall {:try_start_24 .. :try_end_2f} :catchall_33

    .line 604
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 601
    return-object v4

    .line 602
    :catchall_33
    move-exception v4

    :try_start_34
    monitor-exit v3
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "userIdArg":I
    :try_start_35
    throw v4
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 604
    .end local v2    # "realUserId":I
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "userIdArg":I
    :catchall_36
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 605
    throw v2
.end method

.method public getDefaultOverlayPackages()[Ljava/lang/String;
    .registers 7

    .line 857
    const-wide/32 v0, 0x4000000

    :try_start_3
    const-string v2, "OMS#getDefaultOverlayPackages"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 858
    iget-object v2, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "android.permission.MODIFY_THEME_OVERLAY"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 861
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_31

    .line 863
    .local v2, "ident":J
    :try_start_18
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_36

    .line 864
    :try_start_1f
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/om/OverlayManagerServiceImpl;->getDefaultOverlayPackages()[Ljava/lang/String;

    move-result-object v5

    monitor-exit v4
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_33

    .line 867
    :try_start_2a
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_31

    .line 870
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 864
    return-object v5

    .line 870
    .end local v2    # "ident":J
    :catchall_31
    move-exception v2

    goto :goto_3c

    .line 865
    .restart local v2    # "ident":J
    :catchall_33
    move-exception v5

    :try_start_34
    monitor-exit v4
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    .end local v2    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    :try_start_35
    throw v5
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 867
    .restart local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    :catchall_36
    move-exception v4

    :try_start_37
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 868
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    throw v4
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_31

    .line 870
    .end local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    :goto_3c
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 871
    throw v2
.end method

.method public getOverlayInfo(Ljava/lang/String;I)Landroid/content/om/OverlayInfo;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 630
    new-instance v0, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v0, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lcom/android/server/om/OverlayManagerService$1;->getOverlayInfoByIdentifier(Landroid/content/om/OverlayIdentifier;I)Landroid/content/om/OverlayInfo;

    move-result-object v0

    return-object v0
.end method

.method public getOverlayInfoByIdentifier(Landroid/content/om/OverlayIdentifier;I)Landroid/content/om/OverlayInfo;
    .registers 8
    .param p1, "overlay"    # Landroid/content/om/OverlayIdentifier;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 636
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/content/om/OverlayIdentifier;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    :cond_8
    goto :goto_44

    .line 641
    :cond_9
    const-wide/32 v0, 0x4000000

    :try_start_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OMS#getOverlayInfo "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 642
    const-string v2, "getOverlayInfo"

    invoke-direct {p0, p2, v2}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v2

    .line 644
    .local v2, "realUserId":I
    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_2d
    .catchall {:try_start_c .. :try_end_2d} :catchall_3f

    .line 645
    :try_start_2d
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlayInfo(Landroid/content/om/OverlayIdentifier;I)Landroid/content/om/OverlayInfo;

    move-result-object v4

    monitor-exit v3
    :try_end_38
    .catchall {:try_start_2d .. :try_end_38} :catchall_3c

    .line 648
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 645
    return-object v4

    .line 646
    :catchall_3c
    move-exception v4

    :try_start_3d
    monitor-exit v3
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local p2    # "userIdArg":I
    :try_start_3e
    throw v4
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3f

    .line 648
    .end local v2    # "realUserId":I
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local p2    # "userIdArg":I
    :catchall_3f
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 649
    throw v2

    .line 637
    :goto_44
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOverlayInfosForTarget(Ljava/lang/String;I)Ljava/util/List;
    .registers 8
    .param p1, "targetPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/content/om/OverlayInfo;",
            ">;"
        }
    .end annotation

    .line 611
    if-nez p1, :cond_7

    .line 612
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 616
    :cond_7
    const-wide/32 v0, 0x4000000

    :try_start_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OMS#getOverlayInfosForTarget "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 617
    const-string v2, "getOverlayInfosForTarget"

    invoke-direct {p0, p2, v2}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v2

    .line 619
    .local v2, "realUserId":I
    iget-object v3, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v3}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_3d

    .line 620
    :try_start_2b
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlayInfosForTarget(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v4

    monitor-exit v3
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_3a

    .line 623
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 620
    return-object v4

    .line 621
    :catchall_3a
    move-exception v4

    :try_start_3b
    monitor-exit v3
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "targetPackageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    :try_start_3c
    throw v4
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3d

    .line 623
    .end local v2    # "realUserId":I
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "targetPackageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :catchall_3d
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 624
    throw v2
.end method

.method public getPartitionOrder()Ljava/lang/String;
    .registers 2

    .line 1152
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v0}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlayConfig()Lcom/android/internal/content/om/OverlayConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/content/om/OverlayConfig;->getPartitionOrder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public invalidateCachesForOverlay(Ljava/lang/String;I)V
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 876
    if-nez p1, :cond_3

    .line 877
    return-void

    .line 880
    :cond_3
    new-instance v0, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v0, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 881
    .local v0, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v1, "invalidateCachesForOverlay"

    invoke-direct {p0, p2, v1}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v1

    .line 882
    .local v1, "realUserId":I
    const-string/jumbo v2, "invalidateCachesForOverlay"

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 883
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 885
    .local v2, "ident":J
    :try_start_19
    iget-object v4, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v4}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_52

    .line 887
    :try_start_20
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v5}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Lcom/android/server/om/OverlayManagerServiceImpl;->removeIdmapForOverlay(Landroid/content/om/OverlayIdentifier;I)V
    :try_end_29
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_20 .. :try_end_29} :catch_2c
    .catchall {:try_start_20 .. :try_end_29} :catchall_2a

    .line 890
    goto :goto_4a

    .line 891
    :catchall_2a
    move-exception v5

    goto :goto_50

    .line 888
    :catch_2c
    move-exception v5

    nop

    .line 889
    .local v5, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_2e
    const-string v6, "OverlayManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "invalidate caches for overlay \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\' failed"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 891
    .end local v5    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_4a
    monitor-exit v4
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_2a

    .line 893
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 894
    nop

    .line 895
    return-void

    .line 891
    :goto_50
    :try_start_50
    monitor-exit v4
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_2a

    .end local v0    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v1    # "realUserId":I
    .end local v2    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    :try_start_51
    throw v5
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_52

    .line 893
    .restart local v0    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v1    # "realUserId":I
    .restart local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :catchall_52
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 894
    throw v4
.end method

.method public isDefaultPartitionOrder()Z
    .registers 2

    .line 1159
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v0}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/om/OverlayManagerServiceImpl;->getOverlayConfig()Lcom/android/internal/content/om/OverlayConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/content/om/OverlayConfig;->isDefaultPartitionOrder()Z

    move-result v0

    return v0
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 15
    .param p1, "in"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "out"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "err"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "args"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "callback"    # Landroid/os/ShellCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1030
    new-instance v0, Lcom/android/server/om/OverlayManagerShellCommand;

    iget-object v1, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/android/server/om/OverlayManagerShellCommand;-><init>(Landroid/content/Context;Landroid/content/om/IOverlayManager;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    .line 1032
    return-void
.end method

.method public setEnabled(Ljava/lang/String;ZI)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "enable"    # Z
    .param p3, "userIdArg"    # I

    .line 655
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 656
    return v0

    .line 660
    :cond_4
    const-wide/32 v1, 0x4000000

    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setEnabled "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 662
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 663
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v4, "setEnabled"

    invoke-direct {p0, p3, v4}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v4

    .line 664
    .local v4, "realUserId":I
    const-string/jumbo v5, "setEnabled"

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 666
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_58

    .line 668
    .local v5, "ident":J
    :try_start_39
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v7}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_68

    .line 670
    :try_start_40
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    iget-object v9, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v9}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v9

    .line 671
    invoke-virtual {v9, v3, p2, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->setEnabled(Landroid/content/om/OverlayIdentifier;ZI)Ljava/util/Set;

    move-result-object v9

    .line 670
    invoke-static {v8, v9}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$mupdateTargetPackagesLocked(Lcom/android/server/om/OverlayManagerService;Ljava/util/Set;)V
    :try_end_4f
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_40 .. :try_end_4f} :catch_5c
    .catchall {:try_start_40 .. :try_end_4f} :catchall_5a

    .line 672
    :try_start_4f
    monitor-exit v7
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_5a

    .line 678
    :try_start_50
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_58

    .line 681
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 672
    const/4 v0, 0x1

    return v0

    .line 681
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    :catchall_58
    move-exception v0

    goto :goto_6e

    .line 676
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    :catchall_5a
    move-exception v0

    goto :goto_66

    .line 673
    :catch_5c
    move-exception v8

    nop

    .line 674
    .local v8, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_5e
    monitor-exit v7
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5a

    .line 678
    :try_start_5f
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_58

    .line 681
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 674
    return v0

    .line 676
    .end local v8    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_66
    :try_start_66
    monitor-exit v7
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_5a

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "enable":Z
    .end local p3    # "userIdArg":I
    :try_start_67
    throw v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_68

    .line 678
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "enable":Z
    .restart local p3    # "userIdArg":I
    :catchall_68
    move-exception v0

    :try_start_69
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 679
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "enable":Z
    .end local p3    # "userIdArg":I
    throw v0
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_58

    .line 681
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "enable":Z
    .restart local p3    # "userIdArg":I
    :goto_6e
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 682
    throw v0
.end method

.method public setEnabledExclusive(Ljava/lang/String;ZI)Z
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "enable"    # Z
    .param p3, "userIdArg"    # I

    .line 688
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-nez p2, :cond_6

    :cond_5
    goto :goto_79

    .line 693
    :cond_6
    const-wide/32 v1, 0x4000000

    :try_start_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setEnabledExclusive "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 695
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 696
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v4, "setEnabledExclusive"

    invoke-direct {p0, p3, v4}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v4

    .line 697
    .local v4, "realUserId":I
    const-string/jumbo v5, "setEnabledExclusive"

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 699
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_3b
    .catchall {:try_start_9 .. :try_end_3b} :catchall_5f

    .line 701
    .local v5, "ident":J
    :try_start_3b
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v7}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_6f

    .line 703
    :try_start_42
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v8}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v8

    invoke-virtual {v8, v3, v0, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->setEnabledExclusive(Landroid/content/om/OverlayIdentifier;ZI)Ljava/util/Optional;

    move-result-object v8

    iget-object v9, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    new-instance v10, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v10, v9}, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/om/OverlayManagerService;)V

    .line 705
    invoke-virtual {v8, v10}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_56
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_42 .. :try_end_56} :catch_63
    .catchall {:try_start_42 .. :try_end_56} :catchall_61

    .line 707
    :try_start_56
    monitor-exit v7
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_61

    .line 713
    :try_start_57
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5f

    .line 716
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 707
    const/4 v0, 0x1

    return v0

    .line 716
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    :catchall_5f
    move-exception v0

    goto :goto_75

    .line 711
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    :catchall_61
    move-exception v0

    goto :goto_6d

    .line 708
    :catch_63
    move-exception v8

    nop

    .line 709
    .local v8, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_65
    monitor-exit v7
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_61

    .line 713
    :try_start_66
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_5f

    .line 716
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 709
    return v0

    .line 711
    .end local v8    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_6d
    :try_start_6d
    monitor-exit v7
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_61

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "enable":Z
    .end local p3    # "userIdArg":I
    :try_start_6e
    throw v0
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_6f

    .line 713
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "enable":Z
    .restart local p3    # "userIdArg":I
    :catchall_6f
    move-exception v0

    :try_start_70
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 714
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "enable":Z
    .end local p3    # "userIdArg":I
    throw v0
    :try_end_75
    .catchall {:try_start_70 .. :try_end_75} :catchall_5f

    .line 716
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "enable":Z
    .restart local p3    # "userIdArg":I
    :goto_75
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 717
    throw v0

    .line 689
    :goto_79
    return v0
.end method

.method public setEnabledExclusiveInCategory(Ljava/lang/String;I)Z
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 723
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 724
    return v0

    .line 728
    :cond_4
    const-wide/32 v1, 0x4000000

    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setEnabledExclusiveInCategory "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 730
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 731
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v4, "setEnabledExclusiveInCategory"

    invoke-direct {p0, p2, v4}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v4

    .line 733
    .local v4, "realUserId":I
    const-string/jumbo v5, "setEnabledExclusiveInCategory"

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 735
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_55

    .line 737
    .local v5, "ident":J
    :try_start_31
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v7}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_65

    .line 739
    :try_start_38
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v8}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v3, v9, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->setEnabledExclusive(Landroid/content/om/OverlayIdentifier;ZI)Ljava/util/Optional;

    move-result-object v8

    iget-object v10, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    new-instance v11, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v11, v10}, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/om/OverlayManagerService;)V

    .line 741
    invoke-virtual {v8, v11}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_4d
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_38 .. :try_end_4d} :catch_59
    .catchall {:try_start_38 .. :try_end_4d} :catchall_57

    .line 742
    :try_start_4d
    monitor-exit v7
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_57

    .line 748
    :try_start_4e
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_55

    .line 751
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 742
    return v9

    .line 751
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    :catchall_55
    move-exception v0

    goto :goto_6b

    .line 746
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    :catchall_57
    move-exception v0

    goto :goto_63

    .line 743
    :catch_59
    move-exception v8

    nop

    .line 744
    .local v8, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_5b
    monitor-exit v7
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_57

    .line 748
    :try_start_5c
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_55

    .line 751
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 744
    return v0

    .line 746
    .end local v8    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_63
    :try_start_63
    monitor-exit v7
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_57

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    :try_start_64
    throw v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    .line 748
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :catchall_65
    move-exception v0

    :try_start_66
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 749
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    throw v0
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_55

    .line 751
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :goto_6b
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 752
    throw v0
.end method

.method public setHighestPriority(Ljava/lang/String;I)Z
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 792
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 793
    return v0

    .line 797
    :cond_4
    const-wide/32 v1, 0x4000000

    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setHighestPriority "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 799
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 800
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v4, "setHighestPriority"

    invoke-direct {p0, p2, v4}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v4

    .line 801
    .local v4, "realUserId":I
    const-string/jumbo v5, "setHighestPriority"

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 803
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_50

    .line 805
    .local v5, "ident":J
    :try_start_31
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v7}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_60

    .line 807
    :try_start_38
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    iget-object v9, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v9}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v9

    .line 808
    invoke-virtual {v9, v3, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->setHighestPriority(Landroid/content/om/OverlayIdentifier;I)Ljava/util/Set;

    move-result-object v9

    .line 807
    invoke-static {v8, v9}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$mupdateTargetPackagesLocked(Lcom/android/server/om/OverlayManagerService;Ljava/util/Set;)V
    :try_end_47
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_38 .. :try_end_47} :catch_54
    .catchall {:try_start_38 .. :try_end_47} :catchall_52

    .line 809
    :try_start_47
    monitor-exit v7
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_52

    .line 815
    :try_start_48
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_50

    .line 818
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 809
    const/4 v0, 0x1

    return v0

    .line 818
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    :catchall_50
    move-exception v0

    goto :goto_66

    .line 813
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    :catchall_52
    move-exception v0

    goto :goto_5e

    .line 810
    :catch_54
    move-exception v8

    nop

    .line 811
    .local v8, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_56
    monitor-exit v7
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_52

    .line 815
    :try_start_57
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_50

    .line 818
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 811
    return v0

    .line 813
    .end local v8    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_5e
    :try_start_5e
    monitor-exit v7
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_52

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    :try_start_5f
    throw v0
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_60

    .line 815
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :catchall_60
    move-exception v0

    :try_start_61
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 816
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    throw v0
    :try_end_66
    .catchall {:try_start_61 .. :try_end_66} :catchall_50

    .line 818
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :goto_66
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 819
    throw v0
.end method

.method public setLowestPriority(Ljava/lang/String;I)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userIdArg"    # I

    .line 824
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 825
    return v0

    .line 829
    :cond_4
    const-wide/32 v1, 0x4000000

    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setLowestPriority "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 831
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 832
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v4, "setLowestPriority"

    invoke-direct {p0, p2, v4}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v4

    .line 833
    .local v4, "realUserId":I
    const-string/jumbo v5, "setLowestPriority"

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 835
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_55

    .line 837
    .local v5, "ident":J
    :try_start_31
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v7}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_65

    .line 839
    :try_start_38
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v8}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v8

    invoke-virtual {v8, v3, v4}, Lcom/android/server/om/OverlayManagerServiceImpl;->setLowestPriority(Landroid/content/om/OverlayIdentifier;I)Ljava/util/Optional;

    move-result-object v8

    iget-object v9, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    new-instance v10, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v10, v9}, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/om/OverlayManagerService;)V

    .line 840
    invoke-virtual {v8, v10}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_4c
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_38 .. :try_end_4c} :catch_59
    .catchall {:try_start_38 .. :try_end_4c} :catchall_57

    .line 841
    :try_start_4c
    monitor-exit v7
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_57

    .line 847
    :try_start_4d
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_55

    .line 850
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 841
    const/4 v0, 0x1

    return v0

    .line 850
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    :catchall_55
    move-exception v0

    goto :goto_6b

    .line 845
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    :catchall_57
    move-exception v0

    goto :goto_63

    .line 842
    :catch_59
    move-exception v8

    nop

    .line 843
    .local v8, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_5b
    monitor-exit v7
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_57

    .line 847
    :try_start_5c
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_55

    .line 850
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 843
    return v0

    .line 845
    .end local v8    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_63
    :try_start_63
    monitor-exit v7
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_57

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    :try_start_64
    throw v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    .line 847
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "realUserId":I
    .restart local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :catchall_65
    move-exception v0

    :try_start_66
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 848
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userIdArg":I
    throw v0
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_55

    .line 850
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "realUserId":I
    .end local v5    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userIdArg":I
    :goto_6b
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 851
    throw v0
.end method

.method public setPriority(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "parentPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "userIdArg"    # I

    .line 758
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-nez p2, :cond_6

    :cond_5
    goto :goto_7e

    .line 763
    :cond_6
    const-wide/32 v1, 0x4000000

    :try_start_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OMS#setPriority "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 766
    new-instance v3, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v3, p1}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 767
    .local v3, "overlay":Landroid/content/om/OverlayIdentifier;
    new-instance v4, Landroid/content/om/OverlayIdentifier;

    invoke-direct {v4, p2}, Landroid/content/om/OverlayIdentifier;-><init>(Ljava/lang/String;)V

    .line 768
    .local v4, "parentOverlay":Landroid/content/om/OverlayIdentifier;
    const-string/jumbo v5, "setPriority"

    invoke-direct {p0, p3, v5}, Lcom/android/server/om/OverlayManagerService$1;->handleIncomingUser(ILjava/lang/String;)I

    move-result v5

    .line 769
    .local v5, "realUserId":I
    const-string/jumbo v6, "setPriority"

    invoke-direct {p0, v3, v6, v5}, Lcom/android/server/om/OverlayManagerService$1;->enforceActor(Landroid/content/om/OverlayIdentifier;Ljava/lang/String;I)V

    .line 771
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6
    :try_end_40
    .catchall {:try_start_9 .. :try_end_40} :catchall_64

    .line 773
    .local v6, "ident":J
    :try_start_40
    iget-object v8, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v8}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmLock(Lcom/android/server/om/OverlayManagerService;)Ljava/lang/Object;

    move-result-object v8

    monitor-enter v8
    :try_end_47
    .catchall {:try_start_40 .. :try_end_47} :catchall_74

    .line 775
    :try_start_47
    iget-object v9, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    invoke-static {v9}, Lcom/android/server/om/OverlayManagerService;->-$$Nest$fgetmImpl(Lcom/android/server/om/OverlayManagerService;)Lcom/android/server/om/OverlayManagerServiceImpl;

    move-result-object v9

    invoke-virtual {v9, v3, v4, v5}, Lcom/android/server/om/OverlayManagerServiceImpl;->setPriority(Landroid/content/om/OverlayIdentifier;Landroid/content/om/OverlayIdentifier;I)Ljava/util/Optional;

    move-result-object v9

    iget-object v10, p0, Lcom/android/server/om/OverlayManagerService$1;->this$0:Lcom/android/server/om/OverlayManagerService;

    new-instance v11, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v11, v10}, Lcom/android/server/om/OverlayManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/om/OverlayManagerService;)V

    .line 776
    invoke-virtual {v9, v11}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_5b
    .catch Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException; {:try_start_47 .. :try_end_5b} :catch_68
    .catchall {:try_start_47 .. :try_end_5b} :catchall_66

    .line 777
    :try_start_5b
    monitor-exit v8
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_66

    .line 783
    :try_start_5c
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_64

    .line 786
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 777
    const/4 v0, 0x1

    return v0

    .line 786
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "parentOverlay":Landroid/content/om/OverlayIdentifier;
    .end local v5    # "realUserId":I
    .end local v6    # "ident":J
    :catchall_64
    move-exception v0

    goto :goto_7a

    .line 781
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "parentOverlay":Landroid/content/om/OverlayIdentifier;
    .restart local v5    # "realUserId":I
    .restart local v6    # "ident":J
    :catchall_66
    move-exception v0

    goto :goto_72

    .line 778
    :catch_68
    move-exception v9

    nop

    .line 779
    .local v9, "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :try_start_6a
    monitor-exit v8
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_66

    .line 783
    :try_start_6b
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_64

    .line 786
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 779
    return v0

    .line 781
    .end local v9    # "e":Lcom/android/server/om/OverlayManagerServiceImpl$OperationFailedException;
    :goto_72
    :try_start_72
    monitor-exit v8
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_66

    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "parentOverlay":Landroid/content/om/OverlayIdentifier;
    .end local v5    # "realUserId":I
    .end local v6    # "ident":J
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "parentPackageName":Ljava/lang/String;
    .end local p3    # "userIdArg":I
    :try_start_73
    throw v0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_74

    .line 783
    .restart local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .restart local v4    # "parentOverlay":Landroid/content/om/OverlayIdentifier;
    .restart local v5    # "realUserId":I
    .restart local v6    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "parentPackageName":Ljava/lang/String;
    .restart local p3    # "userIdArg":I
    :catchall_74
    move-exception v0

    :try_start_75
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 784
    nop

    .end local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "parentPackageName":Ljava/lang/String;
    .end local p3    # "userIdArg":I
    throw v0
    :try_end_7a
    .catchall {:try_start_75 .. :try_end_7a} :catchall_64

    .line 786
    .end local v3    # "overlay":Landroid/content/om/OverlayIdentifier;
    .end local v4    # "parentOverlay":Landroid/content/om/OverlayIdentifier;
    .end local v5    # "realUserId":I
    .end local v6    # "ident":J
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerService$1;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "parentPackageName":Ljava/lang/String;
    .restart local p3    # "userIdArg":I
    :goto_7a
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 787
    throw v0

    .line 759
    :goto_7e
    return v0
.end method
