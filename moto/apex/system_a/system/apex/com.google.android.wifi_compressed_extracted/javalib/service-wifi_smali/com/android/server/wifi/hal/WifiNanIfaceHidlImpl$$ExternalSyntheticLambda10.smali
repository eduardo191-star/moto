.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

.field public final synthetic f$1:S

.field public final synthetic f$2:Z

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:[B

.field public final synthetic f$6:Z

.field public final synthetic f$7:Lcom/android/server/wifi/aware/Capabilities;

.field public final synthetic f$8:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$1:S

    iput-boolean p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$2:Z

    iput p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$5:[B

    iput-boolean p7, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$6:Z

    iput-object p8, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$7:Lcom/android/server/wifi/aware/Capabilities;

    iput-object p9, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$8:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$1:S

    iget-boolean v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$2:Z

    iget v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$3:I

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$5:[B

    iget-boolean v6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$6:Z

    iget-object v7, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$7:Lcom/android/server/wifi/aware/Capabilities;

    iget-object v8, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;->f$8:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-static/range {v0 .. v8}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->$r8$lambda$C5smDf3PQF1Qyayr-h_yxE4hk60(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
