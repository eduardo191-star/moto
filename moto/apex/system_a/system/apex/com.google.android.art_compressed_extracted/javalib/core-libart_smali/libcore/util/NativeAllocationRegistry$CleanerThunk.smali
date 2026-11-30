.class Llibcore/util/NativeAllocationRegistry$CleanerThunk;
.super Ljava/lang/Object;
.source "NativeAllocationRegistry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llibcore/util/NativeAllocationRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CleanerThunk"
.end annotation


# instance fields
.field private greylist-max-o nativePtr:J

.field final synthetic blacklist this$0:Llibcore/util/NativeAllocationRegistry;


# direct methods
.method public constructor blacklist <init>(Llibcore/util/NativeAllocationRegistry;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 531
    iput-object p1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 532
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->nativePtr:J

    .line 533
    return-void
.end method

.method private static blacklist stringifySymbol(J)Ljava/lang/String;
    .registers 6
    .param p0, "addr"    # J

    .line 554
    invoke-static {p0, p1}, Landroid/system/Os;->dladdr(J)Landroid/system/StructDlInfo;

    move-result-object v0

    .line 555
    .local v0, "dlInfo":Landroid/system/StructDlInfo;
    if-eqz v0, :cond_12

    iget-object v1, v0, Landroid/system/StructDlInfo;->dli_fname:Ljava/lang/String;

    if-eqz v1, :cond_12

    iget-object v1, v0, Landroid/system/StructDlInfo;->dli_fname:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_12
    goto :goto_4b

    .line 557
    :cond_13
    iget-object v1, v0, Landroid/system/StructDlInfo;->dli_sname:Ljava/lang/String;

    const-string v2, "+"

    if-nez v1, :cond_32

    .line 558
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Landroid/system/StructDlInfo;->dli_fname:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v0, Landroid/system/StructDlInfo;->dli_fbase:J

    sub-long v2, p0, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 560
    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Landroid/system/StructDlInfo;->dli_sname:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v0, Landroid/system/StructDlInfo;->dli_saddr:J

    sub-long v2, p0, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 556
    :goto_4b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 5

    .line 536
    iget-wide v0, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->nativePtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_27

    .line 537
    iget-object v0, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    invoke-static {v0}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$fgetfreeFunction(Llibcore/util/NativeAllocationRegistry;)J

    move-result-wide v0

    iget-wide v2, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->nativePtr:J

    invoke-static {v0, v1, v2, v3}, Llibcore/util/NativeAllocationRegistry;->applyFreeFunction(JJ)V

    .line 538
    iget-object v0, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    invoke-static {v0}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$fgetsize(Llibcore/util/NativeAllocationRegistry;)J

    move-result-wide v0

    invoke-static {v0, v1}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$smregisterNativeFree(J)V

    .line 539
    invoke-static {}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$sfgetCOUNTER()Ljava/lang/invoke/VarHandle;

    move-result-object v0

    iget-object v1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    const/4 v2, -0x1

    invoke-polymorphic {v0, v1, v2}, Ljava/lang/invoke/VarHandle;->getAndAdd([Ljava/lang/Object;)Ljava/lang/Object;, (Llibcore/util/NativeAllocationRegistry;I)V

    .line 541
    :cond_27
    return-void
.end method

.method public greylist-max-o setNativePtr(J)V
    .registers 3
    .param p1, "nativePtr"    # J

    .line 544
    iput-wide p1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->nativePtr:J

    .line 545
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "(freeFunction = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    invoke-static {v1}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$fgetfreeFunction(Llibcore/util/NativeAllocationRegistry;)J

    move-result-wide v1

    invoke-static {v1, v2}, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->stringifySymbol(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", nativePtr = 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->nativePtr:J

    .line 550
    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Llibcore/util/NativeAllocationRegistry$CleanerThunk;->this$0:Llibcore/util/NativeAllocationRegistry;

    invoke-static {v1}, Llibcore/util/NativeAllocationRegistry;->-$$Nest$fgetsize(Llibcore/util/NativeAllocationRegistry;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 549
    return-object v0
.end method
