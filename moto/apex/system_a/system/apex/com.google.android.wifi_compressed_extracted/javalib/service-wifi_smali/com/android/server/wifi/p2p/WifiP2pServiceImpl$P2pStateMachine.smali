.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "WifiP2pServiceImpl.java"


# instance fields
.field private final mCoexUnsafeChannels:Ljava/util/List;

.field private final mDefaultState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$DefaultState;

.field private final mFrequencyConflictState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;

.field private mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

.field private final mGroupCreatedState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;

.field private final mGroupCreatingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;

.field private final mGroupNegotiationState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;

.field private final mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

.field private final mInactiveState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;

.field private mInterfaceName:Ljava/lang/String;

.field private mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

.field private mIsWifiEnabled:Z

.field private mLegacyInvitationDialog:Landroid/app/AlertDialog;

.field private final mOngoingGroupRemovalState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;

.field private final mP2pDisabledContainerState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledContainerState;

.field private final mP2pDisabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;

.field private final mP2pDisablingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;

.field private final mP2pEnabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pEnabledState;

.field private final mP2pNotSupportedState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pNotSupportedState;

.field private final mP2pRejectWaitState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;

.field private final mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

.field private final mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

.field private final mProvisionDiscoveryState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;

.field private mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

.field private mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

.field private final mUserAuthorizingInviteRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;

.field private final mUserAuthorizingJoinState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;

.field private final mUserAuthorizingNegotiationRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;

.field private mUserListenChannel:I

.field private mUserOperatingChannel:I

.field private final mWaitingState:Lcom/android/server/wifi/util/WaitingState;

