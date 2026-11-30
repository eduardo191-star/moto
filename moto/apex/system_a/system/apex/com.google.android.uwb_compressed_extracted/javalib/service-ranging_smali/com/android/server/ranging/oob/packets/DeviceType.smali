.class public abstract Lcom/android/server/ranging/oob/packets/DeviceType;
.super Ljava/lang/Object;
.source "DeviceType.java"


# static fields
.field public static final Hearable:Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;

.field public static final Phone:Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

.field public static final Tablet:Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

.field public static final Tag:Lcom/android/server/ranging/oob/packets/DeviceType$Tag;

.field public static final Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

.field public static final Wearable:Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    .line 31
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Phone;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Phone:Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

    .line 32
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tablet:Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

    .line 33
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Tag;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Tag;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tag:Lcom/android/server/ranging/oob/packets/DeviceType$Tag;

    .line 34
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Wearable:Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;-><init>(Lcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Hearable:Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromShort(S)Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 3

    .line 13
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 14
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    return-object p0

    .line 15
    :cond_e
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 16
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Phone:Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

    return-object p0

    .line 17
    :cond_1c
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_2a

    .line 18
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tablet:Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

    return-object p0

    .line 19
    :cond_2a
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_38

    .line 20
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tag:Lcom/android/server/ranging/oob/packets/DeviceType$Tag;

    return-object p0

    .line 21
    :cond_38
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_46

    .line 22
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Wearable:Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;

    return-object p0

    .line 23
    :cond_46
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_54

    .line 24
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Hearable:Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;

    return-object p0

    .line 26
    :cond_54
    new-instance v0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;-><init>(SLcom/android/server/ranging/oob/packets/DeviceType-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toShort()S
.end method
