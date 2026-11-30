.class public final synthetic Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method public synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->$r8$lambda$j_ZZDG6cYXKXha58dLxLYTH3Y5A(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
