.class public final synthetic Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/uwb/UwbManager;

.field public final synthetic f$1:Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;->f$0:Landroid/uwb/UwbManager;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;->f$0:Landroid/uwb/UwbManager;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;

    invoke-static {v0, p0}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->$r8$lambda$1MdQ7asih1WrTq6JegvCGcPB-yY(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    return-void
.end method
