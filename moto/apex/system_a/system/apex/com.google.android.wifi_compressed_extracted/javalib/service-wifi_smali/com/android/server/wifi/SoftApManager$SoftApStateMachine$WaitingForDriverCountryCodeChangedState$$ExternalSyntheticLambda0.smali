.class public final synthetic Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiCountryCode$ChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;

    return-void
.end method


# virtual methods
.method public final onDriverCountryCodeChanged(Ljava/lang/String;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->$r8$lambda$1Qs4NYLSg0POqGifPFkl6AbE8eQ(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;Ljava/lang/String;)V

    return-void
.end method
