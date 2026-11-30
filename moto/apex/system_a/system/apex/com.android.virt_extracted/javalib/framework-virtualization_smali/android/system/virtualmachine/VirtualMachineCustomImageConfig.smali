.class public Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
.super Ljava/lang/Object;
.source "VirtualMachineCustomImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;,
        Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;,
        Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;,
        Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    }
.end annotation


# static fields
.field private static final blacklist KEY_BOOTLOADER:Ljava/lang/String; = "bootloader"

.field private static final blacklist KEY_DISK_IMAGES:Ljava/lang/String; = "disk_images"

.field private static final blacklist KEY_DISK_WRITABLES:Ljava/lang/String; = "disk_writables"

.field private static final blacklist KEY_DISPLAY_CONFIG:Ljava/lang/String; = "display_config"

.field private static final blacklist KEY_GPU:Ljava/lang/String; = "gpu"

.field private static final blacklist KEY_INITRD:Ljava/lang/String; = "initrd"

.field private static final blacklist KEY_KERNEL:Ljava/lang/String; = "kernel"

.field private static final blacklist KEY_KEYBOARD:Ljava/lang/String; = "keyboard"

.field private static final blacklist KEY_MOUSE:Ljava/lang/String; = "mouse"

.field private static final blacklist KEY_NAME:Ljava/lang/String; = "name"

.field private static final blacklist KEY_PARAMS:Ljava/lang/String; = "params"

.field private static final blacklist KEY_TOUCH:Ljava/lang/String; = "touch"


# instance fields
.field private final blacklist bootloaderPath:Ljava/lang/String;

.field private final blacklist disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

.field private final blacklist displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

.field private final blacklist gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

.field private final blacklist initrdPath:Ljava/lang/String;

.field private final blacklist kernelPath:Ljava/lang/String;

.field private final blacklist keyboard:Z

.field private final blacklist mouse:Z

.field private final blacklist name:Ljava/lang/String;

