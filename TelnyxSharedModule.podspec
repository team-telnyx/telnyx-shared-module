Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.11'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.11/TelnyxSharedModule-0.2.11.xcframework.zip', :sha256 => '7b5b03bf845916157ff9aede5afe97ce4262073cb8a41c81df374bb1ce075869' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
