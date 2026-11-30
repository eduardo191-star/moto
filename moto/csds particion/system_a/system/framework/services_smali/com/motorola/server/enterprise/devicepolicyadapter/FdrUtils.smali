.class public Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;
.super Ljava/lang/Object;
.source "FdrUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mVintfFdrService:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lmotorola/hardware/fdrcontrol/IFdrControl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;
    .registers 2

    .line 22
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->TAG:Ljava/lang/String;

    const-string v1, "getFdrAidlService ..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->mVintfFdrService:Ljava/util/function/Supplier;

    if-nez v0, :cond_13

    .line 24
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;-><init>(Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache-IA;)V

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->mVintfFdrService:Ljava/util/function/Supplier;

    .line 26
    :cond_13
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->mVintfFdrService:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmotorola/hardware/fdrcontrol/IFdrControl;

    return-object v0
.end method
