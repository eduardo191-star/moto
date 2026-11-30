.class public final synthetic Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    iput p2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->$r8$lambda$DL2oeBn3T6TBa5nOlqi7XaWIOkA(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
