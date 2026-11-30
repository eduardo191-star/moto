.class abstract Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;
.super Landroid/telephony/TelephonyManager$CellInfoCallback;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "FacadeCellInfoCallback"
.end annotation


# instance fields
.field public cellInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method private constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 903
    iput-object p1, p0, Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Landroid/telephony/TelephonyManager$CellInfoCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sar/SarControl;Lcom/android/server/sar/SarControl$FacadeCellInfoCallback-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;-><init>(Lcom/android/server/sar/SarControl;)V

    return-void
.end method
