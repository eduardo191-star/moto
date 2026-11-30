.class public final synthetic Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/se/omapi/SEService$OnConnectedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;

    return-void
.end method


# virtual methods
.method public final onConnected()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;

    invoke-static {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->$r8$lambda$ZNdichJsNijOuyy-lQyVC28clKY(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V

    return-void
.end method
