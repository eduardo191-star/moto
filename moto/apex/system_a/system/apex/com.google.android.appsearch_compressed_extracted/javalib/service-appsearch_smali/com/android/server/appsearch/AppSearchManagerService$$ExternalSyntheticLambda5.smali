.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_1e

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lcom/android/server/SystemService$TargetUser;

    .line 13
    .line 14
    invoke-static {v0, v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService;->$r8$lambda$hEanuvrxCFVa0bWFETb2los16M0(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/SystemService$TargetUser;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_11
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 19
    .line 20
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 21
    .line 22
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p0, Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {v0, v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService;->$r8$lambda$XRF3tWPK8Q3z2dkNo6Y2ecUSqfA(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    nop

    .line 31
    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
