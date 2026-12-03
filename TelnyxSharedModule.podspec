Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.7'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.7/TelnyxSharedModule-0.2.7.xcframework.zip', :sha256 => 'cc3af1fc00f3881a8642dc27858257f399bd5f83acb1d73296688949315299cb' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
