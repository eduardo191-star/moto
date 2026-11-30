.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$2:Z

    iput-boolean p4, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$3:Z

    iput-object p5, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$5:Z

    iput-object p7, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$7:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-object v1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$2:Z

    iget-boolean v3, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$3:Z

    iget-object v4, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$5:Z

    iget-object v6, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;->f$7:Ljava/io/PrintWriter;

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$Z8KMD9_FrRAUHgjoAhD-aPtpl6s(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
