.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/util/SparseIntArray;

.field public final synthetic f$2:I

.field public final synthetic f$3:Z

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Landroid/net/wifi/IInterfaceCreationInfoCallback;

.field public final synthetic f$7:Landroid/util/SparseIntArray;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/util/SparseIntArray;IZILjava/lang/String;Landroid/net/wifi/IInterfaceCreationInfoCallback;Landroid/util/SparseIntArray;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/util/SparseIntArray;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    iput-boolean p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$3:Z

    iput p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$4:I

    iput-object p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$6:Landroid/net/wifi/IInterfaceCreationInfoCallback;

    iput-object p8, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$7:Landroid/util/SparseIntArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/util/SparseIntArray;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    iget-boolean v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$3:Z

    iget v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$4:I

    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$6:Landroid/net/wifi/IInterfaceCreationInfoCallback;

    iget-object v7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda27;->f$7:Landroid/util/SparseIntArray;

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$B16Zgh4Md16ccFd3lYZUAw8WF7g(Lcom/android/server/wifi/WifiServiceImpl;Landroid/util/SparseIntArray;IZILjava/lang/String;Landroid/net/wifi/IInterfaceCreationInfoCallback;Landroid/util/SparseIntArray;)V

    return-void
.end method
