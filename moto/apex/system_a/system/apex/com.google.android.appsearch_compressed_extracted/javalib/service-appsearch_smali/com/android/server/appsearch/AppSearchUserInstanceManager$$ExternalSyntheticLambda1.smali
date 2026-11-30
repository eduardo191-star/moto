.class public final synthetic Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Landroid/os/UserHandle;

.field public synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_1a

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$0:Landroid/os/UserHandle;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    .line 9
    .line 10
    check-cast p1, Ljava/lang/Void;

    .line 11
    .line 12
    invoke-static {v0, p0}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->deleteMigrationStatus(Landroid/os/UserHandle;Ljava/io/File;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_f
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$0:Landroid/os/UserHandle;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    .line 19
    .line 20
    check-cast p1, Ljava/lang/Void;

    .line 21
    .line 22
    invoke-static {v0, p0}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->deleteMigrationStatus(Landroid/os/UserHandle;Ljava/io/File;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
