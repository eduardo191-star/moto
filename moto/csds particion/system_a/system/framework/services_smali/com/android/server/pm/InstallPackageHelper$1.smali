.class Lcom/android/server/pm/InstallPackageHelper$1;
.super Ljava/lang/Object;
.source "InstallPackageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/InstallPackageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/InstallPackageHelper;


# direct methods
.method constructor <init>(Lcom/android/server/pm/InstallPackageHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/pm/InstallPackageHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2693
    iput-object p1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 2696
    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    const-string v1, "/dev/cpuctl/dex2oat/tasks"

    invoke-virtual {v0, v1}, Lcom/android/server/pm/InstallPackageHelper;->getArtNodeInfo(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 2697
    .local v0, "artProcessPids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1e

    .line 2698
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v2}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fgetmArtCoreCount(Lcom/android/server/pm/InstallPackageHelper;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-ge v1, v2, :cond_43

    :cond_1e
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v1}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fgetmLoopCount(Lcom/android/server/pm/InstallPackageHelper;)I

    move-result v1

    const/16 v2, 0x14

    if-ge v1, v2, :cond_43

    .line 2699
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v2}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fgetmLoopCount(Lcom/android/server/pm/InstallPackageHelper;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fputmLoopCount(Lcom/android/server/pm/InstallPackageHelper;I)V

    invoke-static {v1, v3}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fputmLoopCount(Lcom/android/server/pm/InstallPackageHelper;I)V

    .line 2700
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    iget-object v1, v1, Lcom/android/server/pm/InstallPackageHelper;->mArtHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x28

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_ca

    .line 2703
    :cond_43
    const/4 v1, 0x0

    if-eqz v0, :cond_bd

    :try_start_46
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v3}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fgetmArtCoreCount(Lcom/android/server/pm/InstallPackageHelper;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-ne v2, v3, :cond_bd

    .line 2704
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_55
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_bd

    .line 2705
    nop

    .line 2707
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 2705
    const/16 v4, 0x3cf

    const/16 v5, 0x384

    invoke-static {v5, v4, v3}, Lcom/android/internal/content/NativeLibraryHelper;->setUclamp(III)I

    move-result v3

    .line 2708
    .local v3, "setUclampResult":I
    sget-boolean v6, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v6, :cond_ad

    .line 2709
    if-nez v3, :cond_ad

    .line 2710
    const-string v6, "PackageManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ArtsetUclamp,set pid "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ");set cpuMinFrep is ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ");set cpuMaxFrep is ="

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",result is ="

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_a8} :catch_ab
    .catchall {:try_start_46 .. :try_end_a8} :catchall_a9

    goto :goto_ad

    .line 2721
    .end local v2    # "i":I
    .end local v3    # "setUclampResult":I
    :catchall_a9
    move-exception v2

    goto :goto_b0

    .line 2718
    :catch_ab
    move-exception v2

    goto :goto_bd

    .line 2704
    .restart local v2    # "i":I
    :cond_ad
    :goto_ad
    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    .line 2721
    .end local v2    # "i":I
    :goto_b0
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v3, v1}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fputmLoopCount(Lcom/android/server/pm/InstallPackageHelper;I)V

    .line 2722
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    iget-object v1, v1, Lcom/android/server/pm/InstallPackageHelper;->mArtHandler:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2723
    throw v2

    .line 2721
    :cond_bd
    :goto_bd
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    invoke-static {v2, v1}, Lcom/android/server/pm/InstallPackageHelper;->-$$Nest$fputmLoopCount(Lcom/android/server/pm/InstallPackageHelper;I)V

    .line 2722
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper$1;->this$0:Lcom/android/server/pm/InstallPackageHelper;

    iget-object v1, v1, Lcom/android/server/pm/InstallPackageHelper;->mArtHandler:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2723
    nop

    .line 2725
    :goto_ca
    return-void
.end method
