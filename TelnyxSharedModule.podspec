Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.10'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.10/TelnyxSharedModule-0.2.10.xcframework.zip', :sha256 => '317d341a6d6343270527657bab702603a458947eeaf78eeb29283eb79bf768ef' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