.field private final blacklist params:[Ljava/lang/String;

.field private final blacklist touch:Z


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;ZZZLandroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)V
    .registers 12
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "kernelPath"    # Ljava/lang/String;
    .param p3, "initrdPath"    # Ljava/lang/String;
    .param p4, "bootloaderPath"    # Ljava/lang/String;
    .param p5, "params"    # [Ljava/lang/String;
    .param p6, "disks"    # [Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;
    .param p7, "displayConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;
    .param p8, "touch"    # Z
    .param p9, "keyboard"    # Z
    .param p10, "mouse"    # Z
    .param p11, "gpuConfig"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->name:Ljava/lang/String;

    .line 109
    iput-object p2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->kernelPath:Ljava/lang/String;

    .line 110
    iput-object p3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->initrdPath:Ljava/lang/String;

    .line 111
    iput-object p4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->bootloaderPath:Ljava/lang/String;

    .line 112
    iput-object p5, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->params:[Ljava/lang/String;

    .line 113
    iput-object p6, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    .line 114
    iput-object p7, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 115
    iput-boolean p8, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->touch:Z

    .line 116
    iput-boolean p9, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->keyboard:Z

    .line 117
    iput-boolean p10, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->mouse:Z

    .line 118
    iput-object p11, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 119
    return-void
.end method

.method static blacklist from(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
    .registers 7
    .param p0, "customImageConfigBundle"    # Landroid/os/PersistableBundle;

    .line 122
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    invoke-direct {v0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;-><init>()V

    .line 123
    .local v0, "builder":Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;
    const-string v1, "name"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setName(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 124
    const-string v1, "kernel"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setKernelPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 125
    const-string v1, "initrd"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setInitrdPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 126
    const-string v1, "bootloader"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setBootloaderPath(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 127
    const-string v1, "params"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 128
    .local v1, "params":[Ljava/lang/String;
    if-eqz v1, :cond_3d

    .line 129
    array-length v2, v1

    const/4 v3, 0x0

    :goto_33
    if-ge v3, v2, :cond_3d

    aget-object v4, v1, v3

    .line 130
    .local v4, "param":Ljava/lang/String;
    invoke-virtual {v0, v4}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->addParam(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 129
    .end local v4    # "param":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 133
    :cond_3d
    const-string v2, "disk_writables"

    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBooleanArray(Ljava/lang/String;)[Z

    move-result-object v2

    .line 134
    .local v2, "writables":[Z
    const-string v3, "disk_images"

    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 135
    .local v3, "diskImages":[Ljava/lang/String;
    if-eqz v2, :cond_6d

    if-eqz v3, :cond_6d

    .line 136
    array-length v4, v2

    array-length v5, v3

    if-ne v4, v5, :cond_6d

    .line 137
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_52
    array-length v5, v2

    if-ge v4, v5, :cond_6d

    .line 138
    nop

    .line 139
    aget-boolean v5, v2, v4

    if-eqz v5, :cond_61

    aget-object v5, v3, v4

    invoke-static {v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->RWDisk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    move-result-object v5

    goto :goto_67

    :cond_61
    aget-object v5, v3, v4

    invoke-static {v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->RODisk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    move-result-object v5

    .line 138
    :goto_67
    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->addDisk(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 137
    add-int/lit8 v4, v4, 0x1

    goto :goto_52

    .line 143
    .end local v4    # "i":I
    :cond_6d
    nop

    .line 144
    const-string v4, "display_config"

    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v4

    .line 145
    .local v4, "displayConfigPb":Landroid/os/PersistableBundle;
    invoke-static {v4}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;->-$$Nest$smfrom(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setDisplayConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 146
    const-string v5, "touch"

    invoke-virtual {p0, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->useTouch(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 147
    const-string v5, "keyboard"

    invoke-virtual {p0, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->useKeyboard(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 148
    const-string v5, "mouse"

    invoke-virtual {p0, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->useMouse(Z)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 149
    const-string v5, "gpu"

    invoke-virtual {p0, v5}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v5

    invoke-static {v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;->-$$Nest$smfrom(Landroid/os/PersistableBundle;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->setGpuConfig(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;

    .line 150
    invoke-virtual {v0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Builder;->build()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;

    move-result-object v5

    return-object v5
.end method

.method static synthetic blacklist lambda$toPersistableBundle$0(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;)Landroid/os/PersistableBundle;
    .registers 2
    .param p0, "dc"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 176
    invoke-static {p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;->-$$Nest$mtoPersistableBundle(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$toPersistableBundle$1(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)Landroid/os/PersistableBundle;
    .registers 2
    .param p0, "gc"    # Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 183
    invoke-static {p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;->-$$Nest$mtoPersistableBundle(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist getBootloaderPath()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->bootloaderPath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getDisks()[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;
    .registers 2

    .line 55
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    return-object v0
.end method

.method public blacklist getDisplayConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;
    .registers 2

    .line 189
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    return-object v0
.end method

.method public blacklist getGpuConfig()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;
    .registers 2

    .line 194
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    return-object v0
.end method

.method public blacklist getInitrdPath()Ljava/lang/String;
    .registers 2

    .line 65
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->initrdPath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getKernelPath()Ljava/lang/String;
    .registers 2

    .line 70
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->kernelPath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->name:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getParams()[Ljava/lang/String;
    .registers 2

    .line 80
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->params:[Ljava/lang/String;

    return-object v0
.end method

.method blacklist toPersistableBundle()Landroid/os/PersistableBundle;
    .registers 6

    .line 156
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 157
    .local v0, "pb":Landroid/os/PersistableBundle;
    const-string v1, "name"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    const-string v1, "kernel"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->kernelPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    const-string v1, "bootloader"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->bootloaderPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v1, "initrd"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->initrdPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string v1, "params"

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->params:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 163
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    if-eqz v1, :cond_5d

    .line 164
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    array-length v1, v1

    new-array v1, v1, [Z

    .line 165
    .local v1, "writables":[Z
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/String;

    .line 166
    .local v2, "images":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_37
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    array-length v4, v4

    if-ge v3, v4, :cond_53

    .line 167
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    aget-object v4, v4, v3

    invoke-static {v4}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->-$$Nest$fgetwritable(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Z

    move-result v4

    aput-boolean v4, v1, v3

    .line 168
    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->disks:[Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    aget-object v4, v4, v3

    invoke-static {v4}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->-$$Nest$fgetimagePath(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 166
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 170
    .end local v3    # "i":I
    :cond_53
    const-string v3, "disk_writables"

    invoke-virtual {v0, v3, v1}, Landroid/os/PersistableBundle;->putBooleanArray(Ljava/lang/String;[Z)V

    .line 171
    const-string v3, "disk_images"

    invoke-virtual {v0, v3, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 173
    .end local v1    # "writables":[Z
    .end local v2    # "images":[Ljava/lang/String;
    :cond_5d
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->displayConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$DisplayConfig;

    .line 175
    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 176
    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    .line 177
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    .line 173
    const-string v3, "display_config"

    invoke-virtual {v0, v3, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 178
    const-string v1, "touch"

    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->touch:Z

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 179
    const-string v1, "keyboard"

    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->keyboard:Z

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 180
    const-string v1, "mouse"

    iget-boolean v3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->mouse:Z

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 181
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->gpuConfig:Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    .line 183
    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v3, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    .line 181
    const-string v2, "gpu"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 184
    return-object v0
.end method

.method public blacklist useKeyboard()Z
    .registers 2

    .line 88
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->keyboard:Z

    return v0
.end method

.method public blacklist useMouse()Z
    .registers 2

    .line 92
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->mouse:Z

    return v0
.end method

.method public blacklist useTouch()Z
    .registers 2

    .line 84
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;->touch:Z

    return v0
.end method
