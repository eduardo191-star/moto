.class public final synthetic Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbServiceCore;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbServiceCore;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/UwbServiceCore;

    return-void
.end method


# virtual methods
.method public final onInitialized()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->$r8$lambda$DEc54gE5UwXFR83IWsWRphUKwtk(Lcom/android/server/uwb/UwbServiceCore;)V

    return-void
.end method
