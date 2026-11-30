.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;IZLjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$1:I

    iput-boolean p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$2:Z

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$1:I

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$2:Z

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda141;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$YYLib8CUVWRM_bYtgIdP312k0qw(Lcom/android/server/wifi/WifiServiceImpl;IZLjava/lang/String;)V

    return-void
.end method
