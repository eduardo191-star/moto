.class public final synthetic Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;->f$0:Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;

    iput p2, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;->f$0:Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;

    iget v1, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->$r8$lambda$IZPX_NzRjka4fKomh7XMFpsptJs(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V

    return-void
.end method
