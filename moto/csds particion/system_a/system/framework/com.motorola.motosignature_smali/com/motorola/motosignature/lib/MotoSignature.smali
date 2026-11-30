.class public Lcom/motorola/motosignature/lib/MotoSignature;
.super Ljava/lang/Object;
.source "MotoSignature.java"


# static fields
.field private static final INSTANCE:Lcom/motorola/motosignature/lib/MotoSignature;

.field private static final TAG:Ljava/lang/String; = "MotoSignature"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 6
    new-instance v0, Lcom/motorola/motosignature/lib/MotoSignature;

    invoke-direct {v0}, Lcom/motorola/motosignature/lib/MotoSignature;-><init>()V

    sput-object v0, Lcom/motorola/motosignature/lib/MotoSignature;->INSTANCE:Lcom/motorola/motosignature/lib/MotoSignature;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method public static final getInstance()Lcom/motorola/motosignature/lib/MotoSignature;
    .registers 1

    .line 18
    sget-object v0, Lcom/motorola/motosignature/lib/MotoSignature;->INSTANCE:Lcom/motorola/motosignature/lib/MotoSignature;

    return-object v0
.end method


# virtual methods
.method public final isMotorolaDevice()Z
    .registers 2

    .line 28
    const/4 v0, 0x1

    return v0
.end method
