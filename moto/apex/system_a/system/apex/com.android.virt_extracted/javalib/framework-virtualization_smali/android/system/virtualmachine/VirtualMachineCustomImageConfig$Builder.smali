.class public final Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
.super Ljava/lang/Object;
.source "VirtualMachineCustomImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist bootloaderPath:Ljava/lang/String;

.field private blacklist disks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

.field private blacklist gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

.field private blacklist initrdPath:Ljava/lang/String;

.field private blacklist kernelPath:Ljava/lang/String;

.field private blacklist keyboard:Z

.field private blacklist mouse:Z

.field private blacklist name:Ljava/lang/String;

.field private blacklist params:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist touch:Z


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->params:Ljava/util/List;

    .line 235
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->disks:Ljava/util/List;

    .line 243
    return-void
.end method


# virtual methods
.method public blacklist addDisk(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 3
    .param p1, "disk"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    .line 271
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->disks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    return-object p0
.end method

.method public blacklist addParam(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 3
    .param p1, "param"    # Ljava/lang/String;

    .line 277
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->params:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 278
    return-object p0
.end method

.method public blacklist build()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
    .registers 15

    .line 313
    new-instance v12, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->name:Ljava/lang/String;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->kernelPath:Ljava/lang/String;

    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->initrdPath:Ljava/lang/String;

    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->bootloaderPath:Ljava/lang/String;

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->params:Ljava/util/List;

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/String;

    .line 318
    invoke-interface {v0, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [Ljava/lang/String;

    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->disks:Ljava/util/List;

    new-array v5, v5, [Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    .line 319
    invoke-interface {v0, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    iget-object v8, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    iget-boolean v9, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->touch:Z

    iget-boolean v10, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->keyboard:Z

    iget-boolean v11, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->mouse:Z

    iget-object v13, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    move-object v0, v12

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move-object v11, v13

    invoke-direct/range {v0 .. v11}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;ZZZLandroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)V

    .line 313
    return-object v12
.end method

.method public blacklist setBootloaderPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "bootloaderPath"    # Ljava/lang/String;

    .line 259
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->bootloaderPath:Ljava/lang/String;

    .line 260
    return-object p0
.end method

.method public blacklist setDisplayConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "displayConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 283
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 284
    return-object p0
.end method

.method public blacklist setGpuConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "gpuConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 289
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 290
    return-object p0
.end method

.method public blacklist setInitrdPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "initrdPath"    # Ljava/lang/String;

    .line 265
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->initrdPath:Ljava/lang/String;

    .line 266
    return-object p0
.end method

.method public blacklist setKernelPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "kernelPath"    # Ljava/lang/String;

    .line 253
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->kernelPath:Ljava/lang/String;

    .line 254
    return-object p0
.end method

.method public blacklist setName(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "name"    # Ljava/lang/String;

    .line 247
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->name:Ljava/lang/String;

    .line 248
    return-object p0
.end method

.method public blacklist useKeyboard(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "keyboard"    # Z

    .line 301
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->keyboard:Z

    .line 302
    return-object p0
.end method

.method public blacklist useMouse(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "mouse"    # Z

    .line 307
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->mouse:Z

    .line 308
    return-object p0
.end method

.method public blacklist useTouch(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    .registers 2
    .param p1, "touch"    # Z

    .line 295
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->touch:Z

    .line 296
    return-object p0
.end method