.field private final mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$1VQktdA1qn-P59aZRUrWMw9czcw(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Z
    .registers 1

    .line 6394
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$34U3V0axgydB7lkCKflYdMwpIHM(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/WpsInfo;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$showInvitationReceivedDialogPreT$6(Landroid/net/wifi/WpsInfo;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$C8FjBB-8muPdxPHqqcCrcrHQEEs(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/content/DialogInterface;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$showInvitationReceivedDialogPreT$8(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$H8vVbsk3QBW_r4D3T33tpjlHt5U(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$showInvitationReceivedDialogPreT$7(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HHWqekVQevZRUCfMbCm5UPAxOOk(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$showInvitationReceivedDialogPreT$9(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$J6sfga7ekF2orZI9i0FuVnhBdQs(Ljava/util/Set;Ljava/lang/String;Ljava/util/HashSet;)V
    .registers 3

    .line 8592
    invoke-interface {p0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$PmjEgnKlXboOElr4mk8MSSpAumY(Ljava/util/Set;Ljava/lang/String;Ljava/util/HashSet;)V
    .registers 3

    .line 8618
    invoke-interface {p0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$QP4QCSXJKLduvVmrhEO331Q3X2c(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$updateVendorElements$12(Landroid/net/wifi/ScanResult$InformationElement;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$RKcM4iEeF9re75OAH8g4xzTSceg(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Ljava/lang/Integer;
    .registers 1

    .line 6396
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RNwN2pWXgD8MDOoJo44TS9W7UgI(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Ljava/lang/Integer;
    .registers 1

    .line 6501
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$T90OCs7JADbar0F0bYU0lF_2hVw(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Z
    .registers 1

    .line 6499
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$UOgtEXIXubRM_-1a7DnfYKZcPEg(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$new$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_B3zk5yUUjh72sZQcef83IyHdqw(Landroid/net/wifi/ScanResult$InformationElement;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$updateVendorElements$15(Landroid/net/wifi/ScanResult$InformationElement;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$bGdy8mb8ZRnTsB3w8k4ixKjs4ig(Ljava/lang/String;Ljava/util/HashSet;)V
    .registers 4

    .line 8598
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " VSIE size="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8599
    invoke-virtual {p1}, Ljava/util/HashSet;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda20;

    invoke-direct {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda20;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->sum()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 8598
    const-string p1, "WifiP2pService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static synthetic $r8$lambda$jz80P4TItlSeMDuU-80U2BCiqko(Landroid/net/wifi/ScanResult$InformationElement;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$updateVendorElements$14(Landroid/net/wifi/ScanResult$InformationElement;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$nPAmJb2dD8jNByxrVUNXjeCtIVY(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$detachExternalApproverFromClient$18(Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V

    return-void
.end method

.method public static synthetic $r8$lambda$osi8X8pWm1MmnXmPuiFCPzST0MA(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Z
    .registers 1

    .line 6666
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$ta89P-AJ6GrjKuTkU6RXSitB6us(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->lambda$showP2pProvDiscShowPinRequestDialogPreT$3(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$xOQnuGUyHfY0mcZhfTWB2pzdGWQ(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Ljava/lang/Integer;
    .registers 1

    .line 6668
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCoexUnsafeChannels(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mCoexUnsafeChannels:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrequencyConflictState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mFrequencyConflictState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pGroup;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGroupCreatedState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupCreatedState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGroupCreatingState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupCreatingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGroupNegotiationState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupNegotiationState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGroups(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pGroupList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInactiveState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInactiveState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInvitationDialogHandle(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsWifiEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mIsWifiEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLegacyInvitationDialog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/app/AlertDialog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOngoingGroupRemovalState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mOngoingGroupRemovalState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pDisabledState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pDisablingState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisablingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pRejectWaitState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pRejectWaitState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeers(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pDeviceList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeersLostDuringConnection(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pDeviceList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProvisionDiscoveryState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mProvisionDiscoveryState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSavedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetheringEventCallback(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/TetheringManager$TetheringEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserAuthorizingInviteRequestState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingInviteRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserAuthorizingJoinState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingJoinState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserAuthorizingNegotiationRequestState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingNegotiationRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitingState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/util/WaitingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWaitingState:Lcom/android/server/wifi/util/WaitingState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Lcom/android/server/wifi/p2p/WifiP2pMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiP2pInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/net/wifi/p2p/WifiP2pInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmInterfaceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmInvitationDialogHandle(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsWifiEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mIsWifiEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLegacyInvitationDialog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/app/AlertDialog;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSavedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserListenChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserListenChannel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserOperatingChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserOperatingChannel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$maddLocalService(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addLocalService(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$maddServiceRequest(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;Ljava/util/concurrent/atomic/AtomicInteger;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addServiceRequest(Landroid/os/Message;Ljava/util/concurrent/atomic/AtomicInteger;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckExternalApproverCaller(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;Landroid/os/IBinder;Landroid/net/MacAddress;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkExternalApproverCaller(Landroid/os/Message;Landroid/os/IBinder;Landroid/net/MacAddress;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckNearbyDevicesPermission(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkNearbyDevicesPermission(ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckNearbyDevicesPermission(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkNearbyDevicesPermission(Landroid/os/Message;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearClientInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearClientInfo(Landroid/os/Messenger;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearGasFrameBasedServiceDiscoveryRequests(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearGasFrameBasedServiceDiscoveryRequests()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearLocalServices(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearLocalServices(Landroid/os/Messenger;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearP2pInternalDataIfNecessary(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearP2pInternalDataIfNecessary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearServiceRequests(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearServiceRequests(Landroid/os/Messenger;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearServicesForAllClients(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearServicesForAllClients()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateMergedRequestorWs(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Landroid/os/WorkSource;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->createMergedRequestorWs()Landroid/os/WorkSource;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateRequestorWs(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILjava/lang/String;)Landroid/os/WorkSource;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->createRequestorWs(ILjava/lang/String;)Landroid/os/WorkSource;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdetachExternalApproverFromClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromClient(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$meraseOwnDeviceAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pGroup;)Landroid/net/wifi/p2p/WifiP2pGroup;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;)Landroid/net/wifi/p2p/WifiP2pGroup;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfactoryReset(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->factoryReset(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfetchCurrentDeviceDetails(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->fetchCurrentDeviceDetails(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCallingFeatureId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILandroid/os/Messenger;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getCallingFeatureId(ILandroid/os/Messenger;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCallingPkgName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILandroid/os/Messenger;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getCallingPkgName(ILandroid/os/Messenger;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetClientInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetGroupOwnerBandToString(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getGroupOwnerBandToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetInterfaceAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)Ljava/net/Inet4Address;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getInterfaceAddress(Ljava/lang/String;)Ljava/net/Inet4Address;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetPeers(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/Object;)Landroid/net/wifi/p2p/WifiP2pDeviceList;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getPeers(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/Object;)Landroid/net/wifi/p2p/WifiP2pDeviceList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetPinOrPassphraseFromSavedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getPinOrPassphraseFromSavedPeerConfig()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleGroupCreationFailure(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleGroupCreationFailure(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleGroupRemoved(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleGroupRemoved()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleProvDiscFailure(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleProvDiscFailure(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleSetConnectionResult(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResult(Landroid/os/Message;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleSetConnectionResultForInvitationSent(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResultForInvitationSent(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleSetConnectionResultForV2ConnectionInvitationSent(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResultForV2ConnectionInvitationSent(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minitializeP2pSettings(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->initializeP2pSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misConfigForBootstrappingMethodDisplayPinOrPassphrase(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodDisplayPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigForBootstrappingMethodKeypadPinOrPassphrase(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodKeypadPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigForBootstrappingMethodOpportunistic(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodOpportunistic(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigForBootstrappingMethodOutOfBand(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodOutOfBand(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigForGroupOwnerV2(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForGroupOwnerV2(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigForV2Connection(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigInvalid(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigInvalid(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misConfigValidAsGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigValidAsGroup(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misFeatureSupported(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;J)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isFeatureSupported(J)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPeerAuthorizing(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPeerAuthorizing(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPendingFactoryReset(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPendingFactoryReset()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPlatformOrTargetSdkLessThanT(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPlatformOrTargetSdkLessThanT(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misWifiDirect2Enabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogSmMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Landroid/os/Message;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logSmMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogSmStateName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logSmStateName(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeEraseOwnDeviceAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pDevice;I)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;I)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeEraseOwnDeviceAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pGroup;I)Landroid/net/wifi/p2p/WifiP2pGroup;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;I)Landroid/net/wifi/p2p/WifiP2pGroup;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeEraseOwnDeviceAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pGroupList;I)Landroid/net/wifi/p2p/WifiP2pGroupList;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroupList;I)Landroid/net/wifi/p2p/WifiP2pGroupList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mneedsActiveP2p(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->needsActiveP2p(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyInvitationReceived(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationReceived(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInvitationSent(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInvitationSentForV2Connection(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSentForV2Connection()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyP2pProvDiscShowPinOrPasswordRequestForV2Connection(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyP2pProvDiscShowPinOrPasswordRequestForV2Connection()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyP2pProvDiscShowPinRequest(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyP2pProvDiscShowPinRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserRestrictionsChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->onUserRestrictionsChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mp2pConnectWithPinDisplay(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->p2pConnectWithPinDisplay(Landroid/net/wifi/p2p/WifiP2pConfig;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mp2pFind(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->p2pFind(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mp2pFind(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;IIILandroid/net/wifi/p2p/WifiP2pDiscoveryConfig;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->p2pFind(IIILandroid/net/wifi/p2p/WifiP2pDiscoveryConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessGasFrameBasedServiceDiscoveryRequestMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->processGasFrameBasedServiceDiscoveryRequestMessage(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessProvisionDiscoveryRequestForV2ConnectionOnGroupOwner(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->processProvisionDiscoveryRequestForV2ConnectionOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessProvisionDiscoveryRequestForV2ConnectionOnP2pDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->processProvisionDiscoveryRequestForV2ConnectionOnP2pDevice(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessUsdFrameBasedServiceDiscoveryRequestMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->processUsdFrameBasedServiceDiscoveryRequestMessage(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreinvokePersistentGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->reinvokePersistentGroup(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreinvokePersistentV2Group(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->reinvokePersistentV2Group(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveClientFromList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILjava/lang/String;Z)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->removeClientFromList(ILjava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveLocalService(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->removeLocalService(Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveServiceRequest(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->removeServiceRequest(Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreplyToMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreplyToMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreplyToMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;IILjava/lang/Object;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreplyToMessage(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/os/Message;ILjava/lang/Object;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;ILjava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportConnectionEventTakeBugReportIfOverlapped(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->reportConnectionEventTakeBugReportIfOverlapped(ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetP2pGroupInformationAndNotifyGroupCreationFailure(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->resetP2pGroupInformationAndNotifyGroupCreationFailure(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetWifiP2pInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->resetWifiP2pInfo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectGroupOwnerIntentIfNecessary(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pConfig;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->selectGroupOwnerIntentIfNecessary(Landroid/net/wifi/p2p/WifiP2pConfig;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendDisconnectWifiRequest(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendDisconnectWifiRequest(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pConnectionChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pConnectionChangedBroadcast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pDiscoveryChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pDiscoveryChangedBroadcast(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pListenChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pListenChangedBroadcast(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pPersistentGroupsChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pPersistentGroupsChangedBroadcast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pRejection(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pRejection()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendP2pRequestChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pRequestChangedBroadcast(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendP2pTetherRequestBroadcastPostU(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pTetherRequestBroadcastPostU()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendP2pTetherRequestBroadcastPreU(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pTetherRequestBroadcastPreU()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendPeersChangedBroadcast(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendPeersChangedBroadcast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendServiceResponse(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendServiceResponse(Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAndPersistDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setAndPersistDeviceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetDisplayPinOrPassphraseInSavedPeerConfigIfNeeded(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setDisplayPinOrPassphraseInSavedPeerConfigIfNeeded()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWfdInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWfdInfo(Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetWifiP2pInfoOnGroupFormation(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWifiP2pInfoOnGroupFormation(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiP2pInfoOnGroupFormationWithInetAddress(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/net/InetAddress;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWifiP2pInfoOnGroupFormationWithInetAddress(Ljava/net/InetAddress;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msmTransition(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->smTransition(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtakeBugReportP2pFailureIfNeeded(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->takeBugReportP2pFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateP2pChannels(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateP2pChannels()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdatePersistentNetworks(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updatePersistentNetworks(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateThisDevice(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;Ljava/util/ArrayList;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateVendorElements(Ljava/lang/String;Ljava/util/ArrayList;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;Landroid/os/Looper;Z)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1533
    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 1534
    invoke-direct {v0, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 1438
    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$DefaultState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v3

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$DefaultState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mDefaultState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$DefaultState;

    .line 1439
    new-instance v3, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pNotSupportedState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v4

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v5

    invoke-direct {v3, v0, v4, v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pNotSupportedState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v3, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pNotSupportedState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pNotSupportedState;

    .line 1441
    new-instance v4, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v5

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v6

    invoke-direct {v4, v0, v5, v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v4, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisablingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisablingState;

    .line 1443
    new-instance v5, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledContainerState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v6

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v7

    invoke-direct {v5, v0, v6, v7}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledContainerState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v5, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisabledContainerState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledContainerState;

    .line 1445
    new-instance v6, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v7

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v8

    invoke-direct {v6, v0, v7, v8}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v6, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;

    .line 1447
    new-instance v7, Lcom/android/server/wifi/util/WaitingState;

    invoke-direct {v7, v0}, Lcom/android/server/wifi/util/WaitingState;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    iput-object v7, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWaitingState:Lcom/android/server/wifi/util/WaitingState;

    .line 1448
    new-instance v8, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pEnabledState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v9

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v10

    invoke-direct {v8, v0, v9, v10}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pEnabledState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v8, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pEnabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pEnabledState;

    .line 1451
    new-instance v9, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v10

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v11

    invoke-direct {v9, v0, v10, v11}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v9, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInactiveState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$InactiveState;

    .line 1452
    new-instance v10, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v11

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v12

    invoke-direct {v10, v0, v11, v12}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v10, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupCreatingState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatingState;

    .line 1454
    new-instance v11, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v12

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v13

    invoke-direct {v11, v0, v12, v13}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v11, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingInviteRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingInviteRequestState;

    .line 1456
    new-instance v12, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v13

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v14

    invoke-direct {v12, v0, v13, v14}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v12, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingNegotiationRequestState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingNegotiationRequestState;

    .line 1459
    new-instance v13, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v14

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v15

    invoke-direct {v13, v0, v14, v15}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v13, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mProvisionDiscoveryState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$ProvisionDiscoveryState;

    .line 1461
    new-instance v14, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v1

    invoke-direct {v14, v0, v15, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupNegotiationState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupNegotiationState;

    .line 1463
    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    move-object/from16 p2, v14

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v14

    invoke-direct {v1, v0, v15, v14}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mFrequencyConflictState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$FrequencyConflictState;

    .line 1466
    new-instance v14, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    move-object/from16 p3, v1

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v1

    invoke-direct {v14, v0, v15, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroupCreatedState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$GroupCreatedState;

    .line 1468
    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    move-object/from16 v16, v14

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v14

    invoke-direct {v1, v0, v15, v14}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserAuthorizingJoinState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$UserAuthorizingJoinState;

    .line 1470
    new-instance v14, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    move-object/from16 v17, v1

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v1

    invoke-direct {v14, v0, v15, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mOngoingGroupRemovalState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$OngoingGroupRemovalState;

    .line 1472
    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v15

    move-object/from16 v18, v14

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v14

    invoke-direct {v1, v0, v15, v14}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pRejectWaitState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pRejectWaitState;

    .line 1475
    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v14

    invoke-virtual {v14}, Lcom/android/server/wifi/WifiInjector;->getWifiP2pMonitor()Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    move-result-object v14

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 1477
    new-instance v14, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-direct {v14}, Landroid/net/wifi/p2p/WifiP2pDeviceList;-><init>()V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    .line 1479
    new-instance v14, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$1;

    invoke-direct {v14, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$1;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    .line 1498
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mCoexUnsafeChannels:Ljava/util/List;

    const/4 v14, 0x0

    .line 1499
    iput v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserListenChannel:I

    .line 1500
    iput v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserOperatingChannel:I

    .line 1508
    new-instance v15, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-direct {v15}, Landroid/net/wifi/p2p/WifiP2pDeviceList;-><init>()V

    iput-object v15, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    .line 1509
    new-instance v15, Landroid/net/wifi/p2p/WifiP2pGroupList;

    new-instance v14, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$2;

    invoke-direct {v14, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$2;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    move-object/from16 v19, v1

    const/4 v1, 0x0

    invoke-direct {v15, v1, v14}, Landroid/net/wifi/p2p/WifiP2pGroupList;-><init>(Landroid/net/wifi/p2p/WifiP2pGroupList;Landroid/net/wifi/p2p/WifiP2pGroupList$GroupDeleteListener;)V

    iput-object v15, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    .line 1521
    new-instance v14, Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-direct {v14}, Landroid/net/wifi/p2p/WifiP2pInfo;-><init>()V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    const/4 v14, 0x0

    .line 1524
    iput-boolean v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mIsWifiEnabled:Z

    .line 1529
    new-instance v14, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v14}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    iput-object v14, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 1530
    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    .line 1531
    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 1537
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1538
    invoke-virtual {v0, v3, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1539
    invoke-virtual {v0, v4, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1540
    invoke-virtual {v0, v5, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1541
    invoke-virtual {v0, v6, v5}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1542
    invoke-virtual {v0, v7, v5}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1543
    invoke-virtual {v0, v8, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1544
    invoke-virtual {v0, v9, v8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1545
    invoke-virtual {v0, v10, v8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1546
    invoke-virtual {v0, v11, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1547
    invoke-virtual {v0, v12, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1548
    invoke-virtual {v0, v13, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v2, p2

    .line 1549
    invoke-virtual {v0, v2, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v2, p3

    .line 1550
    invoke-virtual {v0, v2, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v2, v19

    .line 1551
    invoke-virtual {v0, v2, v10}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v2, v16

    .line 1552
    invoke-virtual {v0, v2, v8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v4, v17

    .line 1553
    invoke-virtual {v0, v4, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    move-object/from16 v4, v18

    .line 1554
    invoke-virtual {v0, v4, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    if-eqz p4, :cond_1b4

    .line 1558
    invoke-virtual {v0, v6}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    goto :goto_1b7

    .line 1560
    :cond_1b4
    invoke-virtual {v0, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    :goto_1b7
    const/16 v2, 0x64

    .line 1562
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    if-eqz p4, :cond_277

    .line 1566
    new-instance v2, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v3

    .line 1567
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v4

    const-string v5, "WifiP2pService Idle Shutdown Message Timeout"

    const v6, 0x23013

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;I)V

    move-object/from16 v3, p1

    iput-object v2, v3, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pIdleShutdownMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    .line 1572
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$3;

    invoke-direct {v4, v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$3;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1599
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v2

    sget-object v4, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance v5, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;

    invoke-direct {v5, v3, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V

    .line 1600
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    .line 1599
    invoke-virtual {v2, v4, v5, v6}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    .line 1602
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$4;

    invoke-direct {v4, v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$4;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.location.MODE_CHANGED"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1616
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    .line 1602
    invoke-virtual {v2, v4, v5, v1, v6}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1618
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-nez v1, :cond_229

    .line 1619
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$5;

    invoke-direct {v2, v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$5;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.net.conn.TETHER_STATE_CHANGED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1629
    :cond_229
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance v4, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    .line 1632
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v5

    .line 1629
    invoke-virtual {v1, v2, v4, v5}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    .line 1633
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_24d

    .line 1634
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmCoexManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/coex/CoexManager;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/coex/CoexManager;->registerCoexListener(Lcom/android/server/wifi/coex/CoexManager$CoexListener;)V

    .line 1636
    :cond_24d
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_277

    .line 1637
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$6;

    invoke-direct {v2, v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$6;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v4, "android.os.action.USER_RESTRICTIONS_CHANGED"

    invoke-direct {v0, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1646
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmUserManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserManager;->getUserRestrictions()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "no_wifi_direct"

    .line 1647
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v3, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    :cond_277
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 1436
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method private addLocalService(Landroid/os/Message;)Z
    .registers 9

    .line 8279
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 8280
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    .line 8281
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    .line 8282
    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_SERVICE_INFO"

    .line 8283
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;

    const/4 v3, 0x0

    if-eqz v0, :cond_87

    if-nez v2, :cond_1a

    goto :goto_87

    .line 8289
    :cond_1a
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearClientDeadChannels()V

    .line 8291
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object v0

    if-nez v0, :cond_24

    return v3

    .line 8297
    :cond_24
    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v4, 0x1

    if-ne p1, v4, :cond_67

    .line 8300
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result p1

    if-nez p1, :cond_30

    return v3

    .line 8304
    :cond_30
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p1

    if-eqz p1, :cond_55

    .line 8305
    invoke-virtual {v2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object p1

    if-eqz p1, :cond_55

    .line 8307
    invoke-virtual {v2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object p1

    .line 8308
    const-string v5, "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_LOCAL_SERVICE_ADVERTISEMENT_CONFIG"

    .line 8309
    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;

    .line 8311
    iget-object v5, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v5

    const/16 v6, 0x78

    invoke-virtual {v5, p1, v1, v6}, Lcom/android/server/wifi/p2p/WifiP2pNative;->startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I

    move-result p1

    goto :goto_56

    :cond_55
    move p1, v3

    :goto_56
    if-lez p1, :cond_66

    .line 8317
    invoke-virtual {v2, p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->setUsdSessionId(I)V

    .line 8318
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8319
    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pListenChangedBroadcast(Z)V

    goto :goto_86

    :cond_66
    return v3

    .line 8324
    :cond_67
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_72

    return v3

    .line 8327
    :cond_72
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServiceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 8328
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return v3

    :cond_86
    :goto_86
    return v4

    .line 8285
    :cond_87
    :goto_87
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal arguments"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method private addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V
    .registers 7

    .line 6358
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 6359
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v1, 0x7f060007

    const/4 v2, 0x0

    .line 6360
    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const v1, 0x7f040002

    .line 6361
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f040004

    .line 6362
    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6363
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addServiceRequest(Landroid/os/Message;Ljava/util/concurrent/atomic/AtomicInteger;)Z
    .registers 9

    .line 8142
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 8143
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    const/4 v1, 0x0

    if-eqz v0, :cond_ee

    if-nez p1, :cond_d

    goto/16 :goto_ee

    .line 8149
    :cond_d
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearClientDeadChannels()V

    .line 8151
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object v0

    if-nez v0, :cond_17

    return v1

    .line 8156
    :cond_17
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_a0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v2

    if-eqz v2, :cond_a0

    .line 8157
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 8158
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v2

    if-eqz v2, :cond_56

    .line 8159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " Add USD service config: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8160
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 8159
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8162
    :cond_56
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_68

    .line 8163
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v4

    .line 8166
    :cond_68
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "This application already has a service added"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 8167
    invoke-virtual {p2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return v1

    .line 8171
    :cond_84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Device doesn\'t support Wi-Fi Direct R2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 8172
    invoke-virtual {p2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return v1

    .line 8181
    :cond_a0
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v1

    add-int/2addr v1, v4

    invoke-static {p2, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 8183
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result p2

    const/16 v1, 0x100

    if-ne p2, v1, :cond_b9

    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 8184
    :cond_b9
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->setTransactionId(I)V

    .line 8185
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v0

    invoke-virtual {p2, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 8186
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->isValid()Z

    move-result p1

    if-eqz p1, :cond_ed

    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    .line 8187
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getServiceDiscoveryType()I

    move-result p1

    if-ne p1, v3, :cond_e8

    goto :goto_ed

    .line 8191
    :cond_e8
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateSupplicantGasFrameBasedServiceRequest()Z

    move-result p0

    return p0

    :cond_ed
    :goto_ed
    return v4

    .line 8145
    :cond_ee
    :goto_ee
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal argument(s)"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8146
    invoke-virtual {p2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return v1
.end method

.method private checkExternalApproverCaller(Landroid/os/Message;Landroid/os/IBinder;Landroid/net/MacAddress;Ljava/lang/String;)Z
    .registers 7

    .line 8771
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    .line 8772
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 8773
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    .line 8775
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Permission violation - no MANAGE_WIFI_NETWORK_SELECTION, permission, uid = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 8779
    :cond_2c
    invoke-direct {p0, p1, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkNearbyDevicesPermission(Landroid/os/Message;Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_46

    .line 8780
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Permission violation - no NEARBY_WIFI_DEVICES permission, uid = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    :cond_46
    if-nez p2, :cond_4e

    .line 8785
    const-string p1, "No valid binder for this approver."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    :cond_4e
    if-nez p3, :cond_56

    .line 8789
    const-string p1, "No device address for this approver."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    :cond_56
    const/4 p0, 0x1

    return p0
.end method

.method private checkExternalApproverCallerTargetSdkNewerThanB(Landroid/os/Message;)Z
    .registers 4

    .line 8761
    iget v0, p1, Landroid/os/Message;->sendingUid:I

    iget-object v1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getCallingPkgName(ILandroid/os/Messenger;)Ljava/lang/String;

    move-result-object v0

    .line 8762
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 p0, 0x0

    return p0

    .line 8765
    :cond_10
    iget p1, p1, Landroid/os/Message;->sendingUid:I

    .line 8766
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p0

    const/16 v1, 0x25

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private checkNearbyDevicesPermission(ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-eqz p3, :cond_c

    .line 6247
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_INTERNAL_MESSAGE"

    .line 6248
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_c

    return v0

    .line 6253
    :cond_c
    :try_start_c
    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_15} :catch_38

    .line 6258
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p0

    .line 6259
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_24

    check-cast p5, Landroid/content/AttributionSource;

    goto :goto_25

    :cond_24
    const/4 p5, 0x0

    :goto_25
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "WifiP2pService "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6258
    invoke-virtual {p0, p5, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)Z

    move-result p0

    return p0

    .line 6255
    :catch_38
    const-string p1, "checkPackage failed"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private checkNearbyDevicesPermission(Landroid/os/Message;Ljava/lang/String;)Z
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 6233
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v1, :cond_9

    return v0

    .line 6235
    :cond_9
    iget v1, p1, Landroid/os/Message;->sendingUid:I

    iget-object v2, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getCallingPkgName(ILandroid/os/Messenger;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_14

    return v0

    .line 6239
    :cond_14
    iget v4, p1, Landroid/os/Message;->sendingUid:I

    .line 6240
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    .line 6241
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    .line 6242
    iget-object v8, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, p0

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkNearbyDevicesPermission(ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private clearClientDeadChannels()V
    .registers 7

    .line 8461
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8463
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    .line 8464
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v4

    const v5, 0x22031

    .line 8465
    iput v5, v4, Landroid/os/Message;->what:I

    .line 8466
    iput v3, v4, Landroid/os/Message;->arg1:I

    .line 8467
    iput v3, v4, Landroid/os/Message;->arg2:I

    const/4 v3, 0x0

    .line 8468
    iput-object v3, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 8469
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object v3

    if-nez v3, :cond_37

    goto :goto_13

    .line 8473
    :cond_37
    :try_start_37
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3e} :catch_3f

    goto :goto_13

    .line 8475
    :catch_3f
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v3

    if-eqz v3, :cond_4c

    const-string v3, "detect dead channel"

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8476
    :cond_4c
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 8480
    :cond_54
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_58
    if-ge v3, v1, :cond_66

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    check-cast v2, Landroid/os/Messenger;

    .line 8481
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearClientInfo(Landroid/os/Messenger;)V

    goto :goto_58

    :cond_66
    return-void
.end method

.method private clearClientInfo(Landroid/os/Messenger;)V
    .registers 4

    .line 8394
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearLocalServices(Landroid/os/Messenger;)V

    .line 8395
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearServiceRequests(Landroid/os/Messenger;)V

    .line 8397
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    if-eqz p1, :cond_2e

    .line 8399
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Client:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmPackageName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is removed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_2e
    return-void
.end method

.method private clearGasFrameBasedServiceDiscoveryRequests()V
    .registers 3

    .line 8128
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->isValid()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1a

    .line 8131
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getServiceDiscoveryType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1b

    :goto_1a
    return-void

    .line 8136
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServDiscCancelReq(Ljava/lang/String;)Z

    .line 8137
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->invalidate()V

    return-void
.end method

.method private clearLocalServices(Landroid/os/Messenger;)V
    .registers 5

    if-nez p1, :cond_a

    .line 8367
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal argument(s)"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    const/4 v0, 0x0

    .line 8371
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object p1

    if-nez p1, :cond_12

    return-void

    .line 8376
    :cond_12
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1a
    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;

    .line 8377
    invoke-virtual {v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getUsdSessionId()I

    move-result v1

    if-lez v1, :cond_1a

    .line 8379
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopUsdBasedServiceAdvertisement(I)V

    goto :goto_1a

    .line 8383
    :cond_36
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 8385
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;

    .line 8386
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServiceDel(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    goto :goto_45

    .line 8389
    :cond_5b
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private clearP2pInternalDataIfNecessary()V
    .registers 2

    .line 1979
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiP2pAvailable()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDeathDataByBinder(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1981
    :cond_13
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    return-void
.end method

.method private clearServiceRequests(Landroid/os/Messenger;)V
    .registers 5

    if-nez p1, :cond_a

    .line 8244
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal argument(s)"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    const/4 v0, 0x0

    .line 8248
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object p1

    if-nez p1, :cond_12

    goto :goto_76

    .line 8253
    :cond_12
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_27

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    .line 8254
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_27

    goto :goto_76

    .line 8258
    :cond_27
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 8260
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    .line 8261
    invoke-virtual {v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getUsdSessionId()I

    move-result v1

    if-lez v1, :cond_36

    .line 8263
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopUsdBasedServiceDiscovery(I)V

    goto :goto_36

    .line 8266
    :cond_52
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 8268
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->isValid()Z

    move-result p1

    if-eqz p1, :cond_76

    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    .line 8269
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getServiceDiscoveryType()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_73

    goto :goto_76

    .line 8274
    :cond_73
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateSupplicantGasFrameBasedServiceRequest()Z

    :cond_76
    :goto_76
    return-void
.end method

.method private clearServicesForAllClients()V
    .registers 4

    .line 8686
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    .line 8687
    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearLocalServices(Landroid/os/Messenger;)V

    .line 8688
    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearServiceRequests(Landroid/os/Messenger;)V

    goto :goto_e

    :cond_29
    return-void
.end method

.method private configureEapolIpAddressAllocationParamsIfEnabled()V
    .registers 6

    .line 7749
    const-string v0, "EAPOL IP addresses range start: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020043

    .line 7750
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_aa

    .line 7754
    :cond_17
    :try_start_17
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08000b

    .line 7755
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 7756
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f08000a

    .line 7757
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 7758
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_48

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4c

    goto :goto_48

    :catch_46
    move-exception v0

    goto :goto_ab

    .line 7759
    :cond_48
    :goto_48
    const-string v1, "192.168.49.128"

    .line 7760
    const-string v2, "192.168.49.254"

    .line 7762
    :cond_4c
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v3

    if-eqz v3, :cond_6d

    .line 7763
    const-string v3, "WifiP2pService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", End: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7768
    :cond_6d
    const-string v0, "192.168.49.1"

    .line 7769
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 7770
    const-string v3, "255.255.255.0"

    invoke-static {v3}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 7773
    invoke-static {v1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 7775
    invoke-static {v2}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    .line 7776
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v4

    check-cast v0, Ljava/net/Inet4Address;

    .line 7777
    invoke-static {v0}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTL(Ljava/net/Inet4Address;)I

    move-result v0

    check-cast v3, Ljava/net/Inet4Address;

    .line 7778
    invoke-static {v3}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTL(Ljava/net/Inet4Address;)I

    move-result v3

    check-cast v1, Ljava/net/Inet4Address;

    .line 7779
    invoke-static {v1}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTL(Ljava/net/Inet4Address;)I

    move-result v1

    check-cast v2, Ljava/net/Inet4Address;

    .line 7780
    invoke-static {v2}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTL(Ljava/net/Inet4Address;)I

    move-result v2

    .line 7776
    invoke-virtual {v4, v0, v3, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->configureEapolIpAddressAllocationParams(IIII)Z

    move-result v0

    if-nez v0, :cond_aa

    .line 7781
    const-string v0, "Failed to configure EAPOL IP address params in the native service"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_aa} :catch_46

    :cond_aa
    :goto_aa
    return-void

    .line 7784
    :goto_ab
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to configure EAPOL IP address params "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private convertWifiP2pProvDiscEventToPairingBootstrappingMethod(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_12

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x4

    return p0

    :pswitch_7
    const/16 p0, 0x10

    return p0

    :pswitch_a
    const/4 p0, 0x2

    return p0

    :pswitch_c
    const/16 p0, 0x8

    return p0

    :pswitch_f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x5
        :pswitch_f
        :pswitch_f
        :pswitch_c
        :pswitch_a
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private createMergedRequestorWs()Landroid/os/WorkSource;
    .registers 4

    .line 2117
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0}, Landroid/os/WorkSource;-><init>()V

    .line 2118
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmActiveClients(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/WorkSource;

    .line 2119
    invoke-virtual {v0, v2}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    goto :goto_13

    .line 2121
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Requestor WorkSource: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    return-object v0
.end method

.method private createPeerConfigForV2ConnectionRequest(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z
    .registers 5

    .line 7038
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 7039
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->convertWifiP2pProvDiscEventToPairingBootstrappingMethod(I)I

    move-result v0

    if-eqz v0, :cond_57

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    .line 7045
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generatePairingPin()Ljava/lang/String;

    move-result-object v1

    goto :goto_1a

    :cond_10
    const/4 v1, 0x4

    if-ne v0, v1, :cond_18

    .line 7048
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generatePairingPassphrase()Ljava/lang/String;

    move-result-object v1

    goto :goto_1a

    .line 7046
    :cond_18
    const-string v1, ""

    .line 7050
    :goto_1a
    new-instance v2, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    invoke-direct {v2, v0, v1}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;-><init>(ILjava/lang/String;)V

    .line 7054
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;-><init>()V

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 7055
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setDeviceAddress(Landroid/net/MacAddress;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object v0

    .line 7057
    invoke-virtual {v0, v2}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setPairingBootstrappingConfig(Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 7058
    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupClientIpProvisioningMode(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object v0

    .line 7060
    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setAuthorizeConnectionFromPeerEnabled(Z)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object v0

    .line 7061
    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->enablePersistentMode(Z)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object v0

    .line 7062
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->build()Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 7063
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->getVendorData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_56

    .line 7064
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->getVendorData()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->setVendorData(Ljava/util/List;)V

    :cond_56
    return v1

    .line 7068
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error in mapping provDisc event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to pairingBootstrappingMethod"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private createRequestorWs(ILjava/lang/String;)Landroid/os/WorkSource;
    .registers 4

    .line 2111
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0, p1, p2}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 2112
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Requestor WorkSource: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    return-object v0
.end method

.method private detachExternalApproverFromClient(Landroid/os/IBinder;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 8798
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Detach approvers for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8799
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/os/IBinder;)Ljava/util/List;

    move-result-object v0

    .line 8800
    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 8807
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->removeAll(Landroid/os/IBinder;)V

    return-void
.end method

.method private detachExternalApproverFromPeer()V
    .registers 5

    .line 8811
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_47

    .line 8813
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 8814
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 8813
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->remove(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    if-nez v0, :cond_45

    .line 8816
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No approver found for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " check the wildcard address approver."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8818
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->remove(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    :cond_45
    if-nez v0, :cond_48

    :goto_47
    return-void

    .line 8822
    :cond_48
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Detach the approver "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8823
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object v1

    const/4 v2, 0x0

    .line 8825
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object v0

    const v3, 0x22068

    .line 8823
    invoke-direct {p0, v1, v3, v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V

    return-void
.end method

.method private enableVerboseLogging(Z)V
    .registers 4

    .line 2032
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmVerboseHalLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 2033
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mupdateVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    .line 2034
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseHalLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->enableVerboseLogging(ZZ)V

    .line 2035
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->enableVerboseLogging(Z)V

    .line 2036
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->enableVerboseLogging(Z)V

    return-void
.end method

.method private eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7194
    :cond_4
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v0, p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 7195
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    if-eqz v1, :cond_33

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 7197
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_33

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    iget-object p0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 7198
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    .line 7199
    const-string p0, "02:00:00:00:00:00"

    iput-object p0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    :cond_33
    return-object v0
.end method

.method private eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;)Landroid/net/wifi/p2p/WifiP2pGroup;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7217
    :cond_4
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    .line 7220
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 7221
    invoke-virtual {v0, v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->removeClient(Landroid/net/wifi/p2p/WifiP2pDevice;)Z

    .line 7222
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->addClient(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto :goto_11

    .line 7225
    :cond_28
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    .line 7226
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-object v0
.end method

.method private factoryReset(I)Z
    .registers 7

    .line 8543
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 8545
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    return v2

    .line 8547
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmUserManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/os/UserManager;

    move-result-object v1

    const-string v3, "no_network_reset"

    .line 8548
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 8547
    invoke-virtual {v1, v3, v4}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-nez v1, :cond_a9

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmUserManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/os/UserManager;

    move-result-object v1

    const-string v3, "no_config_wifi"

    .line 8550
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 8549
    invoke-virtual {v1, v3, v4}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_41

    goto :goto_a9

    .line 8554
    :cond_41
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "factoryReset uid="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " pkg="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiP2pService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8556
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz p1, :cond_a5

    .line 8557
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p1

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pListNetworks(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z

    move-result p1

    if-eqz p1, :cond_93

    .line 8558
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getGroupList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_79
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_93

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 8559
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v4

    invoke-virtual {v3}, Landroid/net/wifi/p2p/WifiP2pGroup;->getNetworkId()I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->removeP2pNetwork(I)Z

    goto :goto_79

    .line 8563
    :cond_93
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updatePersistentNetworks(Z)V

    .line 8564
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setPendingFactoryReset(Z)V

    .line 8565
    const-string p1, "factoryReset: de-init P2P interface."

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x23011

    .line 8566
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    goto :goto_a8

    .line 8568
    :cond_a5
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setPendingFactoryReset(Z)V

    :goto_a8
    return v1

    :cond_a9
    :goto_a9
    return v2
.end method

.method private fetchCurrentDeviceDetails(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7175
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getGroupCapability(Ljava/lang/String;)I

    move-result v0

    .line 7179
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->updateGroupCapability(Ljava/lang/String;I)V

    .line 7180
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    return-object p0
.end method

.method private findTetheringServicePackage()Ljava/lang/String;
    .registers 6

    .line 6274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6276
    const-string v1, "com.android.networkstack.tethering"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6278
    const-string v1, "com.google.android.networkstack.tethering"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6280
    const-string v1, "com.android.networkstack.tethering.inprocess"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6282
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_19
    if-ge v2, v1, :cond_2a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/String;

    .line 6283
    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPackageExisted(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    return-object v3

    .line 6287
    :cond_2a
    const-string p0, "WifiP2pService"

    const-string v0, "Cannot find tethering service package!"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private generateP2pSsidPostfix(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 7667
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v0, "-"

    if-eqz p0, :cond_9

    return-object v0

    .line 7669
    :cond_9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7670
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    .line 7671
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 7672
    array-length v2, v1

    const/16 v3, 0x16

    if-gt v2, v3, :cond_21

    .line 7673
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 7675
    :cond_21
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p1

    const/4 v2, 0x0

    .line 7676
    invoke-static {v1, v2, v3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 7677
    invoke-static {v3}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v3

    .line 7680
    sget-object v4, Ljava/nio/charset/CodingErrorAction;->IGNORE:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {p1, v4}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    const/4 v4, 0x1

    .line 7681
    invoke-virtual {p1, v1, v3, v4}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    .line 7682
    invoke-virtual {p1, v3}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    .line 7683
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/nio/CharBuffer;->array()[C

    move-result-object v1

    invoke-virtual {v3}, Ljava/nio/CharBuffer;->position()I

    move-result v3

    invoke-direct {p1, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7685
    :goto_4a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "P2P SSID postfix: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " len="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7686
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bytes="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7687
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7685
    const-string v0, "WifiP2pService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7688
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generatePairingPassphrase()Ljava/lang/String;
    .registers 6

    .line 7027
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 7028
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v1, :cond_21

    const/16 v4, 0x1f

    .line 7030
    invoke-virtual {v2, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    const-string v5, "23456789abcdefghjkmnpqrstuvwxyz"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 7032
    :cond_21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static generatePairingPin()Ljava/lang/String;
    .registers 5

    .line 7017
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 7018
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_1b

    const/16 v4, 0xa

    .line 7020
    invoke-virtual {v0, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 7022
    :cond_1b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getCallingFeatureId(ILandroid/os/Messenger;)Ljava/lang/String;
    .registers 4

    .line 8674
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    if-eqz p2, :cond_13

    .line 8676
    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmFeatureId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8678
    :cond_13
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    const/16 p2, 0x3e8

    if-ne p1, p2, :cond_26

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private getCallingPkgName(ILandroid/os/Messenger;)Ljava/lang/String;
    .registers 4

    .line 8659
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    if-eqz p2, :cond_13

    .line 8661
    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmPackageName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8663
    :cond_13
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    const/16 p2, 0x3e8

    if-ne p1, p2, :cond_26

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;
    .registers 4

    .line 8493
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    if-nez v0, :cond_2d

    if-eqz p2, :cond_2d

    .line 8495
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_1d

    const-string p2, "add a new client"

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8496
    :cond_1d
    new-instance p2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;-><init>(Landroid/os/Messenger;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V

    .line 8497
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :cond_2d
    return-object v0
.end method

.method private getClientList(I)[Ljava/lang/String;
    .registers 2

    .line 7513
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getP2pClientList(I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 7517
    :cond_e
    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDeviceName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 7609
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 7611
    iget-object p0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    return-object p0

    :cond_b
    return-object p1
.end method

.method private getGroupOwnerBandToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_13

    const/4 p0, 0x1

    if-eq p1, p0, :cond_10

    const/4 p0, 0x2

    if-eq p1, p0, :cond_d

    .line 1968
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1966
    :cond_d
    const-string p0, "band_5g"

    return-object p0

    .line 1964
    :cond_10
    const-string p0, "band_2g"

    return-object p0

    .line 1962
    :cond_13
    const-string p0, "band_auto"

    return-object p0
.end method

.method private getInterfaceAddress(Ljava/lang/String;)Ljava/net/Inet4Address;
    .registers 7

    .line 7567
    const-string p0, "Could not obtain address of network interface "

    const-string v0, "WifiP2pService"

    const/4 v1, 0x0

    :try_start_5
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v2
    :try_end_9
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_9} :catch_49

    if-nez v2, :cond_1d

    .line 7574
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Could not obtain interface "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 7577
    :cond_1d
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v2

    .line 7578
    :cond_21
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_34

    .line 7579
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/InetAddress;

    .line 7580
    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_21

    .line 7581
    check-cast v3, Ljava/net/Inet4Address;

    return-object v3

    .line 7584
    :cond_34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " because it had no IPv4 addresses."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :catch_49
    move-exception v2

    .line 7569
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private getNetworkIdFromClientList(Ljava/lang/String;)I
    .registers 9

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 7493
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getGroupList()Ljava/util/List;

    move-result-object v1

    .line 7494
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 7495
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->getNetworkId()I

    move-result v2

    .line 7496
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientList(I)[Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_25

    goto :goto_e

    .line 7498
    :cond_25
    array-length v4, v3

    const/4 v5, 0x0

    :goto_27
    if-ge v5, v4, :cond_e

    aget-object v6, v3, v5

    .line 7499
    invoke-virtual {p1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_32

    return v2

    :cond_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_35
    return v0
.end method

.method private getP2pConnectionChangedIntent()Landroid/content/Intent;
    .registers 4

    .line 6193
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 6194
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6195
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pInfo;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-direct {v1, v2}, Landroid/net/wifi/p2p/WifiP2pInfo;-><init>(Landroid/net/wifi/p2p/WifiP2pInfo;)V

    const-string v2, "wifiP2pInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6196
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mmakeNetworkInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/NetworkInfo;

    move-result-object v1

    const-string v2, "networkInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6197
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;)Landroid/net/wifi/p2p/WifiP2pGroup;

    move-result-object p0

    const-string v1, "p2pGroupInfo"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    return-object v0
.end method

.method private getPeers(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/Object;)Landroid/net/wifi/p2p/WifiP2pDeviceList;
    .registers 12

    .line 8515
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPlatformOrTargetSdkLessThanT(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 8516
    iget-object p4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p4

    const/4 p5, 0x1

    invoke-virtual {p4, p1, p2, p3, p5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCanAccessWifiDirect(Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result p1

    move-object v0, p0

    goto :goto_1e

    .line 8519
    :cond_13
    const-string v4, "getPeers"

    move-object v0, p0

    move-object v2, p1

    move v1, p3

    move-object v3, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkNearbyDevicesPermission(ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    :goto_1e
    if-eqz p1, :cond_28

    .line 8523
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object p1, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;-><init>(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    return-object p0

    .line 8525
    :cond_28
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pDeviceList;-><init>()V

    return-object p0
.end method

.method private getPersistedDeviceName()Ljava/lang/String;
    .registers 6

    .line 7618
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 7619
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_15

    return-object v0

    .line 7622
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmLastDefaultDeviceNameGeneratingTimeMillis(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    .line 7624
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_57

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v2

    .line 7625
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_57

    .line 7626
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Return the persistent device name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 7627
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 7630
    :cond_57
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getWifiP2pDeviceNamePrefix()Ljava/lang/String;

    move-result-object v0

    .line 7631
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    const/16 v3, 0x1c

    if-lt v3, v2, :cond_73

    .line 7632
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_7a

    .line 7633
    :cond_73
    const-string v0, "The length of default device name prefix is invalid, fallback to default name."

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    .line 7635
    const-string v0, "Android_"

    .line 7639
    :cond_7a
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v1, v1

    rsub-int/lit8 v1, v1, 0x20

    .line 7641
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getWifiP2pDeviceNamePostfixNumDigits()I

    move-result v2

    if-le v2, v1, :cond_93

    .line 7643
    const-string v2, "The postfix length exceeds the remaining byte number, use the smaller one."

    invoke-virtual {p0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    goto :goto_94

    :cond_93
    move v1, v2

    :goto_94
    const/4 v2, 0x4

    if-lt v1, v2, :cond_9c

    .line 7650
    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->generateRandomNumberString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    .line 7651
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-nez v1, :cond_ba

    .line 7654
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v3

    const-string v4, "android_id"

    invoke-virtual {v1, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->getSecureStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 7656
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_be

    .line 7658
    :cond_ba
    invoke-static {v2}, Lcom/android/server/wifi/util/StringUtil;->generateRandomString(I)Ljava/lang/String;

    move-result-object v1

    .line 7660
    :goto_be
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;)V

    .line 7661
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmLastDefaultDeviceNameGeneratingTimeMillis(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;J)V

    .line 7662
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "the default device name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 7663
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPinOrPassphraseFromSavedPeerConfig()Ljava/lang/String;
    .registers 1

    .line 7164
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 7165
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 7167
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method private handleGroupCreationFailure(I)V
    .registers 6

    .line 7866
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 7869
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pGroupIdle(Ljava/lang/String;I)Z

    .line 7870
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pGroupRemove(Ljava/lang/String;)Z

    .line 7872
    :cond_23
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->resetP2pGroupInformationAndNotifyGroupCreationFailure(I)V

    .line 7876
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->remove(Landroid/net/wifi/p2p/WifiP2pDeviceList;)Z

    move-result p1

    .line 7877
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v3, v3, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 7878
    invoke-virtual {v0, v3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->remove(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    if-eqz v0, :cond_46

    move p1, v2

    :cond_46
    if-eqz p1, :cond_4b

    .line 7882
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendPeersChangedBroadcast()V

    .line 7885
    :cond_4b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->clear()Z

    .line 7886
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->invalidate()V

    .line 7888
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 7889
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_INTERNAL_MESSAGE"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 7890
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 7891
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    iput v2, v0, Landroid/os/Message;->sendingUid:I

    const v2, 0x22001

    .line 7892
    iput v2, v0, Landroid/os/Message;->what:I

    .line 7893
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7894
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    .line 7896
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendDisconnectWifiRequest(Z)V

    return-void
.end method

.method private handleGroupRemoved()V
    .registers 7

    .line 7900
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;->isGroupOwner()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3b

    .line 7905
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "stop IpClient"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 7906
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mstopIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    .line 7908
    :try_start_1b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/NetdWrapper;->removeInterfaceFromLocalNetwork(Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_28} :catch_29

    goto :goto_3b

    :catch_29
    move-exception v0

    .line 7910
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to remove iface from local network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 7915
    :goto_3b
    :try_start_3b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/NetdWrapper;->clearInterfaceAddresses(Ljava/lang/String;)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_48} :catch_49

    goto :goto_5b

    :catch_49
    move-exception v0

    .line 7917
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to clear addresses "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 7922
    :goto_5b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pGroupIdle(Ljava/lang/String;I)Z

    .line 7923
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFlush()Z

    .line 7928
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v2

    :cond_7f
    :goto_7f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_96

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 7929
    iget-object v5, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {v5, v3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->remove(Landroid/net/wifi/p2p/WifiP2pDevice;)Z

    move-result v3

    if-eqz v3, :cond_7f

    move v1, v4

    goto :goto_7f

    .line 7931
    :cond_96
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v3}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->remove(Landroid/net/wifi/p2p/WifiP2pDevice;)Z

    move-result v0

    if-eqz v0, :cond_a5

    move v1, v4

    .line 7932
    :cond_a5
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {v0, v3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->remove(Landroid/net/wifi/p2p/WifiP2pDeviceList;)Z

    move-result v0

    if-eqz v0, :cond_b0

    goto :goto_b1

    :cond_b0
    move v4, v1

    :goto_b1
    if-eqz v4, :cond_b6

    .line 7934
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendPeersChangedBroadcast()V

    :cond_b6
    const/4 v0, 0x0

    .line 7937
    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 7938
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeersLostDuringConnection:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->clear()Z

    .line 7939
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->invalidate()V

    .line 7941
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendDisconnectWifiRequest(Z)V

    return-void
.end method

.method private handleProvDiscFailure(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;Z)Z
    .registers 5

    .line 7834
    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 7835
    :cond_c
    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    return v1

    .line 7840
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    const/4 v0, 0x0

    if-eqz p1, :cond_25

    .line 7841
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    .line 7842
    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 7844
    :cond_25
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_2e

    .line 7845
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 7846
    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    :cond_2e
    if-eqz p2, :cond_35

    .line 7849
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pConfig;->invalidate()V

    :cond_35
    const/4 p0, 0x1

    return p0
.end method

.method private handleSetConnectionResult(Landroid/os/Message;I)Z
    .registers 7

    .line 8866
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResultCommon(Landroid/os/Message;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 8868
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handle connection result from the approver, result= "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8871
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v3, v0, :cond_28

    .line 8872
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromPeer()V

    .line 8873
    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationReceived(I)V

    return v2

    :cond_28
    const/4 v3, 0x3

    if-eq v3, v0, :cond_35

    .line 8875
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    const/4 v0, 0x4

    .line 8877
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_53

    :cond_35
    if-nez p2, :cond_53

    .line 8882
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromPeer()V

    .line 8883
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p1

    if-eqz p1, :cond_46

    .line 8884
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyP2pProvDiscShowPinOrPasswordRequestForV2Connection()V

    goto :goto_52

    .line 8886
    :cond_46
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object p2, p2, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    const/4 v0, 0x0

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, p2, v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyP2pProvDiscShowPinRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_52
    return v2

    .line 8892
    :cond_53
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-nez v0, :cond_a1

    if-nez p2, :cond_6e

    .line 8893
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v0, v0, Landroid/net/wifi/WpsInfo;->setup:I

    if-eq v2, v0, :cond_67

    .line 8896
    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodDisplayPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p2

    if-eqz p2, :cond_6e

    :cond_67
    const p1, 0x23007

    .line 8898
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    goto :goto_a9

    .line 8900
    :cond_6e
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 8902
    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PIN_OR_PASSWORD"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 8904
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9a

    .line 8905
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodKeypadPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p2

    .line 8909
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    if-eqz p2, :cond_96

    .line 8906
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p2

    .line 8907
    invoke-virtual {p2, p1}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->setPairingBootstrappingPassword(Ljava/lang/String;)V

    goto :goto_9a

    .line 8909
    :cond_96
    iget-object p2, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iput-object p1, p2, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    :cond_9a
    :goto_9a
    const p1, 0x23002

    .line 8912
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    goto :goto_a9

    :cond_a1
    if-ne v2, v0, :cond_ad

    const p1, 0x23003

    .line 8915
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 8921
    :goto_a9
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromPeer()V

    return v2

    .line 8917
    :cond_ad
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid connection result: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", config: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private handleSetConnectionResultCommon(Landroid/os/Message;)Z
    .registers 6

    .line 8829
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 8830
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/MacAddress;

    .line 8832
    const-string v2, "android.net.wifi.p2p.CALLING_BINDER"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 8833
    const-string v2, "SET_CONNECTION_REQUEST_RESULT"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkExternalApproverCaller(Landroid/os/Message;Landroid/os/IBinder;Landroid/net/MacAddress;Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_22

    return v2

    .line 8838
    :cond_22
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_32

    .line 8839
    const-string p1, "Saved peer address is empty"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    return v2

    .line 8843
    :cond_32
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_52

    .line 8844
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Saved peer address is different from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    return v2

    .line 8848
    :cond_52
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/os/IBinder;Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object p1

    if-nez p1, :cond_80

    .line 8850
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "No approver found for "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " check the wildcard address approver."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8852
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object p1

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/os/IBinder;Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object p1

    :cond_80
    if-nez p1, :cond_83

    return v2

    .line 8855
    :cond_83
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getKey()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_93

    .line 8856
    const-string p1, "Ignore connection result from a client which is different from the existing approver."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v2

    :cond_93
    const/4 p0, 0x1

    return p0
.end method

.method private handleSetConnectionResultForInvitationSent(Landroid/os/Message;)Z
    .registers 5

    .line 8926
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResultCommon(Landroid/os/Message;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 8928
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handle connection result for pin from the approver, result= "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 8931
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_31

    .line 8932
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromPeer()V

    .line 8933
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object v0, v0, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    const/4 v1, 0x0

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 8937
    :cond_31
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid connection result: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private handleSetConnectionResultForV2ConnectionInvitationSent(Landroid/os/Message;)Z
    .registers 5

    .line 8943
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->handleSetConnectionResultCommon(Landroid/os/Message;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 8947
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 8951
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handle connection result for P2P V2 Display pin/passphrase from the approver, result= "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 8955
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-eq v0, v2, :cond_33

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    const/4 v0, 0x4

    .line 8957
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_43

    :cond_33
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 8960
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForBootstrappingMethodDisplayPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 8961
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->detachExternalApproverFromPeer()V

    .line 8962
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSentForV2Connection()V

    const/4 p0, 0x1

    return p0

    .line 8965
    :cond_43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid connection result: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", config: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private initializeP2pSettings()V
    .registers 4

    .line 7790
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getPersistedDeviceName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 7791
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080011

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;

    .line 7794
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setDeviceName(Ljava/lang/String;)Z

    .line 7796
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generateP2pSsidPostfix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pSsidPostfix(Ljava/lang/String;)Z

    .line 7797
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pDeviceType(Ljava/lang/String;)Z

    .line 7800
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    const-string v1, "virtual_push_button physical_display keypad"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setConfigMethods(Ljava/lang/String;)Z

    .line 7802
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pGetDeviceAddress()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 7803
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isP2pMacRandomizationSupported()Z

    move-result v0

    if-nez v0, :cond_98

    .line 7804
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    :cond_98
    const/4 v0, 0x3

    .line 7806
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateThisDevice(I)V

    .line 7807
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFlush()Z

    .line 7808
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServiceFlush()Z

    .line 7809
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 7810
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->invalidate()V

    .line 7812
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    if-eqz v0, :cond_d2

    .line 7813
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWfdInfo(Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z

    .line 7816
    :cond_d2
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRELOAD()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updatePersistentNetworks(Z)V

    .line 7818
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->configureEapolIpAddressAllocationParamsIfEnabled()V

    .line 7820
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->enableVerboseLogging(Z)V

    .line 7821
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_116

    .line 7822
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initialized p2p settings - DeviceAddress: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_116
    return-void
.end method

.method private isConfigForBootstrappingMethodDisplayPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_1e

    .line 6954
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_1e

    .line 6955
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_1e

    .line 6957
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result p0

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1c

    const/4 p1, 0x4

    if-ne p0, p1, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigForBootstrappingMethodKeypadPinOrPassphrase(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_20

    .line 6980
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_20

    .line 6981
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 6983
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result p0

    const/16 p1, 0x8

    if-eq p0, p1, :cond_1e

    const/16 p1, 0x10

    if-ne p0, p1, :cond_20

    :cond_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigForBootstrappingMethodOpportunistic(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_1a

    .line 6933
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 6934
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_1a

    .line 6935
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_1a

    return p1

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigForBootstrappingMethodOutOfBand(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_1c

    .line 7005
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_1c

    .line 7006
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 7007
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result p0

    const/16 p1, 0x20

    if-ne p0, p1, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigForGroupOwnerV2(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_10

    .line 6868
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 6869
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getGroupOwnerVersion()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_10

    return p1

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    if-eqz p1, :cond_10

    .line 6883
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 6884
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigInvalid(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    .line 6813
    :cond_4
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    return v0

    .line 6814
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    if-nez p0, :cond_18

    return v0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private isConfigValidAsGroup(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 6841
    :cond_4
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    return v0

    .line 6842
    :cond_d
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->networkName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isValidNetworkName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    iget-object p0, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->passphrase:Ljava/lang/String;

    .line 6843
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1f

    const/4 p0, 0x1

    return p0

    :cond_1f
    return v0
.end method

.method private isFeatureSupported(J)Z
    .registers 5

    .line 8971
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->getSupportedFeatures()J

    move-result-wide v0

    and-long/2addr v0, p1

    cmp-long p0, v0, p1

    if-nez p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private isPackageExisted(Ljava/lang/String;)Z
    .registers 3

    .line 6264
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x80

    .line 6266
    :try_start_c
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_f} :catch_11

    const/4 p0, 0x1

    return p0

    :catch_11
    const/4 p0, 0x0

    return p0
.end method

.method private isPeerAuthorizing(Ljava/lang/String;)Z
    .registers 8

    .line 8987
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmPeerAuthorizingTimestamp(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    const/4 v0, 0x0

    if-nez p1, :cond_10

    return v0

    .line 8990
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050073

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 8992
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    int-to-long v4, v1

    add-long/2addr p0, v4

    cmp-long p0, v2, p0

    if-lez p0, :cond_36

    return v0

    :cond_36
    const/4 p0, 0x1

    return p0
.end method

.method private isPendingFactoryReset()Z
    .registers 2

    .line 8534
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private isPlatformOrTargetSdkLessThanT(Ljava/lang/String;I)Z
    .registers 4

    .line 6224
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 6227
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p0

    const/16 v0, 0x21

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private isValidNetworkName(Ljava/lang/String;)Z
    .registers 4

    .line 6825
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    return v0

    .line 6827
    :cond_8
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 6828
    array-length p1, p0

    const/16 v1, 0x9

    if-ge p1, v1, :cond_14

    return v0

    .line 6829
    :cond_14
    array-length p0, p0

    const/16 p1, 0x20

    if-gt p0, p1, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v0
.end method

.method private isWifiDirect2Enabled()Z
    .registers 3

    .line 6852
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_15

    const-wide/16 v0, 0x10

    .line 6853
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isFeatureSupported(J)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$detachExternalApproverFromClient$18(Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V
    .registers 5

    .line 8801
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Detach the approver "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8803
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x3

    .line 8805
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object p1

    const v2, 0x22068

    .line 8802
    invoke-direct {p0, v0, v2, v1, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$new$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 1631
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->enableVerboseLogging(Z)V

    return-void
.end method

.method private synthetic lambda$showInvitationReceivedDialogPreT$6(Landroid/net/wifi/WpsInfo;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 6605
    iget p1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    const/4 p3, 0x2

    if-ne p1, p3, :cond_13

    .line 6606
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    .line 6608
    :cond_13
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_38

    .line 6609
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " accept invitation "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_38
    const p1, 0x23002

    .line 6611
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private synthetic lambda$showInvitationReceivedDialogPreT$7(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 6614
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_20

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ignore connect"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_20
    const p1, 0x23003

    .line 6615
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private synthetic lambda$showInvitationReceivedDialogPreT$8(Landroid/content/DialogInterface;)V
    .registers 3

    .line 6618
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_20

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ignore connect"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_20
    const p1, 0x23003

    .line 6619
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private synthetic lambda$showInvitationReceivedDialogPreT$9(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/16 p3, 0xa4

    if-ne p2, p3, :cond_f

    const p2, 0x23002

    .line 6642
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 6643
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$showP2pProvDiscShowPinRequestDialogPreT$3(Landroid/content/DialogInterface;I)V
    .registers 3

    const p1, 0x23007

    .line 6487
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private static synthetic lambda$updateVendorElements$12(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 2

    .line 8583
    iget p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v0, 0xdd

    if-eq p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic lambda$updateVendorElements$14(Landroid/net/wifi/ScanResult$InformationElement;)I
    .registers 1

    .line 8595
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method private static synthetic lambda$updateVendorElements$15(Landroid/net/wifi/ScanResult$InformationElement;)I
    .registers 1

    .line 8599
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    return p0
.end method

.method private logSmMessage(Ljava/lang/String;Landroid/os/Message;)V
    .registers 4

    .line 1933
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1934
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " cmd = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p2, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1935
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1934
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method private logSmStateName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1940
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1941
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "State: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1942
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    .line 1943
    const-string p1, " (target: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1945
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_2c
    return-void
.end method

.method private maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;I)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7244
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkLocalMacAddressPermission(I)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 7247
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-object p0

    .line 7249
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 7250
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Uid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not have local mac address permission"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiP2pService"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7252
    :cond_36
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    return-object p0
.end method

.method private maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;I)Landroid/net/wifi/p2p/WifiP2pGroup;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7270
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkLocalMacAddressPermission(I)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 7273
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-object p0

    .line 7275
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 7276
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Uid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not have local mac address permission"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiP2pService"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7278
    :cond_36
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;)Landroid/net/wifi/p2p/WifiP2pGroup;

    move-result-object p0

    return-object p0
.end method

.method private maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroupList;I)Landroid/net/wifi/p2p/WifiP2pGroupList;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 7296
    :cond_4
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pGroupList;-><init>()V

    .line 7297
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getGroupList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 7298
    invoke-direct {p0, v1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->maybeEraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pGroup;I)Landroid/net/wifi/p2p/WifiP2pGroup;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->add(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    goto :goto_11

    :cond_25
    return-object v0
.end method

.method private needsActiveP2p(I)Z
    .registers 4

    const v0, 0x22000

    const/4 v1, 0x0

    if-ge p1, v0, :cond_7

    return v1

    :cond_7
    const v0, 0x23000

    if-lt p1, v0, :cond_d

    return v1

    :cond_d
    sparse-switch p1, :sswitch_data_30

    goto :goto_2c

    .line 2159
    :sswitch_11
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isP2pMacRandomizationSupported()Z

    move-result p1

    if-nez p1, :cond_2c

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p0

    iget-object p0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 2160
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2c

    return v1

    :cond_2c
    :goto_2c
    const/4 p0, 0x1

    return p0

    :sswitch_2e
    return v1

    nop

    :sswitch_data_30
    .sparse-switch
        0x22004 -> :sswitch_2e
        0x2200a -> :sswitch_2e
        0x22010 -> :sswitch_2e
        0x22013 -> :sswitch_2e
        0x22015 -> :sswitch_2e
        0x22017 -> :sswitch_2e
        0x2201f -> :sswitch_2e
        0x22022 -> :sswitch_2e
        0x22028 -> :sswitch_2e
        0x2202b -> :sswitch_2e
        0x22033 -> :sswitch_2e
        0x2203b -> :sswitch_2e
        0x22044 -> :sswitch_2e
        0x2205a -> :sswitch_2e
        0x2205c -> :sswitch_2e
        0x2205e -> :sswitch_2e
        0x22060 -> :sswitch_2e
        0x22061 -> :sswitch_11
        0x22063 -> :sswitch_2e
        0x22066 -> :sswitch_2e
        0x2206b -> :sswitch_2e
        0x2206e -> :sswitch_2e
        0x22071 -> :sswitch_2e
        0x22074 -> :sswitch_2e
    .end sparse-switch
.end method

.method private notifyInvitationReceived(I)V
    .registers 6

    .line 6752
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 6753
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 6752
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    if-nez v0, :cond_3a

    .line 6755
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No approver found for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " check the wildcard address approver."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6757
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    :cond_3a
    if-eqz v0, :cond_87

    .line 6760
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received Invitation request - Send request "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to the approver "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6762
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 6763
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v3, v3, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 6764
    invoke-virtual {v2, v3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    .line 6763
    const-string v3, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DEVICE"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6765
    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6766
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object v0

    const v2, 0x22069

    invoke-direct {p0, v0, v2, p1, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V

    return-void

    .line 6771
    :cond_87
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-nez p1, :cond_91

    .line 6772
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showInvitationReceivedDialogPreT()V

    return-void

    .line 6774
    :cond_91
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showInvitationReceivedDialog()V

    return-void
.end method

.method private notifyInvitationSent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 6435
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    invoke-static {p3}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    if-nez v0, :cond_32

    .line 6437
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No approver found for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " check the wildcard address approver."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6439
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    :cond_32
    if-eqz v0, :cond_81

    .line 6442
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Received invitation - Send WPS PIN or WFD R2 PIN/Password event to the approver "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6444
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 6445
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    .line 6446
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object v2

    .line 6445
    invoke-virtual {p3, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6449
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5b

    goto :goto_6c

    .line 6453
    :cond_5b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 6454
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkExternalApproverCallerTargetSdkNewerThanB(Landroid/os/Message;)Z

    move-result p1

    if-eqz p1, :cond_6b

    const/4 v2, 0x2

    :cond_6b
    move-object p1, p2

    .line 6458
    :goto_6c
    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CREDENTIAL_TYPE"

    invoke-virtual {p3, p2, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6459
    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PIN_OR_PASSWORD"

    invoke-virtual {p3, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6460
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object p1

    const p2, 0x2206a

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;ILjava/lang/Object;)V

    return-void

    .line 6464
    :cond_81
    invoke-direct {p0, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 6465
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_8f

    .line 6466
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showInvitationSentDialogPreT(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6468
    :cond_8f
    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showInvitationSentDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private notifyInvitationSentForV2Connection()V
    .registers 6

    .line 6409
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 6410
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    if-nez v0, :cond_21

    .line 6412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Can\'t show PIN/Password - Pairing config is null!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void

    .line 6415
    :cond_21
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v1

    .line 6418
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2e

    goto :goto_34

    :cond_2e
    const/4 v2, 0x4

    if-ne v0, v2, :cond_3c

    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    .line 6430
    :goto_34
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v1, v3, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6426
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Can\'t show PIN/Password for bootstrapping method: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private notifyP2pProvDiscShowPinOrPasswordRequestForV2Connection()V
    .registers 6

    .line 6531
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 6532
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    if-nez v0, :cond_21

    .line 6534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Can\'t show PIN/Password display request - Pairing config is null!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void

    .line 6538
    :cond_21
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v1

    .line 6541
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2e

    goto :goto_34

    :cond_2e
    const/4 v2, 0x4

    if-ne v0, v2, :cond_3c

    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    .line 6553
    :goto_34
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v1, v3, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyP2pProvDiscShowPinRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6549
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Can\'t show PIN/Password display request for bootstrapping method: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private notifyP2pProvDiscShowPinRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 6559
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    .line 6560
    invoke-static {p3}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 6559
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    if-nez v0, :cond_32

    .line 6562
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No approver found for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " check the wildcard address approver."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6564
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;

    move-result-object v0

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    move-result-object v0

    :cond_32
    if-eqz v0, :cond_78

    .line 6567
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Received provision discovery request - Send request from "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p2, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " to the approver "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6569
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 6570
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object p3, p3, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 6571
    invoke-virtual {p2, p3}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p2

    .line 6570
    const-string p3, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DEVICE"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6572
    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6573
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getMessage()Landroid/os/Message;

    move-result-object p2

    const p3, 0x22069

    const/4 v0, 0x0

    invoke-direct {p0, p2, p3, v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V

    return-void

    .line 6579
    :cond_78
    invoke-direct {p0, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 6580
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_86

    .line 6581
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showP2pProvDiscShowPinRequestDialogPreT(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6583
    :cond_86
    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->showP2pProvDiscShowPinRequestDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private obtainMessage(Landroid/os/Message;)Landroid/os/Message;
    .registers 2

    .line 7993
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    .line 7994
    iget p1, p1, Landroid/os/Message;->arg2:I

    iput p1, p0, Landroid/os/Message;->arg2:I

    return-object p0
.end method

.method private onUserRestrictionsChanged()V
    .registers 4

    .line 1657
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmUserManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserManager;->getUserRestrictions()Landroid/os/Bundle;

    move-result-object v0

    .line 1658
    const-string v1, "no_wifi_direct"

    .line 1659
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1661
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v1

    if-eq v0, v1, :cond_2f

    if-eqz v0, :cond_27

    .line 1663
    const-string v1, "WifiP2pService"

    const-string v2, "Disable P2P: DISALLOW_WIFI_DIRECT set"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v1, 0x23011

    .line 1664
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 1666
    :cond_27
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 1667
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkAndSendP2pStateChangedBroadcast()V

    :cond_2f
    return-void
.end method

.method private p2pConnectWithPinDisplay(Landroid/net/wifi/p2p/WifiP2pConfig;I)V
    .registers 5

    .line 7308
    const-string v0, "WifiP2pService"

    if-nez p1, :cond_a

    .line 7309
    const-string p0, "Illegal argument(s)"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7312
    :cond_a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->fetchCurrentDeviceDetails(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    if-nez v1, :cond_16

    .line 7314
    const-string p0, "Invalid device"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7317
    :cond_16
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->selectGroupOwnerIntentIfNecessary(Landroid/net/wifi/p2p/WifiP2pConfig;)I

    move-result v0

    iput v0, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3a

    .line 7320
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->isJoinExistingGroup()Z

    move-result p2

    if-eqz p2, :cond_26

    goto :goto_3a

    .line 7326
    :cond_26
    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pDevice;->isGroupOwner()Z

    move-result p2

    if-eqz p2, :cond_31

    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetJOIN_GROUP()Ljava/lang/Boolean;

    move-result-object p2

    goto :goto_35

    :cond_31
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetFORM_GROUP()Ljava/lang/Boolean;

    move-result-object p2

    :goto_35
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_42

    .line 7324
    :cond_3a
    :goto_3a
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetJOIN_GROUP()Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 7329
    :goto_42
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pConnect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;

    move-result-object p2

    .line 7332
    :try_start_4c
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v0, v0, Landroid/net/wifi/WpsInfo;->setup:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_64

    .line 7333
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 7334
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iput-object p2, v0, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    .line 7335
    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->notifyInvitationSent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_64
    .catch Ljava/lang/NumberFormatException; {:try_start_4c .. :try_end_64} :catch_64

    :catch_64
    :cond_64
    return-void
.end method

.method private p2pFind(I)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 8609
    invoke-direct {p0, v0, v0, p1, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->p2pFind(IIILandroid/net/wifi/p2p/WifiP2pDiscoveryConfig;)Z

    move-result p0

    return p0
.end method

.method private p2pFind(IIILandroid/net/wifi/p2p/WifiP2pDiscoveryConfig;)Z
    .registers 8

    const-wide/16 v0, 0x1

    .line 8616
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isFeatureSupported(J)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 8617
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 8618
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda7;-><init>(Ljava/util/Set;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 8619
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setVendorElements(Ljava/util/Set;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 8620
    const-string v0, "WifiP2pService"

    const-string v1, "cannot set vendor elements to the native service."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8622
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->removeVendorElements()Z

    :cond_37
    if-nez p1, :cond_44

    .line 8626
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFind(I)Z

    move-result p0

    return p0

    :cond_44
    const/4 v0, 0x1

    if-ne p1, v0, :cond_54

    if-nez p2, :cond_54

    .line 8629
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFind(III)Z

    move-result p0

    return p0

    :cond_54
    const/4 v0, 0x2

    if-ne p1, v0, :cond_64

    if-eqz p2, :cond_64

    .line 8632
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFind(III)Z

    move-result p0

    return p0

    :cond_64
    const/4 p2, 0x3

    if-ne p1, p2, :cond_74

    if-eqz p4, :cond_74

    .line 8635
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p4, p3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pFindWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z

    move-result p0

    return p0

    :cond_74
    const/4 p0, 0x0

    return p0
.end method

.method private processGasFrameBasedServiceDiscoveryRequestMessage(Landroid/os/Message;)V
    .registers 4

    .line 8012
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateSupplicantGasFrameBasedServiceRequest()Z

    move-result v0

    const v1, 0x2202f

    if-nez v0, :cond_e

    const/4 v0, 0x3

    .line 8013
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    :cond_e
    const/16 v0, 0x78

    .line 8017
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->p2pFind(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 v0, 0x1

    .line 8018
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pDiscoveryChangedBroadcast(Z)V

    .line 8019
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->incrementServiceScans()V

    const v0, 0x22030

    .line 8020
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;I)V

    return-void

    :cond_2a
    const/4 v0, 0x0

    .line 8022
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void
.end method

.method private processProvisionDiscoveryRequestForV2ConnectionOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z
    .registers 6

    .line 7107
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 7110
    :cond_8
    const-string v0, "WifiP2pService"

    if-nez p1, :cond_12

    .line 7111
    const-string p0, "provDisc is null"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7114
    :cond_12
    iget-object v2, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    if-nez v2, :cond_1c

    .line 7116
    const-string p1, "Device entry is null"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7119
    :cond_1c
    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 7120
    const-string p1, "Device address is empty"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7124
    :cond_2a
    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isPeerAuthorizing(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 7125
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Ignore duplicate provision discovery request from "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7129
    :cond_46
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->createPeerConfigForV2ConnectionRequest(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z

    move-result p1

    if-eqz p1, :cond_69

    .line 7130
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmPeerAuthorizingTimestamp(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object p0

    .line 7131
    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 7130
    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_69
    return v1
.end method

.method private processProvisionDiscoveryRequestForV2ConnectionOnP2pDevice(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z
    .registers 5

    .line 7077
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-nez p1, :cond_12

    .line 7081
    const-string p0, "WifiP2pService"

    const-string p1, "provDisc is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7084
    :cond_12
    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    if-nez v0, :cond_1c

    .line 7086
    const-string p1, "Device entry is null"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7089
    :cond_1c
    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 7090
    const-string p1, "Device address is empty"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7093
    :cond_2a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->createPeerConfigForV2ConnectionRequest(Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 7094
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->updateStatus(Ljava/lang/String;I)V

    .line 7095
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendPeersChangedBroadcast()V

    .line 7096
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmAutonomousGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 7097
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmJoinExistingGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    return v2

    :cond_48
    return v1
.end method

.method private processUsdFrameBasedServiceDiscoveryRequestMessage(Landroid/os/Message;)V
    .registers 11

    .line 8031
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiDirect2Enabled()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WifiP2pService"

    const v3, 0x2202f

    if-nez v0, :cond_15

    .line 8032
    const-string v0, "Wi-Fi Direct R2 is not supported"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8033
    invoke-direct {p0, p1, v3, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    .line 8037
    :cond_15
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 8038
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    .line 8039
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    if-eqz v0, :cond_c0

    if-nez v4, :cond_27

    goto/16 :goto_c0

    .line 8046
    :cond_27
    const-string v5, "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_SERVICE_DISCOVERY_CONFIG"

    .line 8047
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;

    if-nez v4, :cond_3a

    .line 8050
    const-string v0, "Service discovery config null!"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8051
    invoke-direct {p0, p1, v3, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    .line 8056
    :cond_3a
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object v0

    const/4 v5, 0x3

    if-nez v0, :cond_4a

    .line 8058
    const-string v0, "Client doesn\'t exist"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8059
    invoke-direct {p0, p1, v3, v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    .line 8064
    :cond_4a
    iget-object v6, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->isValid()Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_76

    iget-object v6, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getServiceDiscoveryType()I

    move-result v6

    if-ne v6, v7, :cond_76

    .line 8067
    iget-object v6, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v6

    iget-object v8, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v8}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getSessionIdInt()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopUsdBasedServiceDiscovery(I)V

    .line 8072
    :cond_76
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    .line 8073
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    .line 8074
    invoke-virtual {v0}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v5

    const/16 v6, 0x78

    .line 8073
    invoke-virtual {v2, v5, v4, v6}, Lcom/android/server/wifi/p2p/WifiP2pNative;->startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I

    move-result v2

    if-lez v2, :cond_b3

    .line 8077
    invoke-virtual {v0, v2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->setUsdSessionId(I)V

    .line 8078
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object v0

    invoke-virtual {v0, v7, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->update(II)V

    const/4 v0, 0x1

    .line 8080
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pDiscoveryChangedBroadcast(Z)V

    const v0, 0x22030

    .line 8081
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;I)V

    return-void

    .line 8083
    :cond_b3
    invoke-direct {p0, p1, v3, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    .line 8089
    :cond_b7
    const-string v0, "No service requests added"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8090
    invoke-direct {p0, p1, v3, v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void

    .line 8041
    :cond_c0
    :goto_c0
    const-string v0, "Illegal argument(s)"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8042
    invoke-direct {p0, p1, v3, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->replyToMessage(Landroid/os/Message;II)V

    return-void
.end method

.method private reinvokePersistentGroup(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Z
    .registers 9

    .line 7406
    const-string v0, "WifiP2pService"

    const/4 v1, 0x0

    if-nez p1, :cond_b

    .line 7407
    const-string p0, "Illegal argument(s)"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7410
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 7411
    const-string p0, "config is for V2 group. Should call reinvokePersistentV2Group()"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7414
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->fetchCurrentDeviceDetails(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    if-nez v2, :cond_23

    .line 7416
    const-string p0, "Invalid device"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7422
    :cond_23
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isGroupOwner()Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_35

    if-nez p2, :cond_35

    .line 7423
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->isJoinExistingGroup()Z

    move-result p2

    if-eqz p2, :cond_33

    goto :goto_35

    :cond_33
    move p2, v1

    goto :goto_36

    :cond_35
    :goto_35
    move p2, v3

    .line 7424
    :goto_36
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v4, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pGetSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7425
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v4

    if-eqz v4, :cond_63

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "target ssid is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " join:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_63
    if-eqz p2, :cond_7a

    .line 7427
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isGroupLimit()Z

    move-result v4

    if-eqz v4, :cond_7a

    .line 7428
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_78

    const-string p2, "target device reaches group limit."

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_78
    move p2, v1

    goto :goto_a7

    :cond_7a
    if-eqz p2, :cond_a7

    .line 7434
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    iget-object v5, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v4, v5, v0}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getNetworkId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_91

    .line 7438
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, v4, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pGroupAdd(IZ)Z

    move-result p0

    return p0

    .line 7440
    :cond_91
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "The Network: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not found in the persistent group list"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    :cond_a7
    :goto_a7
    if-nez p2, :cond_b5

    .line 7444
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isDeviceLimit()Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 7445
    const-string p1, "target device reaches the device limit."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    :cond_b5
    if-nez p2, :cond_12d

    .line 7449
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isInvitationCapable()Z

    move-result p2

    if-eqz p2, :cond_12d

    .line 7451
    iget p2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    if-ltz p2, :cond_d6

    .line 7452
    iget-object p2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    iget v4, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    invoke-virtual {v0, v4}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getOwnerAddr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d4

    .line 7453
    iget p2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    goto :goto_de

    :cond_d4
    const/4 p2, -0x2

    goto :goto_de

    .line 7456
    :cond_d6
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    iget-object v0, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getNetworkId(Ljava/lang/String;)I

    move-result p2

    :goto_de
    if-gez p2, :cond_e6

    .line 7459
    iget-object p2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getNetworkIdFromClientList(Ljava/lang/String;)I

    move-result p2

    .line 7461
    :cond_e6
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_109

    .line 7462
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "netId related with "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_109
    if-ltz p2, :cond_12d

    .line 7466
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    const/4 v4, -0x1

    invoke-virtual {v0, p2, v2, v4}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pReinvoke(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_11d

    .line 7469
    iput p2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    return v3

    .line 7472
    :cond_11d
    const-string p1, "p2pReinvoke() failed, update networks"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 7473
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRELOAD()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updatePersistentNetworks(Z)V

    :cond_12d
    return v1
.end method

.method private reinvokePersistentV2Group(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 7

    .line 7349
    const-string v0, "WifiP2pService"

    const/4 v1, 0x0

    if-nez p1, :cond_b

    .line 7350
    const-string p0, "config is null for p2pReinvoke() of V2 group"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7354
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 7355
    const-string p0, "config is not for p2pReinvoke() of V2 group"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7358
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->fetchCurrentDeviceDetails(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    if-nez v2, :cond_23

    .line 7360
    const-string p0, "Invalid device for p2pReinvoke() of V2 group"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7363
    :cond_23
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isInvitationCapable()Z

    move-result v3

    if-nez v3, :cond_2f

    .line 7364
    const-string p0, "Device is not invitation capable for p2pReinvoke() of V2 group"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7367
    :cond_2f
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isGroupOwner()Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_3f

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->isJoinExistingGroup()Z

    move-result p1

    if-eqz p1, :cond_3d

    goto :goto_3f

    :cond_3d
    move p1, v1

    goto :goto_40

    :cond_3f
    :goto_3f
    move p1, v3

    :goto_40
    if-eqz p1, :cond_56

    .line 7368
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isGroupLimit()Z

    move-result v0

    if-eqz v0, :cond_56

    .line 7369
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_55

    const-string p1, "target V2 supported device reaches group limit"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_55
    move p1, v1

    :cond_56
    if-nez p1, :cond_64

    .line 7374
    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;->isDeviceLimit()Z

    move-result p1

    if-eqz p1, :cond_64

    .line 7375
    const-string p1, "target V2 supported device reaches the device limit"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7379
    :cond_64
    iget-object p1, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->dirInfo:Landroid/net/wifi/p2p/WifiP2pDirInfo;

    if-nez p1, :cond_69

    return v1

    .line 7383
    :cond_69
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I

    move-result p1

    .line 7391
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    if-gez p1, :cond_83

    .line 7385
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_82

    .line 7386
    const-string p1, "target V2 supported device is not paired before"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_82
    return v1

    .line 7391
    :cond_83
    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    const/4 v4, -0x1

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v4, v2, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pReinvoke(ILjava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_91

    return v3

    .line 7395
    :cond_91
    const-string p1, "p2pReinvoke() of V2 group failed"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1
.end method

.method private removeClientFromList(ILjava/lang/String;Z)Z
    .registers 13

    .line 7529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7530
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientList(I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_27

    .line 7533
    array-length v4, v1

    move v5, v3

    move v6, v5

    :goto_10
    if-ge v5, v4, :cond_28

    aget-object v7, v1, v5

    .line 7534
    invoke-virtual {v7, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_23

    .line 7535
    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7536
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_24

    :cond_23
    move v6, v2

    :goto_24
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_27
    move v6, v3

    .line 7542
    :cond_28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_4e

    if-eqz p3, :cond_4e

    .line 7544
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_3d

    const-string p2, "Remove unknown network"

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 7545
    :cond_3d
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p2, p1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->remove(I)V

    .line 7546
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->updatePersistentGroup(Landroid/net/wifi/p2p/WifiP2pGroupList;)V

    return v2

    :cond_4e
    if-nez v6, :cond_51

    return v3

    .line 7555
    :cond_51
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_6a

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Modified client list: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 7556
    :cond_6a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_75

    .line 7557
    const-string p2, "\"\""

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7559
    :cond_75
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pClientList(ILjava/lang/String;)Z

    .line 7560
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->saveConfig()Z

    return v2
.end method

.method private removeLocalService(Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V
    .registers 6

    if-eqz p1, :cond_5b

    if-nez p2, :cond_5

    goto :goto_5b

    :cond_5
    const/4 v0, 0x0

    .line 8343
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object p1

    if-nez p1, :cond_d

    goto :goto_49

    .line 8348
    :cond_d
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 8349
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;

    .line 8350
    invoke-virtual {p2, v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 8351
    invoke-virtual {v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getUsdSessionId()I

    move-result v0

    if-lez v0, :cond_42

    .line 8353
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopUsdBasedServiceAdvertisement(I)V

    .line 8355
    :cond_42
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_49
    :goto_49
    return-void

    .line 8360
    :cond_4a
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServiceDel(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    .line 8361
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void

    .line 8339
    :cond_5b
    :goto_5b
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal arguments"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removeServiceRequest(Landroid/os/Messenger;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V
    .registers 6

    if-eqz p1, :cond_8d

    if-nez p2, :cond_6

    goto/16 :goto_8d

    :cond_6
    const/4 v0, 0x0

    .line 8201
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getClientInfo(Landroid/os/Messenger;Z)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    move-result-object p1

    if-nez p1, :cond_f

    goto/16 :goto_8c

    .line 8209
    :cond_f
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v1

    if-eqz v1, :cond_4c

    invoke-virtual {p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 8210
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    .line 8211
    invoke-virtual {p2, v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 8212
    invoke-virtual {v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getUsdSessionId()I

    move-result p2

    if-lez p2, :cond_44

    .line 8214
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopUsdBasedServiceDiscovery(I)V

    .line 8216
    :cond_44
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6b

    .line 8222
    :cond_4c
    :goto_4c
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_8c

    .line 8223
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 8225
    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->removeAt(I)V

    .line 8233
    :goto_6b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->isValid()Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p1

    .line 8234
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->getServiceDiscoveryType()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_85

    goto :goto_8c

    .line 8239
    :cond_85
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->updateSupplicantGasFrameBasedServiceRequest()Z

    return-void

    :cond_89
    add-int/lit8 v0, v0, 0x1

    goto :goto_4c

    :cond_8c
    :goto_8c
    return-void

    .line 8197
    :cond_8d
    :goto_8d
    const-string p0, "WifiP2pService"

    const-string p1, "Illegal argument(s)"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private replyToMessage(Landroid/os/Message;I)V
    .registers 4

    .line 7959
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_5

    return-void

    .line 7960
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->obtainMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 7961
    iput p2, v0, Landroid/os/Message;->what:I

    .line 7962
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmReplyChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->replyToMessage(Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method private replyToMessage(Landroid/os/Message;II)V
    .registers 5

    .line 7966
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_5

    return-void

    .line 7967
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->obtainMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 7968
    iput p2, v0, Landroid/os/Message;->what:I

    .line 7969
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 7970
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmReplyChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->replyToMessage(Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method private replyToMessage(Landroid/os/Message;IILjava/lang/Object;)V
    .registers 6

    .line 7982
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_5

    return-void

    .line 7983
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->obtainMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 7984
    iput p2, v0, Landroid/os/Message;->what:I

    .line 7985
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 7986
    iput-object p4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 7987
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmReplyChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->replyToMessage(Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method private replyToMessage(Landroid/os/Message;ILjava/lang/Object;)V
    .registers 5

    .line 7974
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_5

    return-void

    .line 7975
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->obtainMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 7976
    iput p2, v0, Landroid/os/Message;->what:I

    .line 7977
    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 7978
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmReplyChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->replyToMessage(Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method private reportConnectionEventTakeBugReportIfOverlapped(ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V
    .registers 12

    .line 1916
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->hasOngoingConnection()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1917
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wi-Fi BugReport (P2P "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object v1

    .line 1918
    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getP2pGroupRoleString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " overlapping connection attempt)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "new and old connection attempts overlap"

    .line 1917
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->takeBugReportP2pFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 1922
    :cond_2e
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->startConnectionEvent(ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V

    return-void
.end method

.method private resetP2pGroupInformationAndNotifyGroupCreationFailure(I)V
    .registers 4

    .line 7856
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->resetWifiP2pInfo()V

    const/4 v0, 0x0

    .line 7857
    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 7858
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->FAILED:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmDetailedState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/NetworkInfo$DetailedState;)V

    .line 7859
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monGroupCreationFailed(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 7860
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pConnectionChangedBroadcast()V

    return-void
.end method

.method private resetWifiP2pInfo()V
    .registers 2

    .line 7603
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    .line 7604
    iput-boolean v0, p0, Landroid/net/wifi/p2p/WifiP2pInfo;->isGroupOwner:Z

    const/4 v0, 0x0

    .line 7605
    iput-object v0, p0, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    return-void
.end method

.method private selectGroupOwnerIntentIfNecessary(Landroid/net/wifi/p2p/WifiP2pConfig;)I
    .registers 7

    .line 8693
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    const/4 v1, 0x6

    const/4 v2, -0x1

    if-eq v0, v2, :cond_f

    if-ltz v0, :cond_e

    const/16 p0, 0xf

    if-le v0, p0, :cond_d

    goto :goto_e

    :cond_d
    return v0

    :cond_e
    :goto_e
    return v1

    .line 8703
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    const-class v3, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 8705
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 8706
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WifiInfo: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiP2pService"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8707
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v3

    .line 8718
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    if-ne v0, v2, :cond_3f

    goto :goto_76

    .line 8720
    :cond_3f
    invoke-static {v3}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_47

    const/4 v1, 0x7

    goto :goto_76

    .line 8722
    :cond_47
    invoke-static {v3}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 8723
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->is5g6gDbsSupported()Z

    move-result p0

    if-eqz p0, :cond_5c

    const/16 v1, 0x9

    goto :goto_76

    :cond_5c
    const/16 v1, 0x8

    goto :goto_76

    .line 8728
    :cond_5f
    invoke-static {v3}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 8729
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->is5g6gDbsSupported()Z

    move-result p0

    if-eqz p0, :cond_74

    const/16 v1, 0xc

    goto :goto_76

    :cond_74
    const/16 v1, 0xb

    .line 8737
    :cond_76
    :goto_76
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "change GO intent value from "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V
    .registers 9

    .line 6137
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 6138
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 6139
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_FOR_BROADCAST()[Ljava/lang/String;

    move-result-object v3

    goto :goto_22

    .line 6140
    :cond_1e
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_FOR_BROADCAST_LOCATION_OFF()[Ljava/lang/String;

    move-result-object v3

    .line 6141
    :goto_22
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_41

    .line 6142
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->makeBroadcastOptions()Landroid/app/BroadcastOptions;

    move-result-object v4

    .line 6143
    invoke-virtual {v4, v3}, Landroid/app/BroadcastOptions;->setRequireAllOfPermissions([Ljava/lang/String;)V

    .line 6144
    invoke-virtual {v4, p2}, Landroid/app/BroadcastOptions;->setRequireNoneOfPermissions([Ljava/lang/String;)V

    .line 6145
    invoke-virtual {v4}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, p1, v5, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_44

    .line 6147
    :cond_41
    invoke-virtual {v0, p1, v3}, Landroid/content/Context;->sendBroadcastWithMultiplePermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    .line 6149
    :goto_44
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-eqz v3, :cond_88

    .line 6151
    const-string v3, "android.permission.NEARBY_WIFI_DEVICES"

    const-string v4, "android.permission.ACCESS_WIFI_STATE"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 6155
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->makeBroadcastOptions()Landroid/app/BroadcastOptions;

    move-result-object p0

    .line 6156
    invoke-virtual {p0, v3}, Landroid/app/BroadcastOptions;->setRequireAllOfPermissions([Ljava/lang/String;)V

    .line 6157
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_6b

    .line 6159
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6b
    if-eqz p2, :cond_70

    .line 6162
    invoke-static {v3, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 6164
    :cond_70
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_81

    .line 6165
    new-array p2, v2, [Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {p0, p2}, Landroid/app/BroadcastOptions;->setRequireNoneOfPermissions([Ljava/lang/String;)V

    .line 6168
    :cond_81
    invoke-virtual {p0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p1, v5, p0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_88
    return-void
.end method

.method private sendBroadcastWithMainlineNetworkStackPermissionPostU()V
    .registers 5

    .line 6321
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK()[Ljava/lang/String;

    move-result-object v0

    .line 6322
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getP2pConnectionChangedIntent()Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x10000000

    .line 6325
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6326
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sending p2p connection changed broadcast with permission "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6327
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6326
    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6328
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 6329
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->sendBroadcastWithMultiplePermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    return-void
.end method

.method private sendDisconnectWifiRequest(Z)V
    .registers 4

    .line 7945
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 7946
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiChannel is null, ignore DISCONNECT_WIFI_REQUEST "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void

    .line 7949
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmTemporarilyDisconnectedWifi(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-ne v0, p1, :cond_23

    return-void

    .line 7951
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const v1, 0x2300c

    invoke-virtual {v0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(II)V

    .line 7953
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmTemporarilyDisconnectedWifi(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    return-void
.end method

.method private sendP2pConnectionChangedBroadcast()V
    .registers 3

    .line 6202
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "sending p2p connection changed broadcast"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6203
    :cond_d
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getP2pConnectionChangedIntent()Landroid/content/Intent;

    move-result-object v0

    .line 6204
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 6207
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithMainlineNetworkStackPermissionPostU()V

    .line 6210
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK()[Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    goto :goto_26

    :cond_22
    const/4 v1, 0x0

    .line 6213
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    .line 6215
    :goto_26
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    if-eqz v0, :cond_41

    .line 6216
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    .line 6217
    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mmakeNetworkInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/NetworkInfo;

    move-result-object p0

    const v1, 0x2300b

    .line 6216
    invoke-virtual {v0, v1, p0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(ILjava/lang/Object;)V

    return-void

    .line 6219
    :cond_41
    const-string v0, "sendP2pConnectionChangedBroadcast(): WifiChannel is null"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private sendP2pDiscoveryChangedBroadcast(Z)V
    .registers 6

    .line 6094
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDiscoveryStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-ne v0, p1, :cond_9

    return-void

    .line 6095
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmDiscoveryStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 6097
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "discovery change broadcast "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6098
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz p1, :cond_2f

    move v3, v2

    goto :goto_30

    :cond_2f
    move v3, v1

    :goto_30
    invoke-static {v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monDiscoveryStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 6101
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.net.wifi.p2p.DISCOVERY_STATE_CHANGE"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x4000000

    .line 6102
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_42

    move v1, v2

    .line 6103
    :cond_42
    const-string p1, "discoveryState"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 6106
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendP2pListenChangedBroadcast(Z)V
    .registers 6

    .line 6110
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmListenStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-ne v0, p1, :cond_9

    return-void

    .line 6112
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmListenStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 6113
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wifi p2p listen change broadcast "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6114
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz p1, :cond_2f

    move v3, v2

    goto :goto_30

    :cond_2f
    move v3, v1

    :goto_30
    invoke-static {v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monListenStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 6117
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.net.wifi.p2p.action.WIFI_P2P_LISTEN_STATE_CHANGED"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x4000000

    .line 6118
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_42

    move v1, v2

    .line 6119
    :cond_42
    const-string p1, "android.net.wifi.p2p.extra.LISTEN_STATE"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 6122
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    return-void
.end method

.method private sendP2pPersistentGroupsChangedBroadcast()V
    .registers 5

    .line 6333
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    new-instance v1, Landroid/net/wifi/p2p/WifiP2pGroupList;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pGroupList;-><init>(Landroid/net/wifi/p2p/WifiP2pGroupList;Landroid/net/wifi/p2p/WifiP2pGroupList$GroupDeleteListener;)V

    invoke-static {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monPersistentGroupsChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pGroupList;)V

    .line 6334
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "sending p2p persistent groups changed broadcast"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6335
    :cond_1a
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.p2p.action.WIFI_P2P_PERSISTENT_GROUPS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 6336
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6337
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendP2pRejection()I
    .registers 3

    .line 8975
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 8978
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pReject(Ljava/lang/String;)Z

    .line 8982
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pProvisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    const/16 p0, 0x64

    return p0
.end method

.method private sendP2pRequestChangedBroadcast(Z)V
    .registers 4

    .line 6341
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "sending p2p request changed broadcast"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 6342
    :cond_d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.p2p.action.WIFI_P2P_REQUEST_RESPONSE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x24000000

    .line 6343
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6345
    const-string v1, "android.net.wifi.p2p.extra.REQUEST_RESPONSE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 6346
    const-string v1, "android.net.wifi.p2p.extra.REQUEST_CONFIG"

    if-eqz p1, :cond_28

    .line 6347
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_31

    .line 6349
    :cond_28
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSavedRejectedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6352
    :goto_31
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 6353
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_FOR_BROADCAST()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendBroadcastWithMultiplePermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    return-void
.end method

.method private sendP2pStateChangedBroadcast(Z)V
    .registers 6

    .line 6079
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz p1, :cond_8

    move v3, v2

    goto :goto_9

    :cond_8
    move v3, v1

    :goto_9
    invoke-static {v0, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monP2pStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    .line 6081
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.net.wifi.p2p.STATE_CHANGED"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x4000000

    .line 6082
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6083
    const-string v3, "wifi_p2p_state"

    if-eqz p1, :cond_20

    .line 6084
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_23

    .line 6087
    :cond_20
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 6090
    :goto_23
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendP2pTetherRequestBroadcastCommon([Ljava/lang/String;ZI)Z
    .registers 8

    .line 6306
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->findTetheringServicePackage()Ljava/lang/String;

    move-result-object v0

    .line 6307
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 6308
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "sending p2p tether request broadcast to "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " with permission "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6309
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6308
    const-string v3, "WifiP2pService"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6310
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getP2pConnectionChangedIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz p2, :cond_34

    .line 6312
    invoke-virtual {v1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6314
    :cond_34
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 6315
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    sget-object p2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p2, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 6316
    invoke-virtual {p0, v1, p1}, Landroid/content/Context;->sendBroadcastWithMultiplePermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private sendP2pTetherRequestBroadcastPostU()Z
    .registers 4

    .line 6300
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$sfgetRECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x10000000

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pTetherRequestBroadcastCommon([Ljava/lang/String;ZI)Z

    move-result p0

    return p0
.end method

.method private sendP2pTetherRequestBroadcastPreU()Z
    .registers 3

    .line 6292
    const-string v0, "android.permission.TETHER_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 6295
    invoke-direct {p0, v0, v1, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pTetherRequestBroadcastCommon([Ljava/lang/String;ZI)Z

    move-result p0

    return p0
.end method

.method private sendPeersChangedBroadcast()V
    .registers 4

    .line 6183
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mPeers:Landroid/net/wifi/p2p/WifiP2pDeviceList;

    invoke-direct {v0, v1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;-><init>(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    .line 6184
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monPeerListChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    .line 6186
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.net.wifi.p2p.PEERS_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6187
    const-string v2, "wifiP2pDeviceList"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/high16 v0, 0x4000000

    .line 6188
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 6189
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    return-void
.end method

.method private sendServiceResponse(Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;)V
    .registers 10

    if-nez p1, :cond_a

    .line 8411
    const-string p0, "WifiP2pService"

    const-string p1, "sendServiceResponse with null response"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 8414
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :cond_1a
    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    .line 8415
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v4

    if-eqz v4, :cond_53

    .line 8416
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;->getWifiP2pUsdBasedServiceResponse()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceResponse;

    move-result-object v4

    if-eqz v4, :cond_53

    .line 8417
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    .line 8418
    invoke-virtual {v5}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getUsdSessionId()I

    move-result v6

    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;->getUsdSessionId()I

    move-result v7

    if-ne v6, v7, :cond_3a

    move-object v2, v3

    move-object v1, v5

    goto :goto_1a

    .line 8426
    :cond_53
    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;->getTransactionId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    if-eqz v4, :cond_1a

    move-object v2, v3

    move-object v1, v4

    :cond_65
    if-eqz v1, :cond_9a

    .line 8436
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const v1, 0x22032

    .line 8437
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    .line 8438
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 8439
    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 8440
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 8441
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object p1

    if-nez p1, :cond_7e

    goto :goto_9a

    .line 8445
    :cond_7e
    :try_start_7e
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_85
    .catch Landroid/os/RemoteException; {:try_start_7e .. :try_end_85} :catch_86

    return-void

    .line 8447
    :catch_86
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_93

    const-string p1, "detect dead channel"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8448
    :cond_93
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearClientInfo(Landroid/os/Messenger;)V

    :cond_9a
    :goto_9a
    return-void
.end method

.method private sendThisDeviceChangedBroadcast()V
    .registers 4

    .line 6173
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->eraseOwnDeviceAddress(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    .line 6174
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$monDeviceConfigurationChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 6176
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.net.wifi.p2p.THIS_DEVICE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x4000000

    .line 6177
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6178
    const-string v2, "wifiP2pDevice"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 6179
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendBroadcastWithExcludedPermissions(Landroid/content/Intent;[Ljava/lang/String;)V

    return-void
.end method

.method private setAndPersistDeviceName(Ljava/lang/String;)Z
    .registers 5

    .line 7692
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 7693
    :cond_8
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v2, 0x20

    if-le v0, v2, :cond_18

    return v1

    .line 7697
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    if-eqz v0, :cond_69

    .line 7698
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generateP2pSsidPostfix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7702
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pSsidPostfix(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 7703
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set SSID postfix "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 7706
    :cond_3e
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setDeviceName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_69

    .line 7707
    const-string v0, "Failed to set device name "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    .line 7709
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generateP2pSsidPostfix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setP2pSsidPostfix(Ljava/lang/String;)Z

    return v1

    .line 7714
    :cond_69
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 7715
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 7716
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendThisDeviceChangedBroadcast()V

    const/4 p0, 0x1

    return p0
.end method

.method private setDisplayPinOrPassphraseInSavedPeerConfigIfNeeded()V
    .registers 4

    .line 7140
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 7141
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    if-eqz v0, :cond_3a

    .line 7143
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v1

    .line 7144
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 7145
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1e

    .line 7148
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generatePairingPassphrase()Ljava/lang/String;

    move-result-object p0

    goto :goto_25

    :cond_1e
    const/4 v2, 0x2

    if-ne v1, v2, :cond_29

    .line 7151
    invoke-static {}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->generatePairingPin()Ljava/lang/String;

    move-result-object p0

    .line 7157
    :goto_25
    invoke-virtual {v0, p0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->setPairingBootstrappingPassword(Ljava/lang/String;)V

    return-void

    .line 7153
    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "setDisplayPinOrPassphraseInSavedPeerConfigIfNeeded() called for a non-display method: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    :cond_3a
    return-void
.end method

.method private setPendingFactoryReset(Z)V
    .registers 3

    .line 8530
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private setWfdInfo(Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z
    .registers 5

    .line 7721
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->isEnabled()Z

    move-result v0

    .line 7722
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setWfdEnable(Z)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_23

    .line 7723
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set wfd enable: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v2

    :cond_23
    if-eqz v0, :cond_47

    .line 7728
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->getDeviceInfoHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setWfdDeviceInfo(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 7729
    const-string p1, "Failed to set wfd properties"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v2

    .line 7732
    :cond_3b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWfdR2InfoIfNecessary(Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 7733
    const-string p1, "Failed to set wfd r2 properties"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v2

    .line 7737
    :cond_47
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    .line 7738
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendThisDeviceChangedBroadcast()V

    const/4 p0, 0x1

    return p0
.end method

.method private setWfdR2InfoIfNecessary(Landroid/net/wifi/p2p/WifiP2pWfdInfo;)Z
    .registers 4

    .line 7743
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 7744
    :cond_8
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->isR2Supported()Z

    move-result v0

    if-nez v0, :cond_f

    return v1

    .line 7745
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->getR2DeviceInfoHex()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->setWfdR2DeviceInfo(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private setWifiP2pInfoOnGroupFormation(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_8

    .line 7592
    :cond_4
    invoke-static {p1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 7593
    :goto_8
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->setWifiP2pInfoOnGroupFormationWithInetAddress(Ljava/net/InetAddress;)V

    return-void
.end method

.method private setWifiP2pInfoOnGroupFormationWithInetAddress(Ljava/net/InetAddress;)V
    .registers 4

    .line 7597
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    .line 7598
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pGroup;->isGroupOwner()Z

    move-result v1

    iput-boolean v1, v0, Landroid/net/wifi/p2p/WifiP2pInfo;->isGroupOwner:Z

    .line 7599
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    iput-object p1, p0, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    return-void
.end method

.method private showInvitationReceivedDialog()V
    .registers 12

    .line 6659
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6665
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDeathDataByBinder(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda9;-><init>()V

    .line 6666
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 6667
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda10;-><init>()V

    .line 6668
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 6669
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 6670
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v3, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    .line 6671
    iget v4, v3, Landroid/net/wifi/WpsInfo;->setup:I

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v4, v7, :cond_4e

    if-eq v4, v5, :cond_4b

    move v4, v1

    move-object v3, v6

    goto :goto_51

    :cond_4b
    move-object v3, v6

    move v4, v7

    goto :goto_51

    .line 6676
    :cond_4e
    iget-object v3, v3, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    move v4, v1

    .line 6682
    :goto_51
    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isConfigForV2Connection(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 6683
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    .line 6684
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v0

    const/16 v9, 0x8

    if-ne v0, v9, :cond_69

    move v4, v1

    move-object v5, v3

    move v3, v7

    goto :goto_8f

    :cond_69
    const/16 v9, 0x10

    if-ne v0, v9, :cond_71

    move-object v5, v3

    move v3, v4

    move v4, v7

    goto :goto_8f

    :cond_71
    if-ne v0, v5, :cond_81

    .line 6696
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    .line 6697
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v3

    :cond_7d
    :goto_7d
    move-object v5, v3

    move v3, v4

    move v4, v1

    goto :goto_8f

    :cond_81
    const/4 v5, 0x4

    if-ne v0, v5, :cond_7d

    .line 6701
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    .line 6702
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v6

    goto :goto_7d

    .line 6706
    :goto_8f
    new-instance v9, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$8;

    invoke-direct {v9, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$8;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    .line 6735
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    .line 6736
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object v1

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    .line 6742
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v7, 0x7f050002

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v7

    new-instance v10, Lcom/android/server/wifi/WifiThreadRunner;

    .line 6746
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    .line 6736
    invoke-virtual/range {v1 .. v10}, Lcom/android/server/wifi/WifiDialogManager;->createP2pInvitationReceivedDialog(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInvitationDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 6747
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void
.end method

.method private showInvitationReceivedDialogPreT()V
    .registers 9

    .line 6590
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 6591
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    .line 6592
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f060002

    const/4 v4, 0x0

    .line 6593
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f040001

    .line 6595
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 6596
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    iget-object v4, v4, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f08008e

    invoke-direct {p0, v3, v5, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    const v4, 0x7f04000e

    .line 6599
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 6601
    iget-object v5, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v6}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/wifi/FrameworkFacade;->makeAlertDialogBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const v6, 0x7f080091

    .line 6602
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 6603
    invoke-virtual {v5, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const/high16 v6, 0x7f080000

    .line 6604
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0, v1, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;Landroid/net/wifi/WpsInfo;Landroid/widget/EditText;)V

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const v5, 0x7f080013

    .line 6613
    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda16;

    invoke-direct {v6, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    .line 6617
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 6621
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    const/4 v5, 0x0

    .line 6622
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 6625
    iget v4, v1, Landroid/net/wifi/WpsInfo;->setup:I

    const/4 v6, 0x1

    if-eq v4, v6, :cond_bb

    const/4 v1, 0x2

    if-eq v4, v1, :cond_a4

    goto :goto_d0

    .line 6627
    :cond_a4
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v1

    if-eqz v1, :cond_b1

    const-string v1, "Enter pin section visible"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_b1
    const/high16 v1, 0x7f040000

    .line 6628
    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d0

    .line 6631
    :cond_bb
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v2

    if-eqz v2, :cond_c8

    const-string v2, "Shown pin section visible"

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    :cond_c8
    const v2, 0x7f080092

    .line 6632
    iget-object v1, v1, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    invoke-direct {p0, v3, v2, v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    .line 6638
    :goto_d0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    const/4 v1, 0x5

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_e4

    .line 6640
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 6650
    :cond_e4
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 6652
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->addSystemFlags(I)V

    .line 6654
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mLegacyInvitationDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showInvitationSentDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 6393
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDeathDataByBinder(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda13;-><init>()V

    .line 6394
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 6395
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda14;-><init>()V

    .line 6396
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 6397
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 6398
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object v1

    .line 6399
    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/android/server/wifi/WifiDialogManager;->createP2pInvitationSentDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p1

    if-nez p1, :cond_49

    .line 6401
    const-string p1, "Could not create invitation sent dialog!"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return-void

    .line 6404
    :cond_49
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void
.end method

.method private showInvitationSentDialogPreT(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 6370
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 6372
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f060002

    const/4 v3, 0x0

    .line 6373
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f040001

    .line 6375
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const v4, 0x7f080093

    .line 6376
    invoke-direct {p0, v2, v4, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    const p1, 0x7f080092

    .line 6377
    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    .line 6379
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/FrameworkFacade;->makeAlertDialogBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x7f080090

    .line 6380
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 6381
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x7f080019

    .line 6382
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 6383
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    const/4 p1, 0x0

    .line 6384
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 6385
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x7d3

    invoke-virtual {p1, p2}, Landroid/view/Window;->setType(I)V

    .line 6386
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/view/Window;->addSystemFlags(I)V

    .line 6388
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showP2pProvDiscShowPinRequestDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 6498
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmDeathDataByBinder(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda11;-><init>()V

    .line 6499
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 6500
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda12;-><init>()V

    .line 6501
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 6502
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 6506
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object v1

    new-instance v9, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$7;

    invoke-direct {v9, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$7;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    new-instance v10, Lcom/android/server/wifi/WifiThreadRunner;

    .line 6526
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-direct {v10, p0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    .line 6506
    invoke-virtual/range {v1 .. v10}, Lcom/android/server/wifi/WifiDialogManager;->createP2pInvitationReceivedDialog(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    .line 6526
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void
.end method

.method private showP2pProvDiscShowPinRequestDialogPreT(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 6475
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 6476
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f060002

    const/4 v3, 0x0

    .line 6477
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f040001

    .line 6479
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const v3, 0x7f080093

    .line 6480
    invoke-direct {p0, v2, v3, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    const p1, 0x7f080092

    .line 6481
    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->addRowToDialog(Landroid/view/ViewGroup;ILjava/lang/String;)V

    .line 6483
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/FrameworkFacade;->makeAlertDialogBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const p2, 0x7f080090

    .line 6484
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 6485
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 p2, 0x7f080000

    .line 6486
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 6488
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    const/4 p1, 0x0

    .line 6489
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 6490
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x7d3

    invoke-virtual {p1, p2}, Landroid/view/Window;->setType(I)V

    .line 6491
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/view/Window;->addSystemFlags(I)V

    .line 6493
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private smTransition(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 5

    .line 1950
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1951
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "State: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1952
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1953
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1952
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1954
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 1956
    :cond_29
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void
.end method

.method private takeBugReportP2pFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1927
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isP2pFailureBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1928
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method private updateP2pChannels()Z
    .registers 6

    .line 8743
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set P2P listen channel to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserListenChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8744
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserListenChannel:I

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pSetListenChannel(I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2a

    .line 8745
    const-string p0, "Cannot set listen channel."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 8749
    :cond_2a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Set P2P operating channel to "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserOperatingChannel:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", unsafe channels: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mCoexUnsafeChannels:Ljava/util/List;

    .line 8751
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda2;-><init>()V

    .line 8752
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    const-string v4, ","

    invoke-static {v4}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8749
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8753
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mUserOperatingChannel:I

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mCoexUnsafeChannels:Ljava/util/List;

    invoke-virtual {v0, v3, p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pSetOperatingChannel(ILjava/util/List;)Z

    move-result p0

    if-nez p0, :cond_76

    .line 8754
    const-string p0, "Cannot set operate channel."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_76
    const/4 p0, 0x1

    return p0
.end method

.method private updatePersistentNetworks(Z)V
    .registers 5

    if-eqz p1, :cond_7

    .line 6785
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroupList;->clear()Z

    .line 6789
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pListNetworks(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z

    move-result v0

    if-nez v0, :cond_19

    if-eqz p1, :cond_18

    goto :goto_19

    :cond_18
    return-void

    .line 6790
    :cond_19
    :goto_19
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getGroupList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_23
    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 6791
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    if-nez v1, :cond_3d

    .line 6792
    const-string v0, "WifiP2pService"

    const-string v1, "group.getOwner() null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 6795
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 6796
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto :goto_23

    .line 6799
    :cond_5b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->saveConfig()Z

    .line 6800
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->updatePersistentGroup(Landroid/net/wifi/p2p/WifiP2pGroupList;)V

    .line 6801
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pPersistentGroupsChangedBroadcast()V

    return-void
.end method

.method private updateSupplicantGasFrameBasedServiceRequest()Z
    .registers 6

    .line 8098
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->clearGasFrameBasedServiceDiscoveryRequests()V

    .line 8099
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 8100
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;

    .line 8102
    :goto_23
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_16

    .line 8103
    invoke-static {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->-$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    if-eqz v4, :cond_40

    .line 8105
    invoke-virtual {v4}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getSupplicantQuery()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_40
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 8109
    :cond_43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_4a

    return v3

    .line 8113
    :cond_4a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v1

    const-string v2, "00:00:00:00:00:00"

    .line 8114
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8113
    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->p2pServDiscReq(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 8115
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 8116
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->update(ILjava/lang/String;)V

    return v1

    :cond_6b
    return v3
.end method

.method private updateThisDevice(I)V
    .registers 3

    .line 7828
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    .line 7829
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendThisDeviceChangedBroadcast()V

    return-void
.end method

.method private updateVendorElements(Ljava/lang/String;Ljava/util/ArrayList;)Z
    .registers 6

    .line 8575
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    if-eqz p2, :cond_90

    .line 8576
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_90

    .line 8580
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Update vendor elements for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8582
    :cond_2b
    invoke-virtual {p2}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda3;-><init>()V

    .line 8583
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 8584
    const-string p1, "received InformationElement which is not a Vendor Specific IE (VSIE).VSIEs have an ID = 221."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->loge(Ljava/lang/String;)V

    return v1

    .line 8589
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8591
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 8592
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda4;

    invoke-direct {v2, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda4;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 8594
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda5;-><init>()V

    .line 8595
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/stream/IntStream;->sum()I

    move-result p2

    .line 8596
    invoke-static {}, Landroid/net/wifi/p2p/WifiP2pManager;->getP2pMaxAllowedVendorElementsLengthBytes()I

    move-result v0

    if-le p2, v0, :cond_b2

    .line 8597
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 8601
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 8577
    :cond_90
    :goto_90
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_a9

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Clear vendor elements for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->logd(Ljava/lang/String;)V

    .line 8578
    :cond_a9
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b2
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method cancelIdleShutdown()V
    .registers 3

    .line 2002
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pIdleShutdownMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_18

    .line 2003
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 2004
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 2005
    const-string v0, "WifiP2pService"

    const-string v1, "IdleShutDown message canceled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2008
    :cond_18
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const v0, 0x23013

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public checkAndSendP2pStateChangedBroadcast()V
    .registers 4

    .line 6068
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wifi enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mIsWifiEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", P2P disallowed by admin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", D2D allowed when infra sta is disabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 6070
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6068
    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6071
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiP2pAvailable()Z

    move-result v0

    .line 6072
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmLastP2pState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v1

    if-eq v1, v0, :cond_51

    .line 6073
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmLastP2pState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V

    .line 6074
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmLastP2pState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->sendP2pStateChangedBroadcast(Z)V

    :cond_51
    return-void
.end method

.method checkCoexUnsafeChannels()V
    .registers 5

    .line 2015
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmCoexManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/coex/CoexManager;

    move-result-object v0

    .line 2016
    invoke-virtual {v0}, Lcom/android/server/wifi/coex/CoexManager;->getCoexRestrictions()I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4b

    .line 2018
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmCoexManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/coex/CoexManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/coex/CoexManager;->getCoexUnsafeChannels()Ljava/util/List;

    move-result-object v0

    .line 2019
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnsafeChannels: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2020
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda2;-><init>()V

    .line 2021
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    const-string v3, ","

    .line 2022
    invoke-static {v3}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2019
    const-string v2, "WifiP2pService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4c

    :cond_4b
    const/4 v0, 0x0

    :goto_4c
    const v1, 0x23024

    .line 2025
    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 6052
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 6053
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mWifiP2pInfo "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6054
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mGroup "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroup:Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6055
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mSavedPeerConfig "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6056
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mGroups "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mGroups:Landroid/net/wifi/p2p/WifiP2pGroupList;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6057
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 5

    .line 1673
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sender="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1674
    iget v1, p1, Landroid/os/Message;->sendingUid:I

    iget-object v2, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->getCallingPkgName(ILandroid/os/Messenger;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "("

    .line 1675
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1676
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    const/4 p0, -0x4

    if-eq p1, p0, :cond_168

    const/4 p0, -0x3

    if-eq p1, p0, :cond_165

    const/4 p0, 0x1

    if-eq p1, p0, :cond_162

    const/4 p0, 0x2

    if-eq p1, p0, :cond_15f

    packed-switch p1, :pswitch_data_16c

    sparse-switch p1, :sswitch_data_174

    packed-switch p1, :pswitch_data_2a6

    packed-switch p1, :pswitch_data_2ae

    packed-switch p1, :pswitch_data_2b6

    packed-switch p1, :pswitch_data_2be

    packed-switch p1, :pswitch_data_2c6

    packed-switch p1, :pswitch_data_2d8

    .line 1910
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1704
    :pswitch_33
    const-string p0, "CMD_P2P_IDLE_SHUTDOWN"

    return-object p0

    .line 1736
    :pswitch_36
    const-string p0, "REMOVE_CLIENT_INFO"

    return-object p0

    .line 1706
    :pswitch_39
    const-string p0, "DISABLE_P2P"

    return-object p0

    .line 1716
    :pswitch_3c
    const-string p0, "ENABLE_P2P"

    return-object p0

    .line 1702
    :pswitch_3f
    const-string p0, "BLOCK_DISCOVERY"

    return-object p0

    .line 1738
    :pswitch_42
    const-string p0, "SET_MIRACAST_MODE"

    return-object p0

    .line 1710
    :pswitch_45
    const-string p0, "DISCONNECT_WIFI_RESPONSE"

    return-object p0

    .line 1732
    :pswitch_48
    const-string p0, "PEER_CONNECTION_USER_CONFIRM"

    return-object p0

    .line 1708
    :pswitch_4b
    const-string p0, "DISABLE_P2P_TIMED_OUT"

    return-object p0

    .line 1714
    :pswitch_4e
    const-string p0, "DROP_WIFI_USER_REJECT"

    return-object p0

    .line 1712
    :pswitch_51
    const-string p0, "DROP_WIFI_USER_ACCEPT"

    return-object p0

    .line 1734
    :pswitch_54
    const-string p0, "PEER_CONNECTION_USER_REJECT"

    return-object p0

    .line 1730
    :pswitch_57
    const-string p0, "PEER_CONNECTION_USER_ACCEPT"

    return-object p0

    .line 1718
    :pswitch_5a
    const-string p0, "GROUP_CREATING_TIMED_OUT"

    return-object p0

    .line 1768
    :pswitch_5d
    const-string p0, "WifiP2pManager.EXTERNAL_APPROVER_ATTACH"

    return-object p0

    .line 1746
    :pswitch_60
    const-string p0, "WifiP2pManager.ADD_EXTERNAL_APPROVER"

    return-object p0

    .line 1788
    :pswitch_63
    const-string p0, "WifiP2pManager.REQUEST_DEVICE_INFO"

    return-object p0

    .line 1826
    :pswitch_66
    const-string p0, "WifiP2pManager.UPDATE_CHANNEL_INFO"

    return-object p0

    .line 1806
    :pswitch_69
    const-string p0, "WifiP2pManager.RESPONDER_REPORT_NFC_HANDOVER"

    return-object p0

    .line 1776
    :pswitch_6c
    const-string p0, "WifiP2pManager.INITIATOR_REPORT_NFC_HANDOVER"

    return-object p0

    .line 1774
    :pswitch_6f
    const-string p0, "WifiP2pManager.GET_HANDOVER_SELECT"

    return-object p0

    .line 1772
    :pswitch_72
    const-string p0, "WifiP2pManager.GET_HANDOVER_REQUEST"

    return-object p0

    .line 1891
    :sswitch_75
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_SHOW_PAIRING_BOOTSTRAPPING_PIN_OR_PASSPHRASE_EVENT"

    return-object p0

    .line 1887
    :sswitch_78
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_ENTER_PAIRING_BOOTSTRAPPING_PIN_OR_PASSPHRASE_EVENT"

    return-object p0

    .line 1883
    :sswitch_7b
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_PAIRING_BOOTSTRAPPING_OPPORTUNISTIC_RSP_EVENT"

    return-object p0

    .line 1880
    :sswitch_7e
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_PAIRING_BOOTSTRAPPING_OPPORTUNISTIC_REQ_EVENT"

    return-object p0

    .line 1878
    :sswitch_81
    const-string p0, "WifiP2pMonitor.USD_BASED_SERVICE_ADVERTISEMENT_TERMINATED_EVENT"

    return-object p0

    .line 1876
    :sswitch_84
    const-string p0, "WifiP2pMonitor.USD_BASED_SERVICE_DISCOVERY_TERMINATED_EVENT"

    return-object p0

    .line 1830
    :sswitch_87
    const-string p0, "WifiP2pMonitor.AP_STA_CONNECTED_EVENT"

    return-object p0

    .line 1832
    :sswitch_8a
    const-string p0, "WifiP2pMonitor.AP_STA_DISCONNECTED_EVENT"

    return-object p0

    .line 1874
    :sswitch_8d
    const-string p0, "WifiP2pMonitor.P2P_FREQUENCY_CHANGED_EVENT"

    return-object p0

    .line 1860
    :sswitch_90
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_FAILURE_EVENT"

    return-object p0

    .line 1868
    :sswitch_93
    const-string p0, "WifiP2pMonitor.P2P_SERV_DISC_RESP_EVENT"

    return-object p0

    .line 1838
    :sswitch_96
    const-string p0, "WifiP2pMonitor.P2P_FIND_STOPPED_EVENT"

    return-object p0

    .line 1866
    :sswitch_99
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_SHOW_PIN_EVENT"

    return-object p0

    .line 1858
    :sswitch_9c
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_ENTER_PIN_EVENT"

    return-object p0

    .line 1864
    :sswitch_9f
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_PBC_RSP_EVENT"

    return-object p0

    .line 1862
    :sswitch_a2
    const-string p0, "WifiP2pMonitor.P2P_PROV_DISC_PBC_REQ_EVENT"

    return-object p0

    .line 1856
    :sswitch_a5
    const-string p0, "WifiP2pMonitor.P2P_INVITATION_RESULT_EVENT"

    return-object p0

    .line 1854
    :sswitch_a8
    const-string p0, "WifiP2pMonitor.P2P_INVITATION_RECEIVED_EVENT"

    return-object p0

    .line 1850
    :sswitch_ab
    const-string p0, "WifiP2pMonitor.P2P_GROUP_REMOVED_EVENT"

    return-object p0

    .line 1852
    :sswitch_ae
    const-string p0, "WifiP2pMonitor.P2P_GROUP_STARTED_EVENT"

    return-object p0

    .line 1846
    :sswitch_b1
    const-string p0, "WifiP2pMonitor.P2P_GROUP_FORMATION_FAILURE_EVENT"

    return-object p0

    .line 1848
    :sswitch_b4
    const-string p0, "WifiP2pMonitor.P2P_GROUP_FORMATION_SUCCESS_EVENT"

    return-object p0

    .line 1840
    :sswitch_b7
    const-string p0, "WifiP2pMonitor.P2P_GO_NEGOTIATION_FAILURE_EVENT"

    return-object p0

    .line 1844
    :sswitch_ba
    const-string p0, "WifiP2pMonitor.P2P_GO_NEGOTIATION_SUCCESS_EVENT"

    return-object p0

    .line 1842
    :sswitch_bd
    const-string p0, "WifiP2pMonitor.P2P_GO_NEGOTIATION_REQUEST_EVENT"

    return-object p0

    .line 1836
    :sswitch_c0
    const-string p0, "WifiP2pMonitor.P2P_DEVICE_LOST_EVENT"

    return-object p0

    .line 1834
    :sswitch_c3
    const-string p0, "WifiP2pMonitor.P2P_DEVICE_FOUND_EVENT"

    return-object p0

    .line 1872
    :sswitch_c6
    const-string p0, "WifiP2pMonitor.SUP_DISCONNECTION_EVENT"

    return-object p0

    .line 1870
    :sswitch_c9
    const-string p0, "WifiP2pMonitor.SUP_CONNECTION_EVENT"

    return-object p0

    .line 1742
    :sswitch_cc
    const-string p0, "TETHER_INTERFACE_CLIENTS_CHANGED"

    return-object p0

    .line 1900
    :sswitch_cf
    const-string p0, "P2P_REJECTION_RESUME_AFTER_DELAY"

    return-object p0

    .line 1744
    :sswitch_d2
    const-string p0, "UPDATE_P2P_DISALLOWED_CHANNELS"

    return-object p0

    .line 1740
    :sswitch_d5
    const-string p0, "TETHER_INTERFACE_STATE_CHANGED"

    return-object p0

    .line 1726
    :sswitch_d8
    const-string p0, "IPC_PROVISIONING_FAILURE"

    return-object p0

    .line 1728
    :sswitch_db
    const-string p0, "IPC_PROVISIONING_SUCCESS"

    return-object p0

    .line 1720
    :sswitch_de
    const-string p0, "IPC_DHCP_RESULTS"

    return-object p0

    .line 1722
    :sswitch_e1
    const-string p0, "IPC_POST_DHCP_ACTION"

    return-object p0

    .line 1724
    :sswitch_e4
    const-string p0, "IPC_PRE_DHCP_ACTION"

    return-object p0

    .line 1904
    :sswitch_e7
    const-string p0, "WifiP2pManager.VALIDATE_DIR_INFO"

    return-object p0

    .line 1902
    :sswitch_ea
    const-string p0, "WifiP2pManager.GET_DIR_INFO"

    return-object p0

    .line 1792
    :sswitch_ed
    const-string p0, "WifiP2pManager.GET_LISTEN_STATE"

    return-object p0

    .line 1898
    :sswitch_f0
    const-string p0, "WifiP2pManager.SET_VENDOR_ELEMENTS"

    return-object p0

    .line 1810
    :sswitch_f3
    const-string p0, "WifiP2pManager.SET_CONNECTION_REQUEST_RESULT"

    return-object p0

    .line 1778
    :sswitch_f6
    const-string p0, "WifiP2pManager.REMOVE_EXTERNAL_APPROVER"

    return-object p0

    .line 1828
    :sswitch_f9
    const-string p0, "WifiP2pManager.REMOVE_CLIENT"

    return-object p0

    .line 1796
    :sswitch_fc
    const-string p0, "WifiP2pManager.REQUEST_NETWORK_INFO"

    return-object p0

    .line 1790
    :sswitch_ff
    const-string p0, "WifiP2pManager.REQUEST_DISCOVERY_STATE"

    return-object p0

    .line 1800
    :sswitch_102
    const-string p0, "WifiP2pManager.REQUEST_P2P_STATE"

    return-object p0

    .line 1814
    :sswitch_105
    const-string p0, "WifiP2pManager.SET_ONGOING_PEER_CONFIG"

    return-object p0

    .line 1798
    :sswitch_108
    const-string p0, "WifiP2pManager.REQUEST_ONGOING_PEER_CONFIG"

    return-object p0

    .line 1770
    :sswitch_10b
    const-string p0, "WifiP2pManager.FACTORY_RESET"

    return-object p0

    .line 1808
    :sswitch_10e
    const-string p0, "WifiP2pManager.SET_CHANNEL"

    return-object p0

    .line 1824
    :sswitch_111
    const-string p0, "WifiP2pManager.STOP_LISTEN"

    return-object p0

    .line 1818
    :sswitch_114
    const-string p0, "WifiP2pManager.START_LISTEN"

    return-object p0

    .line 1820
    :sswitch_117
    const-string p0, "WifiP2pManager.START_WPS"

    return-object p0

    .line 1816
    :sswitch_11a
    const-string p0, "WifiP2pManager.SET_WFD_INFO"

    return-object p0

    .line 1804
    :sswitch_11d
    const-string p0, "WifiP2pManager.REQUEST_PERSISTENT_GROUP_INFO"

    return-object p0

    .line 1762
    :sswitch_120
    const-string p0, "WifiP2pManager.DELETE_PERSISTENT_GROUP"

    return-object p0

    .line 1812
    :sswitch_123
    const-string p0, "WifiP2pManager.SET_DEVICE_NAME"

    return-object p0

    .line 1766
    :sswitch_126
    const-string p0, "WifiP2pManager.DISCOVER_SERVICES"

    return-object p0

    .line 1756
    :sswitch_129
    const-string p0, "WifiP2pManager.CLEAR_SERVICE_REQUESTS"

    return-object p0

    .line 1784
    :sswitch_12c
    const-string p0, "WifiP2pManager.REMOVE_SERVICE_REQUEST"

    return-object p0

    .line 1750
    :sswitch_12f
    const-string p0, "WifiP2pManager.ADD_SERVICE_REQUEST"

    return-object p0

    .line 1754
    :sswitch_132
    const-string p0, "WifiP2pManager.CLEAR_LOCAL_SERVICES"

    return-object p0

    .line 1782
    :sswitch_135
    const-string p0, "WifiP2pManager.REMOVE_LOCAL_SERVICE"

    return-object p0

    .line 1748
    :sswitch_138
    const-string p0, "WifiP2pManager.ADD_LOCAL_SERVICE"

    return-object p0

    .line 1794
    :sswitch_13b
    const-string p0, "WifiP2pManager.REQUEST_GROUP_INFO"

    return-object p0

    .line 1786
    :sswitch_13e
    const-string p0, "WifiP2pManager.REQUEST_CONNECTION_INFO"

    return-object p0

    .line 1802
    :sswitch_141
    const-string p0, "WifiP2pManager.REQUEST_PEERS"

    return-object p0

    .line 1780
    :sswitch_144
    const-string p0, "WifiP2pManager.REMOVE_GROUP"

    return-object p0

    .line 1760
    :sswitch_147
    const-string p0, "WifiP2pManager.CREATE_GROUP"

    return-object p0

    .line 1752
    :sswitch_14a
    const-string p0, "WifiP2pManager.CANCEL_CONNECT"

    return-object p0

    .line 1758
    :sswitch_14d
    const-string p0, "WifiP2pManager.CONNECT"

    return-object p0

    .line 1822
    :sswitch_150
    const-string p0, "WifiP2pManager.STOP_DISCOVERY"

    return-object p0

    .line 1764
    :sswitch_153
    const-string p0, "WifiP2pManager.DISCOVER_PEERS"

    return-object p0

    .line 1696
    :sswitch_156
    const-string p0, "AsyncChannel.CMD_CHANNEL_DISCONNECTED"

    return-object p0

    .line 1698
    :pswitch_159
    const-string p0, "AsyncChannel.CMD_CHANNEL_FULL_CONNECTION"

    return-object p0

    .line 1700
    :pswitch_15c
    const-string p0, "AsyncChannel.CMD_CHANNEL_HALF_CONNECTED"

    return-object p0

    .line 1896
    :cond_15f
    const-string p0, "WpsInfo.KEYPAD"

    return-object p0

    .line 1894
    :cond_162
    const-string p0, "WpsInfo.DISPLAY"

    return-object p0

    .line 1906
    :cond_165
    const-string p0, "Enter"

    return-object p0

    .line 1908
    :cond_168
    const-string p0, "Exit"

    return-object p0

    nop

    :pswitch_data_16c
    .packed-switch 0x11000
        :pswitch_15c
        :pswitch_159
    .end packed-switch

    :sswitch_data_174
    .sparse-switch
        0x11004 -> :sswitch_156
        0x22001 -> :sswitch_153
        0x22004 -> :sswitch_150
        0x22007 -> :sswitch_14d
        0x2200a -> :sswitch_14a
        0x2200d -> :sswitch_147
        0x22010 -> :sswitch_144
        0x22013 -> :sswitch_141
        0x22015 -> :sswitch_13e
        0x22017 -> :sswitch_13b
        0x2201c -> :sswitch_138
        0x2201f -> :sswitch_135
        0x22022 -> :sswitch_132
        0x22025 -> :sswitch_12f
        0x22028 -> :sswitch_12c
        0x2202b -> :sswitch_129
        0x2202e -> :sswitch_126
        0x22033 -> :sswitch_123
        0x22036 -> :sswitch_120
        0x22039 -> :sswitch_11d
        0x2203b -> :sswitch_11a
        0x2203e -> :sswitch_117
        0x22041 -> :sswitch_114
        0x22044 -> :sswitch_111
        0x22047 -> :sswitch_10e
        0x22052 -> :sswitch_10b
        0x22055 -> :sswitch_108
        0x22057 -> :sswitch_105
        0x2205a -> :sswitch_102
        0x2205c -> :sswitch_ff
        0x2205e -> :sswitch_fc
        0x22063 -> :sswitch_f9
        0x2206b -> :sswitch_f6
        0x2206e -> :sswitch_f3
        0x22071 -> :sswitch_f0
        0x22074 -> :sswitch_ed
        0x22077 -> :sswitch_ea
        0x2207a -> :sswitch_e7
        0x2301e -> :sswitch_e4
        0x2301f -> :sswitch_e1
        0x23020 -> :sswitch_de
        0x23021 -> :sswitch_db
        0x23022 -> :sswitch_d8
        0x23023 -> :sswitch_d5
        0x23024 -> :sswitch_d2
        0x23025 -> :sswitch_cf
        0x23026 -> :sswitch_cc
        0x24001 -> :sswitch_c9
        0x24002 -> :sswitch_c6
        0x24015 -> :sswitch_c3
        0x24016 -> :sswitch_c0
        0x24017 -> :sswitch_bd
        0x24019 -> :sswitch_ba
        0x2401a -> :sswitch_b7
        0x2401b -> :sswitch_b4
        0x2401c -> :sswitch_b1
        0x2401d -> :sswitch_ae
        0x2401e -> :sswitch_ab
        0x2401f -> :sswitch_a8
        0x24020 -> :sswitch_a5
        0x24021 -> :sswitch_a2
        0x24022 -> :sswitch_9f
        0x24023 -> :sswitch_9c
        0x24024 -> :sswitch_99
        0x24025 -> :sswitch_96
        0x24026 -> :sswitch_93
        0x24027 -> :sswitch_90
        0x24028 -> :sswitch_8d
        0x24029 -> :sswitch_8a
        0x2402a -> :sswitch_87
        0x2402b -> :sswitch_84
        0x2402c -> :sswitch_81
        0x2402d -> :sswitch_7e
        0x2402e -> :sswitch_7b
        0x2402f -> :sswitch_78
        0x24030 -> :sswitch_75
    .end sparse-switch

    :pswitch_data_2a6
    .packed-switch 0x2204b
        :pswitch_72
        :pswitch_6f
    .end packed-switch

    :pswitch_data_2ae
    .packed-switch 0x2204e
        :pswitch_6c
        :pswitch_69
    .end packed-switch

    :pswitch_data_2b6
    .packed-switch 0x22060
        :pswitch_66
        :pswitch_63
    .end packed-switch

    :pswitch_data_2be
    .packed-switch 0x22066
        :pswitch_60
        :pswitch_5d
    .end packed-switch

    :pswitch_data_2c6
    .packed-switch 0x23001
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
    .end packed-switch

    :pswitch_data_2d8
    .packed-switch 0x2300d
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
    .end packed-switch
.end method

.method isP2pDisabled()Z
    .registers 2

    .line 1985
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mP2pDisabledState:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$P2pDisabledState;

    if-ne v0, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isWifiP2pAvailable()Z
    .registers 4

    .line 6061
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 6062
    :cond_a
    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mIsWifiEnabled:Z

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 6063
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object p0

    .line 6064
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result p0

    if-eqz p0, :cond_2f

    goto :goto_30

    :cond_2f
    return v1

    :cond_30
    :goto_30
    const/4 p0, 0x1

    return p0
.end method

.method protected logd(Ljava/lang/String;)V
    .registers 3

    .line 8000
    const-string p0, "WifiP2pService"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .registers 3

    .line 8005
    const-string p0, "WifiP2pService"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected onPreHandleMessage(Landroid/os/Message;)V
    .registers 3

    .line 2170
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->needsActiveP2p(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 2171
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget p1, p1, Landroid/os/Message;->sendingUid:I

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mupdateWorkSourceByUid(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;IZ)V

    :cond_10
    return-void
.end method

.method p2pReconnect()V
    .registers 5

    .line 8641
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 8642
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mSavedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 8644
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_INTERNAL_MESSAGE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const v1, 0x22007

    .line 8646
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 8647
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 8648
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    iput v0, v1, Landroid/os/Message;->sendingUid:I

    .line 8649
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .registers 2

    .line 1682
    iget p0, p1, Landroid/os/Message;->what:I

    sparse-switch p0, :sswitch_data_a

    const/4 p0, 0x1

    return p0

    :sswitch_7
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_a
    .sparse-switch
        0x22013 -> :sswitch_7
        0x24015 -> :sswitch_7
        0x24016 -> :sswitch_7
    .end sparse-switch
.end method

.method public registerForWifiMonitorEvents()V
    .registers 5

    .line 2040
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402a

    .line 2041
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2040
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2042
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24029

    .line 2043
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2042
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2044
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24015

    .line 2045
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2044
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2046
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24016

    .line 2047
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2046
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2048
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24025

    .line 2049
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2048
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2050
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401a

    .line 2051
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2050
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2052
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24017

    .line 2053
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2052
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2054
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24019

    .line 2055
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2054
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2056
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401c

    .line 2057
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2056
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2058
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401b

    .line 2059
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2058
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2060
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401e

    .line 2061
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2060
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2062
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401d

    .line 2063
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2062
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2064
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2401f

    .line 2065
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2064
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2066
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24020

    .line 2067
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2066
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2068
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24023

    .line 2069
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2068
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2070
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24027

    .line 2071
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2070
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2072
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24021

    .line 2073
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2072
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2074
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24022

    .line 2075
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2074
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2076
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24024

    .line 2077
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2076
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2078
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24026

    .line 2079
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2078
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2080
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24001

    .line 2081
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2080
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2082
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24002

    .line 2083
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2082
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2084
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24028

    .line 2085
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2084
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2086
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402b

    .line 2087
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2086
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2088
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402c

    .line 2089
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2088
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2090
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402d

    .line 2093
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2090
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2094
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402e

    .line 2097
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2094
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2098
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x2402f

    .line 2101
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2098
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2102
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    const v2, 0x24030

    .line 2105
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 2102
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 2107
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mWifiMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->startMonitoring(Ljava/lang/String;)V

    return-void
.end method

.method scheduleIdleShutdown()V
    .registers 6

    .line 1989
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pIdleShutdownMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_27

    .line 1990
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 1991
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pIdleShutdownMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/32 v3, 0x249f0

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    .line 1993
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1994
    const-string v0, "WifiP2pService"

    const-string v1, "IdleShutDown message (re)scheduled in 150s"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1998
    :cond_27
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const v0, 0x23013

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method
