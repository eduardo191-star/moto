.class final Landroid/system/virtualmachine/VirtualMachine$InputEvent;
.super Ljava/lang/Record;
.source "VirtualMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InputEvent"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "type",
        "code",
        "value"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        S,
        S,
        I
    }
.end annotation


# instance fields
.field private final blacklist code:S

.field private final blacklist type:S

.field private final blacklist value:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetcode(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)S
    .registers 1

    iget-short p0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgettype(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)S
    .registers 1

    iget-short p0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetvalue(Landroid/system/virtualmachine/VirtualMachine$InputEvent;)I
    .registers 1

    iget p0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I

    return p0
.end method

.method private constructor blacklist <init>(SSI)V
    .registers 4
    .param p1, "type"    # S
    .param p2, "code"    # S
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "type",
            "code",
            "value"
        }
    .end annotation

    .line 930
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-short p1, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S

    iput-short p2, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S

    iput p3, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I

    return-void
.end method

.method synthetic constructor blacklist <init>(SSILandroid/system/virtualmachine/VirtualMachine$InputEvent-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/system/virtualmachine/VirtualMachine$InputEvent;-><init>(SSI)V

    return-void
.end method


# virtual methods
.method public blacklist code()S
    .registers 2

    .line 930
    iget-short v0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S

    return v0
.end method

.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 930
    invoke-custom {p0, p1}, call_site_0("equals", (Landroid/system/virtualmachine/VirtualMachine$InputEvent;Ljava/lang/Object;)Z, Landroid/system/virtualmachine/VirtualMachine$InputEvent;, "type;code;value", instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public final whitelist test-api hashCode()I
    .registers 2

    .line 930
    invoke-custom {p0}, call_site_1("hashCode", (Landroid/system/virtualmachine/VirtualMachine$InputEvent;)I, Landroid/system/virtualmachine/VirtualMachine$InputEvent;, "type;code;value", instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 930
    invoke-custom {p0}, call_site_2("toString", (Landroid/system/virtualmachine/VirtualMachine$InputEvent;)Ljava/lang/String;, Landroid/system/virtualmachine/VirtualMachine$InputEvent;, "type;code;value", instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->code:S, instance-get@Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist type()S
    .registers 2

    .line 930
    iget-short v0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->type:S

    return v0
.end method

.method public blacklist value()I
    .registers 2

    .line 930
    iget v0, p0, Landroid/system/virtualmachine/VirtualMachine$InputEvent;->value:I

    return v0
.end method
