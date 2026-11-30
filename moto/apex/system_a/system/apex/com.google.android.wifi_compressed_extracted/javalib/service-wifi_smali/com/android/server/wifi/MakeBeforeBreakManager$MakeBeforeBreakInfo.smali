.class Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;
.super Ljava/lang/Object;
.source "MakeBeforeBreakManager.java"


# instance fields
.field public final newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

.field public final oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 108
    iput-object p2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MakeBeforeBreakInfo{oldPrimary="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", newPrimary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
