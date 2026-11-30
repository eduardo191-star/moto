.class final Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;
.super Ljava/lang/Object;
.source "ForkJoinPool.java"

# interfaces
.implements Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/ForkJoinPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DefaultForkJoinWorkerThreadFactory"
.end annotation


# static fields
.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field static volatile blacklist commonACC:Ljava/security/AccessControlContext;

.field static volatile blacklist regularACC:Ljava/security/AccessControlContext;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1014
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->JLA:Ljava/lang/JavaLangAccess;

    return-void
.end method

.method constructor greylist-max-o <init>()V
    .registers 1

    .line 991
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist newCommonWithACC(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;
    .registers 6
    .param p0, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1036
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->commonACC:Ljava/security/AccessControlContext;

    .line 1037
    .local v0, "acc":Ljava/security/AccessControlContext;
    if-nez v0, :cond_4d

    .line 1038
    new-instance v1, Ljava/security/Permissions;

    invoke-direct {v1}, Ljava/security/Permissions;-><init>()V

    .line 1039
    .local v1, "ps":Ljava/security/Permissions;
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "getClassLoader"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1040
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "setContextClassLoader"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1041
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "modifyThread"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1042
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "enableContextClassLoaderOverride"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1043
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "modifyThreadGroup"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1044
    new-instance v2, Ljava/security/AccessControlContext;

    new-instance v3, Ljava/security/ProtectionDomain;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1}, Ljava/security/ProtectionDomain;-><init>(Ljava/security/CodeSource;Ljava/security/PermissionCollection;)V

    filled-new-array {v3}, [Ljava/security/ProtectionDomain;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/security/AccessControlContext;-><init>([Ljava/security/ProtectionDomain;)V

    move-object v0, v2

    sput-object v2, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->commonACC:Ljava/security/AccessControlContext;

    .line 1048
    .end local v1    # "ps":Ljava/security/Permissions;
    :cond_4d
    new-instance v1, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory$2;

    invoke-direct {v1, p0}, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory$2;-><init>(Ljava/util/concurrent/ForkJoinPool;)V

    invoke-static {v1, v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;Ljava/security/AccessControlContext;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ForkJoinWorkerThread;

    return-object v1
.end method

.method static blacklist newRegularWithACC(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;
    .registers 6
    .param p0, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1018
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->regularACC:Ljava/security/AccessControlContext;

    .line 1019
    .local v0, "acc":Ljava/security/AccessControlContext;
    if-nez v0, :cond_2f

    .line 1020
    new-instance v1, Ljava/security/Permissions;

    invoke-direct {v1}, Ljava/security/Permissions;-><init>()V

    .line 1021
    .local v1, "ps":Ljava/security/Permissions;
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "getClassLoader"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1022
    new-instance v2, Ljava/lang/RuntimePermission;

    const-string v3, "setContextClassLoader"

    invoke-direct {v2, v3}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/security/Permissions;->add(Ljava/security/Permission;)V

    .line 1023
    new-instance v2, Ljava/security/AccessControlContext;

    new-instance v3, Ljava/security/ProtectionDomain;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1}, Ljava/security/ProtectionDomain;-><init>(Ljava/security/CodeSource;Ljava/security/PermissionCollection;)V

    filled-new-array {v3}, [Ljava/security/ProtectionDomain;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/security/AccessControlContext;-><init>([Ljava/security/ProtectionDomain;)V

    move-object v0, v2

    sput-object v2, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->regularACC:Ljava/security/AccessControlContext;

    .line 1027
    .end local v1    # "ps":Ljava/security/Permissions;
    :cond_2f
    new-instance v1, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory$1;

    invoke-direct {v1, p0}, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory$1;-><init>(Ljava/util/concurrent/ForkJoinPool;)V

    invoke-static {v1, v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;Ljava/security/AccessControlContext;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ForkJoinWorkerThread;

    return-object v1
.end method


# virtual methods
.method public final whitelist test-api newThread(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;
    .registers 3
    .param p1, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1000
    invoke-static {p1}, Ljava/util/concurrent/ForkJoinPool$DefaultForkJoinWorkerThreadFactory;->newRegularWithACC(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;

    move-result-object v0

    return-object v0
.end method
