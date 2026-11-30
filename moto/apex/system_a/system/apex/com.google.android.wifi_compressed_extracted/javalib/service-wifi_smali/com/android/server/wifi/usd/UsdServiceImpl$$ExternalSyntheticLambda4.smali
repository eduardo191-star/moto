.class public final synthetic Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/usd/UsdServiceImpl;I[B)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$2:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;->f$2:[B

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->$r8$lambda$bJ9U3PPdVed6CJ5S9sEPANHwzD0(Lcom/android/server/wifi/usd/UsdServiceImpl;I[B)V

    return-void
.end method
