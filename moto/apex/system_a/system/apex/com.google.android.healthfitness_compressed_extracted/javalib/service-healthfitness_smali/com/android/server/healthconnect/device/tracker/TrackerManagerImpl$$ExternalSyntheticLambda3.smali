.class public final synthetic Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Landroid/content/pm/PackageManager;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;->f$0:Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    check-cast p1, Landroid/content/pm/PackageManager$OnPermissionsChangedListener;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->removeOnPermissionsChangeListener(Landroid/content/pm/PackageManager$OnPermissionsChangedListener;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
