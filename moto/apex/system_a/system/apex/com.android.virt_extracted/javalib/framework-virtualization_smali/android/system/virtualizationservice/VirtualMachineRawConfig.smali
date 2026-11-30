.class public Landroid/system/virtualizationservice/VirtualMachineRawConfig;
.super Ljava/lang/Object;
.source "VirtualMachineRawConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/system/virtualizationservice/VirtualMachineRawConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist boostUclamp:Z

.field public blacklist bootloader:Landroid/os/ParcelFileDescriptor;

.field public blacklist consoleInputDevice:Ljava/lang/String;

.field public blacklist cpuTopology:B

.field public blacklist devices:[Ljava/lang/String;

.field public blacklist disks:[Landroid/system/virtualizationservice/DiskImage;

.field public blacklist displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

.field public blacklist gdbPort:I

.field public blacklist gpuConfig:Landroid/system/virtualizationservice/GpuConfig;

.field public blacklist hugePages:Z

.field public blacklist initrd:Landroid/os/ParcelFileDescriptor;

.field public blacklist inputDevices:[Landroid/system/virtualizationservice/InputDevice;

.field public blacklist instanceId:[B

.field public blacklist kernel:Landroid/os/ParcelFileDescriptor;

.field public blacklist memoryMib:I

.field public blacklist name:Ljava/lang/String;

.field public blacklist networkSupported:Z

.field public blacklist params:Ljava/lang/String;

.field public blacklist platformVersion:Ljava/lang/String;

.field public blacklist protectedVm:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig$1;

    invoke-direct {v0}, Landroid/system/virtualizationservice/VirtualMachineRawConfig$1;-><init>()V

    sput-object v0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->protectedVm:Z

    .line 32
    iput v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->memoryMib:I

    .line 34
    iput-byte v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->cpuTopology:B

    .line 44
    iput v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gdbPort:I

    .line 51
    iput-boolean v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->hugePages:Z

    .line 58
    iput-boolean v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->networkSupported:Z

    .line 62
    iput-boolean v0, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->boostUclamp:Z

    return-void
.end method

.method private blacklist describeContents(Ljava/lang/Object;)I
    .registers 8
    .param p1, "_v"    # Ljava/lang/Object;

    .line 171
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 172
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_1a

    .line 173
    const/4 v1, 0x0

    .line 174
    .local v1, "_mask":I
    move-object v2, p1

    check-cast v2, [Ljava/lang/Object;

    array-length v3, v2

    :goto_d
    if-ge v0, v3, :cond_19

    aget-object v4, v2, v0

    .line 175
    .local v4, "o":Ljava/lang/Object;
    invoke-direct {p0, v4}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v5

    or-int/2addr v1, v5

    .line 174
    .end local v4    # "o":Ljava/lang/Object;
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 177
    :cond_19
    return v1

    .line 179
    .end local v1    # "_mask":I
    :cond_1a
    instance-of v1, p1, Landroid/os/Parcelable;

    if-eqz v1, :cond_26

    .line 180
    move-object v0, p1

    check-cast v0, Landroid/os/Parcelable;

    invoke-interface {v0}, Landroid/os/Parcelable;->describeContents()I

    move-result v0

    return v0

    .line 182
    :cond_26
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 3

    .line 160
    const/4 v0, 0x0

    .line 161
    .local v0, "_mask":I
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->kernel:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 162
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->initrd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 163
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 164
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 165
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 166
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->inputDevices:[Landroid/system/virtualizationservice/InputDevice;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 167
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gpuConfig:Landroid/system/virtualizationservice/GpuConfig;

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 168
    return v0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 8
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 108
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 110
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_278

    .line 111
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 111
    return-void

    .line 153
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 112
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->name:Ljava/lang/String;

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 113
    return-void

    .line 153
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 114
    :cond_42
    :try_start_42
    const-class v2, [B

    const/16 v5, 0x40

    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {p1, v2, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->instanceId:[B

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_56
    .catchall {:try_start_42 .. :try_end_56} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_68

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_62

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 115
    return-void

    .line 153
    :cond_62
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 116
    :cond_68
    :try_start_68
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->kernel:Landroid/os/ParcelFileDescriptor;

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_76
    .catchall {:try_start_68 .. :try_end_76} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_88

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_82

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 117
    return-void

    .line 153
    :cond_82
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 118
    :cond_88
    :try_start_88
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->initrd:Landroid/os/ParcelFileDescriptor;

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_96
    .catchall {:try_start_88 .. :try_end_96} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a8

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_a2

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 119
    return-void

    .line 153
    :cond_a2
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 120
    :cond_a8
    :try_start_a8
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->params:Ljava/lang/String;

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b2
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_c4

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_be

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 121
    return-void

    .line 153
    :cond_be
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 122
    :cond_c4
    :try_start_c4
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d2
    .catchall {:try_start_c4 .. :try_end_d2} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e4

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_de

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 123
    return-void

    .line 153
    :cond_de
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 124
    :cond_e4
    :try_start_e4
    sget-object v2, Landroid/system/virtualizationservice/DiskImage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/system/virtualizationservice/DiskImage;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f2
    .catchall {:try_start_e4 .. :try_end_f2} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_104

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_fe

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    return-void

    .line 153
    :cond_fe
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 126
    :cond_104
    :try_start_104
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->protectedVm:Z

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_10e
    .catchall {:try_start_104 .. :try_end_10e} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_120

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11a

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 127
    return-void

    .line 153
    :cond_11a
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 128
    :cond_120
    :try_start_120
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->memoryMib:I

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12a
    .catchall {:try_start_120 .. :try_end_12a} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13c

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_136

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 129
    return-void

    .line 153
    :cond_136
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 130
    :cond_13c
    :try_start_13c
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->cpuTopology:B

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_146
    .catchall {:try_start_13c .. :try_end_146} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_158

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_152

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 131
    return-void

    .line 153
    :cond_152
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 132
    :cond_158
    :try_start_158
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->platformVersion:Ljava/lang/String;

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_162
    .catchall {:try_start_158 .. :try_end_162} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_174

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_16e

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 133
    return-void

    .line 153
    :cond_16e
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 134
    :cond_174
    :try_start_174
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gdbPort:I

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_17e
    .catchall {:try_start_174 .. :try_end_17e} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_190

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_18a

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 135
    return-void

    .line 153
    :cond_18a
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 136
    :cond_190
    :try_start_190
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->hugePages:Z

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_19a
    .catchall {:try_start_190 .. :try_end_19a} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1ac

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1a6

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 137
    return-void

    .line 153
    :cond_1a6
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 138
    :cond_1ac
    :try_start_1ac
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->devices:[Ljava/lang/String;

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1b6
    .catchall {:try_start_1ac .. :try_end_1b6} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1c8

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1c2

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 139
    return-void

    .line 153
    :cond_1c2
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 140
    :cond_1c8
    :try_start_1c8
    sget-object v2, Landroid/system/virtualizationservice/DisplayConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualizationservice/DisplayConfig;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1d6
    .catchall {:try_start_1c8 .. :try_end_1d6} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1e8

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1e2

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 141
    return-void

    .line 153
    :cond_1e2
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 142
    :cond_1e8
    :try_start_1e8
    sget-object v2, Landroid/system/virtualizationservice/InputDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/system/virtualizationservice/InputDevice;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->inputDevices:[Landroid/system/virtualizationservice/InputDevice;

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1f6
    .catchall {:try_start_1e8 .. :try_end_1f6} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_208

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_202

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 143
    return-void

    .line 153
    :cond_202
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 144
    :cond_208
    :try_start_208
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->networkSupported:Z

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_212
    .catchall {:try_start_208 .. :try_end_212} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_224

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_21e

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 145
    return-void

    .line 153
    :cond_21e
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 146
    :cond_224
    :try_start_224
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->consoleInputDevice:Ljava/lang/String;

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_22e
    .catchall {:try_start_224 .. :try_end_22e} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_240

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_23a

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 147
    return-void

    .line 153
    :cond_23a
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 148
    :cond_240
    :try_start_240
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->boostUclamp:Z

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_24a
    .catchall {:try_start_240 .. :try_end_24a} :catchall_276

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_25c

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_256

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 149
    return-void

    .line 153
    :cond_256
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 150
    :cond_25c
    :try_start_25c
    sget-object v2, Landroid/system/virtualizationservice/GpuConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/system/virtualizationservice/GpuConfig;

    iput-object v2, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gpuConfig:Landroid/system/virtualizationservice/GpuConfig;
    :try_end_266
    .catchall {:try_start_25c .. :try_end_266} :catchall_276

    .line 152
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_270

    .line 155
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 156
    nop

    .line 157
    return-void

    .line 153
    :cond_270
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 152
    :catchall_276
    move-exception v2

    goto :goto_280

    .line 110
    :cond_278
    :try_start_278
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Landroid/system/virtualizationservice/VirtualMachineRawConfig;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_280
    .catchall {:try_start_278 .. :try_end_280} :catchall_276

    .line 152
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Landroid/system/virtualizationservice/VirtualMachineRawConfig;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_280
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_289

    .line 153
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 155
    :cond_289
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 156
    throw v2
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 79
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->name:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 81
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->instanceId:[B

    const/16 v2, 0x40

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 82
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->kernel:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 83
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->initrd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 84
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->params:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->bootloader:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 86
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->disks:[Landroid/system/virtualizationservice/DiskImage;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 87
    iget-boolean v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->protectedVm:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 88
    iget v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->memoryMib:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    iget-byte v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->cpuTopology:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 90
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->platformVersion:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 91
    iget v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gdbPort:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    iget-boolean v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->hugePages:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 93
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->devices:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 94
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->displayConfig:Landroid/system/virtualizationservice/DisplayConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 95
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->inputDevices:[Landroid/system/virtualizationservice/InputDevice;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 96
    iget-boolean v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->networkSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 97
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->consoleInputDevice:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 98
    iget-boolean v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->boostUclamp:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 99
    iget-object v1, p0, Landroid/system/virtualizationservice/VirtualMachineRawConfig;->gpuConfig:Landroid/system/virtualizationservice/GpuConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 101
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 102
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 104
    return-void
.end method
