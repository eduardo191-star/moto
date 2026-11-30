.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda7;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda7;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda7;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda7;->f$1:I

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$H7XRrYP8B7EaNFlmIZNkuJyVais(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
