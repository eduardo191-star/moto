.class public final synthetic Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiScoreReport;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiScoreReport;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiScoreReport;

    iput p2, p0, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiScoreReport;

    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;->f$1:I

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/WifiScoreReport;->$r8$lambda$6AwYR7rNGtZIfmUbMoOtxap41h4(Lcom/android/server/wifi/WifiScoreReport;ILjava/lang/String;)V

    return-void
.end method
