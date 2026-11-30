.class public final synthetic Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/ActiveModeWarden;

    return-void
.end method


# virtual methods
.method public final onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->$r8$lambda$vJbRYDt75TBp2A7qSvshC9n8oaw(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method
