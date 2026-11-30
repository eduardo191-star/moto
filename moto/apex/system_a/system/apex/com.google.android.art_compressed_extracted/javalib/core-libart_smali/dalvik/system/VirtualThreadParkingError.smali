.class public Ldalvik/system/VirtualThreadParkingError;
.super Ljava/lang/VirtualMachineError;
.source "VirtualThreadParkingError.java"


# static fields
.field public static final blacklist INSTANCE:Ldalvik/system/VirtualThreadParkingError;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ldalvik/system/VirtualThreadParkingError;

    invoke-direct {v0}, Ldalvik/system/VirtualThreadParkingError;-><init>()V

    sput-object v0, Ldalvik/system/VirtualThreadParkingError;->INSTANCE:Ldalvik/system/VirtualThreadParkingError;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/VirtualMachineError;-><init>()V

    .line 29
    return-void
.end method
