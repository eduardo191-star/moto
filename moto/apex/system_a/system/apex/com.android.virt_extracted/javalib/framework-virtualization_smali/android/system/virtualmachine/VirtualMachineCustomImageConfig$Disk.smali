.class public final Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;
.super Ljava/lang/Object;
.source "VirtualMachineCustomImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachineCustomImageConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Disk"
.end annotation


# instance fields
.field private final blacklist imagePath:Ljava/lang/String;

.field private final blacklist writable:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetimagePath(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->imagePath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetwritable(Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->writable:Z

    return p0
.end method

.method private constructor blacklist <init>(ZLjava/lang/String;)V
    .registers 3
    .param p1, "writable"    # Z
    .param p2, "imagePath"    # Ljava/lang/String;

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    iput-boolean p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->writable:Z

    .line 204
    iput-object p2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->imagePath:Ljava/lang/String;

    .line 205
    return-void
.end method

.method public static blacklist RODisk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;
    .registers 3
    .param p0, "imagePath"    # Ljava/lang/String;

    .line 214
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;-><init>(ZLjava/lang/String;)V

    return-object v0
.end method

.method public static blacklist RWDisk(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;
    .registers 3
    .param p0, "imagePath"    # Ljava/lang/String;

    .line 209
    new-instance v0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;-><init>(ZLjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public blacklist getImagePath()Ljava/lang/String;
    .registers 2

    .line 224
    iget-object v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->imagePath:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isWritable()Z
    .registers 2

    .line 219
    iget-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$Disk;->writable:Z

    return v0
.end method
