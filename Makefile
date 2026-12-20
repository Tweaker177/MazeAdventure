export TARGET := iphone:clang:latest:15.0
export ARCHS = arm64 arm64e
export FINALPACKAGE = 1
export DEBUG = 0
export THEOS_PACKAGE_SCHEME = rootless
export GO_EASY_ON_ME = 1

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = MazeAdventure

MazeAdventure_FILES = main.m AppDelegate.m EZStandaloneRoot.m helpers.m EZAuthManager.m EZKeyVault.m EZSupabaseConfig.m EZEntitlementManager.m EZReferralManager.m EZTheme.m LoginViewController.m BRGameLibrary.m BRGamePickerViewController.m BRCustomGameCreatorViewController.m BRAssetSourceSheetViewController.m BRAssetGenerationSheetViewController.m BRTextInputSheetViewController.m BRGameResultViewController.m BRRemoteImageLoader.m BRCommunityAdminViewController.m BrainRotViewController.m BRGameModel.m BRGameView.m

MazeAdventure_FRAMEWORKS = UIKit Foundation AVFoundation CoreMIDI AudioToolbox \
QuartzCore Security PhotosUI ImageIO SafariServices UniformTypeIdentifiers
MazeAdventure_CFLAGS = -fobjc-arc -Wno-deprecated -Wno-deprecated-declarations -Wno-error \
    -fmodules-cache-path=$(shell pwd)/.theos/module-cache
MazeAdventure_CODESIGN_FLAGS = -Sent.plist
MazeAdventure_INFOPLIST_FILE = Resources/Info.plist
MazeAdventure_RESOURCE_DIRS = Resources
MazeAdventure_USER = mobile
MazeAdventure_GROUP = mobile
MazeAdventure_INSTALL_PATH = /Applications

include $(THEOS_MAKE_PATH)/application.mk
