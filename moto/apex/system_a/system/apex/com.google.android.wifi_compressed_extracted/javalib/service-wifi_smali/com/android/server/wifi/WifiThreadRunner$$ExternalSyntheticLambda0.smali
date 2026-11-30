.class public final synthetic Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

.field public final synthetic f$1:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Ljava/util/function/Supplier;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iput-object p2, p0, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->$r8$lambda$qq_vEkoYJBK-bfv3yHQ6PhtIMAs(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Ljava/util/function/Supplier;)V

    return-void
.end method
