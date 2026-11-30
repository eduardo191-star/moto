.class public final synthetic Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:[B

.field public final synthetic f$4:Landroid/net/wifi/IBooleanListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/usd/UsdServiceImpl;II[BLandroid/net/wifi/IBooleanListener;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$3:[B

    iput-object p5, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$4:Landroid/net/wifi/IBooleanListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$3:[B

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;->f$4:Landroid/net/wifi/IBooleanListener;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->$r8$lambda$dRzA8_NKyF4GeKV69yjgjOGCwWU(Lcom/android/server/wifi/usd/UsdServiceImpl;II[BLandroid/net/wifi/IBooleanListener;)V

    return-void
.end method
