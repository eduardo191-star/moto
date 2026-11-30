.class Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StateInfo"
.end annotation


# instance fields
.field active:Z

.field final parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

.field final state:Landroid/net/connectivity/com/android/internal/util/State;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;)V
    .registers 4

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 739
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->active:Z

    .line 742
    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    .line 743
    iput-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",active="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->active:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",parent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 752
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-nez p0, :cond_26

    const-string p0, "null"

    goto :goto_2c

    :cond_26
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_2c
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
