.class public Lcom/android/server/art/DexoptHelper$Injector;
.super Ljava/lang/Object;
.source "DexoptHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexoptHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mConfig:Lcom/android/server/art/model/Config;

.field private final mContext:Landroid/content/Context;

.field private final mReporterExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 318
    iput-object p1, p0, Lcom/android/server/art/DexoptHelper$Injector;->mContext:Landroid/content/Context;

    .line 319
    iput-object p2, p0, Lcom/android/server/art/DexoptHelper$Injector;->mConfig:Lcom/android/server/art/model/Config;

    .line 320
    iput-object p3, p0, Lcom/android/server/art/DexoptHelper$Injector;->mReporterExecutor:Ljava/util/concurrent/Executor;

    .line 324
    invoke-virtual {p0}, Lcom/android/server/art/DexoptHelper$Injector;->getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;

    return-void
.end method


# virtual methods
.method public getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;
    .registers 2

    .line 345
    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/apphibernation/AppHibernationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/apphibernation/AppHibernationManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/apphibernation/AppHibernationManager;

    return-object p0
.end method

.method public getConfig()Lcom/android/server/art/model/Config;
    .registers 1

    .line 350
    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$Injector;->mConfig:Lcom/android/server/art/model/Config;

    return-object p0
.end method

.method getPrimaryDexopter(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/PrimaryDexopter;
    .registers 15

    .line 331
    new-instance v0, Lcom/android/server/art/PrimaryDexopter;

    iget-object v1, p0, Lcom/android/server/art/DexoptHelper$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/art/DexoptHelper$Injector;->mConfig:Lcom/android/server/art/model/Config;

    iget-object v3, p0, Lcom/android/server/art/DexoptHelper$Injector;->mReporterExecutor:Ljava/util/concurrent/Executor;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/android/server/art/PrimaryDexopter;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    return-object v0
.end method

.method getSecondaryDexopter(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/SecondaryDexopter;
    .registers 13

    .line 339
    new-instance v0, Lcom/android/server/art/SecondaryDexopter;

    iget-object v1, p0, Lcom/android/server/art/DexoptHelper$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/art/DexoptHelper$Injector;->mConfig:Lcom/android/server/art/model/Config;

    iget-object v3, p0, Lcom/android/server/art/DexoptHelper$Injector;->mReporterExecutor:Ljava/util/concurrent/Executor;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/android/server/art/SecondaryDexopter;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    return-object v0
.end method
