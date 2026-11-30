.class Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;
.super Ljava/lang/Object;
.source "PeriodicAdvertisingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/bluetooth/le/PeriodicAdvertisingManager$1;->onBigInfoAdvertisingReport(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$1:Landroid/bluetooth/le/PeriodicAdvertisingManager$1;

.field final synthetic blacklist val$encrypted:Z

.field final synthetic blacklist val$syncHandle:I


# direct methods
.method constructor blacklist <init>(Landroid/bluetooth/le/PeriodicAdvertisingManager$1;IZ)V
    .registers 4
    .param p1, "this$1"    # Landroid/bluetooth/le/PeriodicAdvertisingManager$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->this$1:Landroid/bluetooth/le/PeriodicAdvertisingManager$1;

    iput p2, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->val$syncHandle:I

    iput-boolean p3, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->val$encrypted:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 324
    iget-object v0, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->this$1:Landroid/bluetooth/le/PeriodicAdvertisingManager$1;

    iget-object v0, v0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1;->val$callback:Landroid/bluetooth/le/PeriodicAdvertisingCallback;

    iget v1, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->val$syncHandle:I

    iget-boolean v2, p0, Landroid/bluetooth/le/PeriodicAdvertisingManager$1$5;->val$encrypted:Z

    invoke-virtual {v0, v1, v2}, Landroid/bluetooth/le/PeriodicAdvertisingCallback;->onBigInfoAdvertisingReport(IZ)V

    .line 325
    return-void
.end method
