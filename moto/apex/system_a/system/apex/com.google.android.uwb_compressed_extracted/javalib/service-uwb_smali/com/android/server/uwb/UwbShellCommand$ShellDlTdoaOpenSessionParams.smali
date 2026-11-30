.class Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;
.super Ljava/lang/Object;
.source "UwbShellCommand.java"


# instance fields
.field private openSessionParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

.field private shouldBlockCall:Z

.field private updateRangingParams:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;


# direct methods
.method static bridge synthetic -$$Nest$fgetopenSessionParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->openSessionParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshouldBlockCall(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->shouldBlockCall:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetupdateRangingParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->updateRangingParams:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputopenSessionParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->openSessionParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputshouldBlockCall(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->shouldBlockCall:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputupdateRangingParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->updateRangingParams:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 865
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/UwbShellCommand-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;-><init>()V

    return-void
.end method
