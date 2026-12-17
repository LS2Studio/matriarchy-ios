"""Regenerate the iOS app project using Python 3.9+ and the standard library."""
import json
from pathlib import Path

root = Path(__file__).parent
objects = {}


def add(kind, **kwargs):
    key = f"{len(objects)+1:024X}"
    objects[key] = dict(isa=kind, **kwargs)
    return key


def configs(settings):
    ids = []
    for name in ("Debug", "Release"):
        ids.append(add("XCBuildConfiguration", name=name, buildSettings=settings))
    return add("XCConfigurationList", buildConfigurations=ids,
               defaultConfigurationIsVisible=0, defaultConfigurationName="Release")


def group(children, **kwargs):
    return add("PBXGroup", children=children, sourceTree="<group>", **kwargs)


sources = []
refs = []
for file in sorted((root / "Matriarchy").rglob("*.swift")):
    ref = add("PBXFileReference", lastKnownFileType="sourcecode.swift",
              path=file.relative_to(root).as_posix(), sourceTree="<group>")
    refs.append(ref)
    sources.append(add("PBXBuildFile", fileRef=ref))

product = add("PBXFileReference", explicitFileType="wrapper.application",
              path="MATRIARCHY.app", sourceTree="BUILT_PRODUCTS_DIR")
products = group([product], name="Products")
phase = add("PBXSourcesBuildPhase", files=sources, buildActionMask=2147483647,
            runOnlyForDeploymentPostprocessing=0)
target = add("PBXNativeTarget", name="MATRIARCHY", productName="MATRIARCHY",
             productReference=product, productType="com.apple.product-type.application",
             buildPhases=[phase], buildRules=[], dependencies=[],
             buildConfigurationList=configs(dict(
                 PRODUCT_BUNDLE_IDENTIFIER="com.ls2studio.matriarchy",
                 PRODUCT_NAME="$(TARGET_NAME)", GENERATE_INFOPLIST_FILE="YES",
                 INFOPLIST_KEY_UILaunchScreen_Generation="YES",
                 INFOPLIST_KEY_UIApplicationSceneManifest_Generation="YES",
                 CURRENT_PROJECT_VERSION="1", MARKETING_VERSION="0.1",
                 TARGETED_DEVICE_FAMILY="1", CODE_SIGN_STYLE="Automatic")))
project = add("PBXProject", mainGroup=group(refs + [products]), targets=[target],
              productRefGroup=products, developmentRegion="en", knownRegions=["en", "Base"],
              projectDirPath="", projectRoot="", compatibilityVersion="Xcode 14.0",
              buildConfigurationList=configs(dict(
                  SDKROOT="iphoneos", IPHONEOS_DEPLOYMENT_TARGET="17.0",
                  SWIFT_VERSION="5.0", CLANG_ENABLE_MODULES="YES")))


def encode(value, indent=""):
    if isinstance(value, dict):
        rows = [indent + "    " + k + " = " + encode(v, indent + "    ") + ";"
                for k, v in value.items()]
        return "{\n" + "\n".join(rows) + "\n" + indent + "}"
    if isinstance(value, list):
        return "(" + ", ".join(map(encode, value)) + ")"
    return json.dumps(value)


folder = root / "MATRIARCHY.xcodeproj"
folder.mkdir(exist_ok=True)
data = dict(archiveVersion=1, classes={}, objectVersion=56, objects=objects, rootObject=project)
(folder / "project.pbxproj").write_text("// !$*UTF8*$!\n" + encode(data) + "\n")

