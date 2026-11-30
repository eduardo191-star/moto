.class public final synthetic Lcom/android/server/uwb/secure/csml/ControleeInfo$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/params/TlvBuffer$Builder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/params/TlvBuffer$Builder;

    check-cast p1, Lcom/android/server/uwb/secure/csml/UwbCapability;

    invoke-static {p0, p1}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->$r8$lambda$RupXRCNyvmrWyRA9gb7gm3WF7ag(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/server/uwb/secure/csml/UwbCapability;)V

    return-void
.end method
