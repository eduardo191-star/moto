.class public Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "InterfaceMapValue.java"


# static fields
.field private static final IF_NAME_SIZE:I = 0x10


# instance fields
.field public final interfaceName:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 33
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->interfaceName:[B

    return-void
.end method

.method public constructor <init>([B)V
    .registers 3

    .line 43
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    const/16 v0, 0x10

    .line 44
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->interfaceName:[B

    return-void
.end method

.method private strlen([B)I
    .registers 3

    const/4 p0, 0x0

    .line 49
    :goto_1
    array-length v0, p1

    if-ge p0, v0, :cond_c

    .line 50
    aget-byte v0, p1, p0

    if-nez v0, :cond_9

    return p0

    :cond_9
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 54
    :cond_c
    array-length p0, p1

    return p0
.end method


# virtual methods
.method public getInterfaceNameString()Ljava/lang/String;
    .registers 4

    .line 58
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->interfaceName:[B

    const/4 v2, 0x0

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->strlen([B)I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Ljava/lang/String;-><init>([BII)V

    return-object v0
.end method
