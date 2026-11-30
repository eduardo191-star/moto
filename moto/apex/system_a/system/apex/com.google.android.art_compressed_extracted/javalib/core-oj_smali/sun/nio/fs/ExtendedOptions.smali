.class public final Lsun/nio/fs/ExtendedOptions;
.super Ljava/lang/Object;
.source "ExtendedOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/fs/ExtendedOptions$InternalOption;,
        Lsun/nio/fs/ExtendedOptions$Wrapper;
    }
.end annotation


# static fields
.field public static final blacklist DIRECT:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist FILE_TREE:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist INTERRUPTIBLE:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist NOSHARE_DELETE:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist NOSHARE_READ:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist NOSHARE_WRITE:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist SENSITIVITY_HIGH:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist SENSITIVITY_LOW:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist SENSITIVITY_MEDIUM:Lsun/nio/fs/ExtendedOptions$InternalOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist internalToExternal:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lsun/nio/fs/ExtendedOptions$InternalOption<",
            "*>;",
            "Lsun/nio/fs/ExtendedOptions$Wrapper<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetinternalToExternal()Ljava/util/Map;
    .registers 1

    .line 0
    sget-object v0, Lsun/nio/fs/ExtendedOptions;->internalToExternal:Ljava/util/Map;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->internalToExternal:Ljava/util/Map;

    .line 132
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->INTERRUPTIBLE:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 134
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->NOSHARE_READ:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 135
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->NOSHARE_WRITE:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 136
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->NOSHARE_DELETE:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 138
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->FILE_TREE:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 140
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->DIRECT:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 142
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_HIGH:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 143
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_MEDIUM:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 144
    new-instance v0, Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-direct {v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;-><init>()V

    sput-object v0, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_LOW:Lsun/nio/fs/ExtendedOptions$InternalOption;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
